#!/usr/bin/env python3
"""Behavioural checks for template download protection."""
import importlib.util
from io import BytesIO
import os
from pathlib import Path
import unittest
import subprocess
import sys
import tempfile
import zipfile

spec = importlib.util.spec_from_file_location('download_check', 'scripts/check-template-download.py')
check = importlib.util.module_from_spec(spec)
spec.loader.exec_module(check)


class DownloadChecks(unittest.TestCase):
    def test_video_and_subtitle_formats_case_insensitive(self):
        for suffix in check.VIDEO:
            with self.subTest(suffix=suffix):
                self.assertTrue(check.check({'nested/CLIP' + suffix.upper(): b''}))

    def test_script_names_and_content(self):
        for name in ('assets/metrics/analytics.min.js', 'src/TRACKING/main.py',
                     'src/telemetry.ts', 'js/my-statistik.mjs', 'web/tracker.cjs',
                     'web/matomo' + '.js', 'web/plausible.jsx', 'statistics.js'):
            with self.subTest(name=name):
                self.assertTrue(check.check({name: b'hello'}))
        for body in (b'/v1/' + b'count', b'matomo' + b'.js', b'plausible.io/' + b'js/'):
            with self.subTest(body=body):
                self.assertTrue(check.check({'assets/renamed.js': body}))

    def test_no_false_positive_on_documentation_and_examples(self):
        files = {'docs/assets/video.jpg': b'', 'docs/assets/video-en.jpg': b'',
                 'docs/analytics.md': b'tracking', 'src/app.js': b'fetch(event); count++'}
        self.assertEqual(check.check(files), [])

    def test_exception_requires_exact_path_and_reason(self):
        files = {'src/tracker.js': b'', check.EXCEPTIONS: b'{"src/tracker.js":"Testfall"}'}
        self.assertEqual(check.check(files), [])
        files['src/other-tracker.js'] = b''
        self.assertEqual(len(check.check(files)), 1)
        for invalid in (b'{"*.js":"x"}', b'{"src/tracker.js":" "}',
                        b'{"../tracker.js":"x"}', b'[]'):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                check.check({check.EXCEPTIONS: invalid})

    def test_zip_content_is_checked(self):
        buf = BytesIO()
        with zipfile.ZipFile(buf, 'w') as archive:
            archive.writestr('video/movie.MOV', b'video')
            archive.writestr('src/example.js', b'/v1/' + b'count')
            archive.writestr('docs/assets/video.jpg', b'image')
        findings = check.check_archive(buf)
        self.assertTrue(any('Kopierliste fehlt' in f for f in findings))
        self.assertTrue(any('movie.MOV' in f for f in findings))
        self.assertTrue(any('example.js' in f for f in findings))
        self.assertFalse(any('video.jpg' in f for f in findings))

    def test_invalid_archive_path(self):
        buf = BytesIO()
        with zipfile.ZipFile(buf, 'w') as archive:
            archive.writestr('Vorlage-master/../fremd', b'')
        with self.assertRaisesRegex(ValueError, 'ZIP-Pfad'):
            check.check_archive(buf)


