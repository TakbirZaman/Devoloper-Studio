# Packaging and publishing a library

## Layout

```
mylib/
  pyproject.toml
  src/mylib/{__init__.py,py.typed,...}
  tests/
  README.md, LICENSE, CHANGELOG.md
```

`src/` layout prevents accidentally testing the source tree instead of the installed package. Ship `py.typed` for typed libraries.

## pyproject essentials

```toml
[project]
name = "mylib"
version = "0.1.0"
description = "..."
readme = "README.md"
requires-python = ">=3.10"
license = "MIT"
dependencies = ["httpx>=0.27"]

[project.optional-dependencies]
dev = ["pytest", "ruff", "mypy"]

[project.scripts]
mylib = "mylib.cli:main"

[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"
```

Verify field syntax (especially `license`) against current packaging docs and your build backend.

## Rules

- Dependencies: lower bounds, upper bounds only when known to break. Libraries don't pin; applications do.
- Single source of truth for the version (static, or `hatch-vcs`/`setuptools-scm` from git tags).
- Public API explicit via `__all__`; underscore the rest. SemVer, changelog entry per release, deprecate before removing (`warnings.warn(..., DeprecationWarning)`).
- Test across supported Python versions (nox, tox, or CI matrix). Test the built wheel, not just the source.
- Docs: README with install and quickstart, docstrings, optionally MkDocs.

## Build and publish

```bash
uv build                    # sdist + wheel in dist/
uv publish                  # or: twine upload dist/*
```

- Publish to TestPyPI first for a new project.
- Prefer **Trusted Publishing** (OIDC from GitHub Actions) over long lived API tokens. Use a protected environment/tag trigger.
- Never publish from a dirty tree. Tag the release, build in CI.
- Check the name isn't taken or confusingly close to another package.
- Include a `SECURITY.md` and license file.
