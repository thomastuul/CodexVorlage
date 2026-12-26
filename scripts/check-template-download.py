#!/usr/bin/env python3
"""Check template filenames and selected script contents, including Git archives."""
from io import BytesIO
from pathlib import Path, PurePosixPath
import argparse
import json
import os
import re
import stat
import subprocess
import sys
import zipfile
import zlib

VIDEO = {'.mp4', '.webm', '.mov', '.m4v', '.mkv', '.avi', '.mpeg', '.mpg',
         '.ogv', '.ts', '.mts', '.m2ts', '.wmv', '.flv', '.3gp', '.3g2',
         '.vob', '.mxf', '.vtt', '.srt', '.ass', '.ssa'}
SCRIPT = {'.js', '.mjs', '.cjs', '.ts', '.tsx', '.jsx', '.py', '.html'}
NAMES = re.compile(r'analytics|tracking|telemetry|statistik|statistics|tracker|matomo|plausible', re.I)
SIGNATURES = (b'/v1/count', b'matomo.js', b'plausible.io/js/')
CHECKER = 'scripts/check-template-download.py'
EXCEPTIONS = 'scripts/download-check-exceptions.json'
MANIFEST = 'scripts/template-files.txt'
SKILL_LINK = '.agents/skills'
MAINTENANCE = {'.gitattributes', 'docs/entwicklung/PROJEKTPLAN.md',
               'docs/entwicklung/UEBERGABE.md'}
EXECUTABLES = {'scripts/assistants.sh', 'scripts/check.sh', 'scripts/doctor.sh',
               'scripts/project-check.sh.example', 'scripts/template-check.sh',
               'docs/examples/minimal/gruss.sh', 'docs/examples/minimal/test.sh'}


def load_exceptions(data):
    obj = json.loads(data)
    if not isinstance(obj, dict):
        raise ValueError('Ausnahmen müssen ein Objekt sein')
    for name, reason in obj.items():
        p = PurePosixPath(name)
        if (not isinstance(name, str) or not name or p.is_absolute() or
                '..' in p.parts or name != str(p) or '*' in name or '?' in name or
                not isinstance(reason, str) or not reason.strip()):
            raise ValueError('Ausnahmen benötigen einen exakten Pfad und eine Begründung')
    return obj


def reason(name, data):
    path = PurePosixPath(name)
    lower = name.lower()
    suffix = path.suffix.lower()
    if suffix in VIDEO:
        return 'Video- oder Untertitelformat'
    if 'projekt-reichweitenanalyse' in lower or 'src/collector/' in lower:
        return 'Bestandteil der Reichweitenanalyse'
    if suffix in SCRIPT and NAMES.search(name):
        return 'statistikbezogener Dateiname oder Pfad'
    if suffix in SCRIPT and name != CHECKER and any(s in data.lower() for s in SIGNATURES):
        return 'bekannte Statistik-Signatur'
    return None


def check(files):
    try:
        exceptions = load_exceptions(files.get(EXCEPTIONS, b'{}'))
    except ValueError as error:
        raise ValueError(f'{EXCEPTIONS}: {error}') from error
    findings = []
    for name, data in files.items():
        match = reason(name, data)
        if match and name not in exceptions:
            findings.append(f'{name}: {match}')
    return sorted(findings)


def inventory(files, modes, worktree=False):
    """Compare each snapshot with its own copy list, including uncommitted edits."""
    findings = check(files)
    if MANIFEST not in files:
        return findings + [f'{MANIFEST}: Kopierliste fehlt']
    names = files[MANIFEST].decode().splitlines()
    expected = set(names)
    if not expected or len(expected) != len(names):
        findings.append(f'{MANIFEST}: leer oder doppelte Einträge')
    required = EXECUTABLES | {SKILL_LINK, 'skills/README.md'}
    for name in sorted(required - expected):
        findings.append(f'{MANIFEST}: {name} fehlt')
    if expected & MAINTENANCE:
        findings.append(f'{MANIFEST}: Pflegedateien dürfen nicht in die Kopierliste')
    if worktree:
        expected.update(MAINTENANCE & files.keys())
    for name in sorted(expected - files.keys()):
        findings.append(f'{name}: fehlt laut Kopierliste')
    for name in sorted(files.keys() - expected):
        findings.append(f'{name}: nicht in der Kopierliste')
    for name in sorted(EXECUTABLES & files.keys()):
        if not modes[name] & stat.S_IXUSR:
            findings.append(f'{name}: nicht ausführbar')
    for name, mode in modes.items():
        if name == SKILL_LINK:
            if not stat.S_ISLNK(mode) or files[name] != b'../skills':
                findings.append(f'{name}: symbolischer Link auf ../skills erforderlich')
        elif stat.S_IFMT(mode) not in (0, stat.S_IFREG):
            findings.append(f'{name}: reguläre Datei erwartet')
    return findings


