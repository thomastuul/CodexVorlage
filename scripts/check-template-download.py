#!/usr/bin/env python3
"""Check template filenames and selected script contents, including Git archives."""
from io import BytesIO
from pathlib import Path, PurePosixPath
import json
import re
import subprocess
import sys
import zipfile

VIDEO = {'.mp4', '.webm', '.mov', '.m4v', '.mkv', '.avi', '.mpeg', '.mpg',
         '.ogv', '.ts', '.mts', '.m2ts', '.wmv', '.flv', '.3gp', '.3g2',
         '.vob', '.mxf', '.vtt', '.srt', '.ass', '.ssa'}
SCRIPT = {'.js', '.mjs', '.cjs', '.ts', '.tsx', '.jsx', '.py', '.html'}
NAMES = re.compile(r'analytics|tracking|telemetry|statistik|statistics|tracker|matomo|plausible', re.I)
SIGNATURES = (b'/v1/count', b'matomo.js', b'plausible.io/js/')
CHECKER = 'scripts/check-template-download.py'
EXCEPTIONS = 'scripts/download-check-exceptions.json'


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
    exceptions = load_exceptions(files.get(EXCEPTIONS, b'{}'))
    findings = []
    for name, data in files.items():
        match = reason(name, data)
        if match and name not in exceptions:
            findings.append(f'{name}: {match}')
    return sorted(findings)


def main():
    names = subprocess.check_output(
        ['git', 'ls-files', '--cached', '--others', '--exclude-standard', '-z']
    ).decode().split('\0')
    files = {name: (b'' if Path(name).is_symlink() else Path(name).read_bytes())
             for name in names if name and (Path(name).is_file() or Path(name).is_symlink())}
    archive = subprocess.check_output(['git', 'archive', '--format=zip', 'HEAD'])
    with zipfile.ZipFile(BytesIO(archive)) as zipped:
        archived = {entry.filename: (b'' if entry.external_attr >> 16 & 0o170000 == 0o120000
                                     else zipped.read(entry))
                    for entry in zipped.infolist() if not entry.is_dir()}
    try:
        found = [*(f'Arbeitsbaum: {x}' for x in check(files)),
                 *(f'Archiv: {x}' for x in check(archived))]
    except (ValueError, json.JSONDecodeError) as error:
        print(f'Ungültige Ausnahmeliste: {error}', file=sys.stderr)
        return 2
    if found:
        print('Unzulässige Dateien im Vorlagen-Download:', *found, sep='\n', file=sys.stderr)
        return 1
    print('Vorlagenbestand und Git-Archiv geprüft.')
    return 0


if __name__ == '__main__':
    sys.exit(main())
