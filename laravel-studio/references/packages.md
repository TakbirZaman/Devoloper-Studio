# Developing Laravel packages

Use when extracting reusable code or publishing to Packagist. Check the current "Package Development" docs for the target Laravel version.

## Scaffold

```
my-package/
  composer.json
  src/MyPackageServiceProvider.php
  config/my-package.php
  database/migrations/
  resources/views/
  routes/
  tests/        # Orchestra Testbench
```

`composer.json`: PSR-4 autoload, `extra.laravel.providers` for auto discovery, `require` constraints for supported PHP and `illuminate/*` versions.

## Rules

- **Service provider** registers config (`mergeConfigFrom`), publishes assets with tags (`publishes`), loads migrations/views/routes, and registers console commands.
- Don't force migrations on users when a publishable stub is better; use `loadMigrationsFrom` only when stable.
- Don't use `env()` in the package; read `config('my-package.*')`.
- Namespaced config keys, tables, routes, and view names to avoid collisions.
- **Test with Orchestra Testbench** across the supported Laravel and PHP matrix in CI.
- Support a sensible version range; drop old versions on major releases with a clear upgrade guide.
- **Facades** only if they add value; always provide the underlying class for injection.
- SemVer, `CHANGELOG.md`, `UPGRADE.md`, README with install, config, usage.
- Static analysis (PHPStan/Larastan), Pint, and security policy.
- Local development: Composer `path` repository to symlink into a test app.
- Publish: push to a VCS repo, tag a release, submit to Packagist, set up the GitHub webhook for auto updates. Check the vendor/package name isn't taken or confusing.