def git(*args):
    # Do not let Git discover a repository in a parent directory.
    try:
        return subprocess.check_output(['git', '--git-dir=.git', '--work-tree=.', *args])
    except subprocess.CalledProcessError as error:
        raise ValueError(f'Git-Befehl fehlgeschlagen: git {" ".join(args)}') from error


def needs_content(name):
    """Names and modes suffice for binary assets and documentation."""
    suffix = PurePosixPath(name).suffix.lower()
    return (name in (MANIFEST, EXCEPTIONS) or
            (name != CHECKER and suffix in SCRIPT and suffix not in VIDEO))


def check_directory(worktree):
    if worktree:
        names = git('ls-files', '--cached', '--others', '--exclude-standard', '-z')
        paths = (Path(name) for name in names.decode().split('\0') if name)
    else:
        paths = Path('.').rglob('*')
    files, modes = {}, {}
    for path in paths:
        if worktree and any(parent.is_symlink() for parent in path.parents):
            continue
        try:
            mode = path.lstat().st_mode
        except FileNotFoundError:  # Tracked file removed from the working directory.
            continue
        if stat.S_ISDIR(mode):
            continue
        name = path.as_posix()
        modes[name] = mode
        if name == SKILL_LINK and stat.S_ISLNK(mode):
            files[name] = os.readlink(bytes(path))
        elif stat.S_ISREG(mode) and needs_content(name):
            files[name] = path.read_bytes()
        else:
            files[name] = b''
    return inventory(files, modes, worktree)


def check_archive(source):
    """Check a Git ZIP with or without a common top-level directory, in place."""
    files, modes = {}, {}
    with zipfile.ZipFile(source) as archive:
        entries = archive.infolist()
        roots = {item.filename.partition('/')[0] for item in entries}
        prefix = ''
        if len(roots) == 1:
            root = roots.pop() + '/'
            if root + MANIFEST in archive.namelist():
                prefix = root
        for item in entries:
            path = PurePosixPath(item.filename)
            canonical = str(path) + ('/' if item.filename.endswith('/') else '')
            if (not path.parts or path.is_absolute() or '..' in path.parts or
                    '\\' in item.filename or canonical != item.orig_filename):
                raise ValueError(f'Ungültiger ZIP-Pfad: {item.filename!r}')
            if item.is_dir():
                continue
            name = item.filename[len(prefix):]
            if name in files:
                raise ValueError(f'Doppelter ZIP-Eintrag: {name!r}')
            modes[name] = item.external_attr >> 16
            is_link = name == SKILL_LINK and stat.S_ISLNK(modes[name])
            files[name] = archive.read(item) if is_link or needs_content(name) else b''
    return inventory(files, modes)


def main():
    parser = argparse.ArgumentParser(description='Dateien der Projektvorlage prüfen.')
    parser.add_argument('--archive', metavar='DATEI', help='Nur die angegebene ZIP-Datei prüfen.')
    args = parser.parse_args()
    try:
        if args.archive is not None:
            found = [f'Archiv: {x}' for x in check_archive(args.archive)]
            success = 'Angegebene ZIP-Datei geprüft.'
        elif Path('.git').is_symlink():
            raise ValueError('Symbolischem Link .git wird nicht gefolgt')
        elif os.path.lexists('.git'):
            found = [f'Arbeitsbaum: {x}' for x in check_directory(True)]
            archive = git('archive', '--format=zip', 'HEAD')
            found.extend(f'Archiv: {x}' for x in check_archive(BytesIO(archive)))
            success = 'Vorlagenbestand und Git-Archiv von HEAD geprüft.'
        else:
            print('Kein eigenes .git vorhanden. Das Git-Archiv wird nicht geprüft.')
            found = [f'Kopie: {x}' for x in check_directory(False)]
            success = 'Entpackte Vorlage geprüft.'
    except (OSError, ValueError, RuntimeError, zipfile.BadZipFile, zlib.error, EOFError) as error:
        print(f'Vorlagenprüfung nicht möglich: {error}', file=sys.stderr)
        return 2
    if found:
        print('Fehler im Vorlagenbestand:', *found, sep='\n', file=sys.stderr)
        return 1
    print(success)
    return 0


if __name__ == '__main__':
    sys.exit(main())
