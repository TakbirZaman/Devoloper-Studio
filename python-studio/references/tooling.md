# Project tooling

## Setup with uv

```bash
uv init myapp && cd myapp
uv add fastapi "uvicorn[standard]" pydantic-settings
uv add --dev pytest pytest-asyncio httpx ruff mypy
uv run pytest
uv lock && uv sync --frozen   # in CI and Docker
```

Commit `pyproject.toml` and `uv.lock`. Pin the Python version in `.python-version` or `requires-python`. If the repo uses poetry, pip-tools, or pipenv, stay with it.

## pyproject sketch

```toml
[tool.ruff]
line-length = 100
target-version = "py312"   # match requires-python

[tool.ruff.lint]
select = ["E","F","I","B","UP","S","C4","SIM","ASYNC","RUF"]

[tool.mypy]
strict = true
plugins = ["pydantic.mypy"]

[tool.pytest.ini_options]
addopts = "-q --strict-markers"
asyncio_mode = "auto"
```

Adjust rules to the existing codebase; don't flood a legacy repo with new violations. Ratchet instead.

## Habits

- `ruff format` + `ruff check --fix` before every commit. Pre-commit hook for both plus the type checker.
- Type check in CI. Add types to new code first, legacy second.
- Layout: `src/` layout for libraries, flat `app/` for services.
- Dev vs prod dependencies separated. No unpinned prod deps in Docker builds.
- `python -m` over bare scripts for module execution.
- Audit deps: `uv pip audit` or `pip-audit`, and Dependabot or Renovate.
