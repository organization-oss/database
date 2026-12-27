# database

Source-of-truth schema and migrations for the shared public-apps backend.

One database, with app-owned tables/namespaces for public tools and games. Each
app owns its payload validation; the shared core stores state snapshots and
append-only events with user ownership.