class DownloadSources(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name) / 'Vorlage'
        self.root.mkdir()
        self.manifest = self.root / check.MANIFEST
        names = check.EXECUTABLES | {check.MANIFEST, 'EINSTEIGER.md', 'skills/README.md'}
        for name in names:
            path = self.root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('Beispiel\n')
            if name in check.EXECUTABLES:
                path.chmod(0o755)
        self.link = self.root / check.SKILL_LINK
        self.link.parent.mkdir()
        self.link.symlink_to('../skills')
        self.manifest.write_text('\n'.join(sorted(names | {check.SKILL_LINK})) + '\n')

    def git(self, *args):
        return subprocess.check_output(
            ['git', '-c', 'core.hooksPath=/dev/null', '-c', 'commit.gpgsign=false',
             '-c', 'user.name=Test', '-c', 'user.email=test@example.invalid', *args],
            cwd=self.root, env={k: v for k, v in os.environ.items() if not k.startswith('GIT_')})

    def commit(self, attributes=''):
        self.git('init', '-q', '-b', 'test')
        (self.root / '.gitattributes').write_text('/.gitattributes export-ignore\n' + attributes)
        self.git('add', '-f', '.')
        self.git('commit', '-qm', 'fixture')

    def verify(self, status, *args):
        result = subprocess.run([sys.executable, '-B', Path(check.CHECKER).resolve(), *args],
                                cwd=self.root, capture_output=True, text=True)
        self.assertNotIn('Traceback', result.stderr)
        self.assertEqual(result.returncode, status, result.stdout + result.stderr)
        return result.stdout + result.stderr

    def test_unpacked_copy_ignores_parent_repository(self):
        self.git('init', '-q', '-b', 'test', '..')
        self.assertIn('Git-Archiv wird nicht geprüft', self.verify(0))
        (self.root / 'clip.mov').write_bytes(b'test')
        (self.root / 'fremd').symlink_to('../.git')
        output = self.verify(1)
        self.assertIn('Kopie: clip.mov: Video-', output)
        self.assertIn('Kopie: fremd: reguläre Datei erwartet', output)
        self.assertNotIn('Kopie: fremd/', output)
        (self.root / '.git').symlink_to('../.git')
        self.assertIn('Link .git', self.verify(2))

    def test_real_git_archive_detects_deleted_worktree_file(self):
        (self.root / 'clip.mov').write_bytes(b'test')
        self.commit()
        (self.root / 'clip.mov').unlink()
        self.assertIn('Archiv: clip.mov: Video-', self.verify(1))

    def test_archive_uses_committed_copy_list(self):
        self.commit()
        (self.root / 'Entwurf.md').write_text('Neu')
        self.assertIn('Arbeitsbaum: Entwurf.md', self.verify(1))
        self.manifest.write_text(self.manifest.read_text() + 'Entwurf.md\n')
        self.assertIn('Git-Archiv von HEAD geprüft', self.verify(0))

    def test_export_ignore_and_unwanted_maintenance_file(self):
        notes = self.root / 'docs/entwicklung/UEBERGABE.md'
        notes.parent.mkdir(parents=True)
        notes.write_text('Pflegenotiz')
        self.commit('/EINSTEIGER.md export-ignore\n')
        output = self.verify(1)
        self.assertIn('Archiv: EINSTEIGER.md: fehlt', output)
        self.assertIn('Archiv: docs/entwicklung/UEBERGABE.md: nicht in', output)
        self.assertNotIn('Arbeitsbaum:', output)

    def test_archive_detects_lost_permissions_and_wrong_skill_link(self):
        script = self.root / 'scripts/check.sh'
        script.chmod(0o644)
        self.link.unlink()
        self.link.symlink_to('../docs')
        self.commit()
        script.chmod(0o755)
        self.link.unlink()
        self.link.symlink_to('../skills')
        output = self.verify(1)
        self.assertIn('Archiv: scripts/check.sh: nicht ausführbar', output)
        self.assertIn('Archiv: .agents/skills: symbolischer Link', output)
        self.assertNotIn('Arbeitsbaum:', output)

    def test_explicit_prefixed_zip_only(self):
        self.commit()
        path = self.root / 'Vorlage.zip'
        path.write_bytes(self.git('archive', '--format=zip', '--prefix=Vorlage-master/', 'HEAD'))
        self.verify(0, '--archive', path)
        self.assertFalse((self.root / 'Vorlage-master').exists())
        with zipfile.ZipFile(path, 'a') as archive:
            archive.writestr('Vorlage-master/clip.mov', b'video')
        self.assertIn('Archiv: clip.mov: Video-', self.verify(1, '--archive', path))
        path.write_bytes(b'Kein ZIP')
        self.assertIn('nicht möglich', self.verify(2, '--archive', path))

    def test_missing_head_is_reported(self):
        self.git('init', '-q', '-b', 'test')
        self.assertIn('HEAD', self.verify(2))


if __name__ == '__main__':
    unittest.main()
