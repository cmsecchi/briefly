"""Entry point for `python -m briefly`.

`make dev` calls this. Until the pipeline exists it only prints the version, so the four make
commands work from the first commit.
"""

from briefly import __version__


def main() -> None:
    """Print the version; the pipeline stages will be wired here."""
    print(f"briefly {__version__}")


if __name__ == "__main__":
    main()
