# Flask

Use when the project is already Flask or the app is small and server rendered. For new JSON APIs prefer FastAPI. Check the installed Flask version.

## Layout

```
app/
  __init__.py     # create_app()
  extensions.py   # db, migrate, login_manager instances
  config.py
  blueprints/<feature>/{routes.py,services.py,schemas.py}
  models/
  templates/, static/
```

## Rules

- **App factory** (`create_app(config)`), extensions initialized with `init_app`. No global `app` imported everywhere.
- **Blueprints** per feature. Keep routes thin, logic in services.
- **Validation:** Pydantic or marshmallow at the boundary. Never trust `request.json` shape.
- **DB:** Flask-SQLAlchemy (2.0 style `db.session.execute(select(...))`) + Flask-Migrate (Alembic). See `database.md`.
- **Config:** classes or env driven, `SECRET_KEY` from env, `DEBUG` off in production.
- **Errors:** `@app.errorhandler` mapping domain exceptions to JSON or templates.
- **Auth:** Flask-Login for sessions, Flask-JWT-Extended for tokens. See `auth.md`.
- **CSRF:** Flask-WTF `CSRFProtect` for cookie auth forms.
- **Security headers / CORS:** Flask-Talisman, Flask-CORS with explicit origins.
- **Context gotchas:** `current_app`, `g`, and `request` need an app/request context. In scripts and tests use `with app.app_context():`.
- **Serve:** gunicorn, never `flask run` in production.
- **Tests:** `app.test_client()`, fresh app per test via the factory, DB rollback fixture. See `testing-pytest.md`.
- **Async views** work but run per request in a thread; real async workloads belong in FastAPI/Quart.
