# Installation and removal safety

## Distribution status

This collection has unresolved per-file provenance and license questions. It is not a cleared distribution package. Prefer the original authorized source for each skill, with an immutable version and applicable license. Do not recommend bulk copying or redistribution of this repository until the review is complete. See [PROVENANCE.md](../PROVENANCE.md).

## Existing authorized local copies

Python 3.10+ is required; Python 3.12+ is recommended on Windows for junction detection. The existing installer is retained for authorized local copies. It preflights destination paths and refuses existing folders; it does not establish redistribution rights. A dry run does not create files.

Use an isolated temporary home when testing an authorized local copy: `python scripts/install.py --home PATH_TO_EXISTING_TEST_HOME --claude --dry-run`. Inspect the plan and source permissions before taking any further action. There is no automatic update or merge operation. The Bash entry point forwards to Python.

## Removal

Identify precisely which folders the installer created, check for local modifications, and back up as needed. Remove only the individual folders you own and intend to remove. Do not delete an entire shared skills directory or other platform configuration. The installer has no automatic uninstall or overwrite feature.

## Future release requirements

For each item, record original author, immutable upstream URL/commit, applicable license and notices, locally modified files and redistribution evidence. Only cleared items may enter a new distributable package. Keep separate permission and compatibility checks; a passing technical test is not legal clearance.
