# Timarys

Independent Prima site project. Core and modules are exact approved dependencies in `prima.site.json`; their sources and Git history do not belong in this repository.

The environment JSON contains only public identity. Keep credentials and keys in ignored environment files or the deployment secret store. Each environment owns its PostgreSQL database, cache namespace, private/public storage and session directory. Different ports do not isolate cookies; use distinct hostnames.

The theme uses the locked Core asset pipeline and existing Bootstrap primitives. Runtime Composer/npm lockfiles belong to the pinned Core package; this project does not duplicate their dependency graph.

Review dependency references, theme and public content before preparing a release. A source lock records measured package integrity; it does not itself prove remote publication. Unpublished development snapshots must never enter a production build.
