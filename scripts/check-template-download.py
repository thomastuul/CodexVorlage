#!/usr/bin/env python3
"""Check template contents and the Git archive without network access."""
from io import BytesIO
from pathlib import PurePosixPath
import subprocess
import sys
import zipfile


def forbidden(name):
    path = PurePosixPath(name)
    lower = name.lower()
    return (path.suffix.lower() in {".mp4", ".webm", ".vtt"}
            or path.name.lower() == "statistics.js"
            or "projekt-reichweitenanalyse" in lower
            or "src/collector/" in lower)


def main():
    tracked = subprocess.check_output(
        ["git", "ls-files", "--cached", "--others", "--exclude-standard", "-z"]
    ).decode().split("\0")
    archive = subprocess.check_output(["git", "archive", "--format=zip", "HEAD"])
    with zipfile.ZipFile(BytesIO(archive)) as zipped:
        names = tracked + zipped.namelist()
    found = sorted({name for name in names if name and forbidden(name)})
    if found:
        print("Unzulässige Dateien im Vorlagen-Download:", *found, sep="\n", file=sys.stderr)
        return 1
    print("Vorlagenbestand und Git-Archiv ohne Videos und Statistikskript geprüft.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
