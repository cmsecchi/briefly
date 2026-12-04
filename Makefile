# Makefile: the four commands every repo in this system shares: setup, test, lint, dev.
# Agents, CI and people call only these, never the tools behind them, so the workflows copied
# from punchlist work the same whatever this app's stack is.
#
# Stack: Python (uv). The daily pipeline runs in GitHub Actions and publishes a static page.

.PHONY: setup test lint dev

# Install uv if missing (fresh machines may not have it), then every dependency from the lock.
setup:
	command -v uv >/dev/null || pipx install uv
	uv sync --frozen

# All tests, quiet output.
test:
	uv run pytest -q

# Style checks: ruff lint and ruff format, both read-only.
lint:
	uv run ruff check . && uv run ruff format --check .

# Local run of the entry point; becomes "run the pipeline for the demo profile" in milestone 1.
dev:
	uv run python -m briefly
