"""Zeige einen Sortierplan ohne Schreibzugriff."""
from pathlib import Path
import sys


def plan(directory):
    for file in sorted(directory.iterdir()):
        if file.is_file() and not file.is_symlink():
            group = "Bilder" if file.suffix.lower() in {".jpg", ".png"} else "Sonstige"
            yield f"{file.name} -> {group}/{file.name}"


if __name__ == "__main__":
    print(*plan(Path(sys.argv[1])), sep="\n")
