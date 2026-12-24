#!/usr/bin/env python3
"""Behavioural checks for template download protection."""
import importlib.util
from io import BytesIO
from pathlib import Path
import unittest
import subprocess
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
        with zipfile.ZipFile(BytesIO(buf.getvalue())) as archive:
            findings = check.check({n: archive.read(n) for n in archive.namelist()})
        self.assertEqual(len(findings), 2)
        self.assertTrue(any('movie.MOV' in f for f in findings))
        self.assertTrue(any('example.js' in f for f in findings))

    def test_real_git_archive_detects_deleted_worktree_file(self):
        checker = Path('scripts/check-template-download.py').resolve()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            def git(*args):
                subprocess.run(['git', '-C', directory, '-c',
                                'core.hooksPath=/dev/null', *args],
                               check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
            git('init', '-q', '-b', 'test')
            (root / 'clip.mov').write_bytes(b'test')
            git('add', 'clip.mov')
            git('-c', 'user.name=Test', '-c', 'user.email=test@example.invalid',
                'commit', '-qm', 'fixture')
            (root / 'clip.mov').unlink()
            result = subprocess.run(['python3', '-B', str(checker)], cwd=directory,
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 1)
            self.assertIn('Archiv: clip.mov', result.stderr)


if __name__ == '__main__':
    unittest.main()
