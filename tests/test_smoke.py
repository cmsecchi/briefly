"""Smoke test: the package imports and the entry point runs.

It keeps CI meaningful before the first feature lands.
"""

from briefly import __version__
from briefly.__main__ import main


def test_entry_point_prints_version(capsys):
    main()
    assert capsys.readouterr().out.strip() == f"briefly {__version__}"
