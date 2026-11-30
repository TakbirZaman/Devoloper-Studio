# Filament

Fast admin panels, back offices, and internal tools. **Check the installed Filament major version first** (`composer show filament/filament`); APIs, namespaces, and generators differ between majors. Read the current docs before writing code.

## Rules

- Generate with `php artisan make:filament-resource Model --generate`, then refine.
- **Authorization:** Filament uses your Laravel policies. Write them. Restrict panel entry with `canAccessPanel()` on the User model.
- **Scope queries** in `getEloquentQuery()` (tenant, owner) so tables, relation managers, and global search obey it.
- **N+1 in tables:** `->modifyQueryUsing(fn ($q) => $q->with(...))`, or eager load in `getEloquentQuery()`; avoid computed columns that query per row.
- Tables: searchable/sortable only on indexed columns, `->defaultPaginationPageOption`, filters for common slices, bulk actions with authorization.
- Forms: use Laravel validation rules, `->required()`, `->unique(ignoreRecord: true)`, relationship selects with `->searchable()->preload()` only for small sets.
- Actions that do real work (refund, import, send) call your Action classes, not inline logic. Queue slow ones and notify.
- Multi tenancy: Filament has built in tenancy; align it with your tenant model (`multi-tenancy.md`).
- Widgets and dashboards: cache heavy stats, query summaries not rows.
- Custom UI: build custom Livewire components or Blade views sparingly; prefer built in components.
- Test with Livewire testing helpers against pages, tables, and actions (`livewire(ListOrders::class)->assertCanSeeTableRecords(...)`).
- Don't expose the panel on a guessable public path without auth, 2FA for admins, and rate limits.
