# Changelog

All notable changes to this project are documented here. 

## [Unreleased]

## [0.6.1] - 2026-12-31

### Added

- **The `northwind` catalog in French, Spanish, Italian and Portuguese (Brazil)**: `model/<locale>/model.json` with names
  of that language, as the German model has them.
- Labels and descriptions of the measures in these languages and in German: `model/<locale>/measures.json`.
- `order_nulls_stable` and `order_nulls_distinct_stable`: where NULL stands in a sort. They need a `koryki-core` that
  knows `ASC_NULLS_FIRST` and `DESC_NULLS_FIRST`.
- The test bed `keys` has two tables with versions of a thing, `check_key_from` and `check_key_to`, and their
  `businessKey`.

### Changed

- **Breaking: the catalogs state the name of a thing as `nameColumns`** at the table; `namePos` at the columns is gone. A
  `koryki-core` that knows only `namePos` finds no names in them.
- The SQL goldens of PostgreSQL, Oracle, SQL Server, MariaDB, SQLite and Snowflake say where NULL sorts: last. No result
  changed. All eight dialects were run.

## [0.6.0] - 2026-12-29

### Added

- **The bed `keys`** (`ai/koryki/databases/keys`, with its script `keys.sql`): three small tables for the keys no other
  catalog has: a unique key beside a primary key, a unique key without one, and no key.

### Changed

- **Breaking:** each table in `db.json` states its key as `primaryKey`, a list of columns, and `pkPos` at the columns is
  gone. A koryki-core that does not know `primaryKey` ignores it without a message and sees no key.
- `unique` at an index is gone; the primary key said the same.

## [0.5.3] - 2026-12-05

### Fixed

- **`same_country` is the default link** (`default: true`, in the English and German model) of customers, suppliers,
  employees and orders with `countries`. Since 0.5.2 the second link `country_of` made `FIND orders o, o countries c`
  fail with "cant resolve link country_of countries orders": the pair had two links and no default. A query that
  names its link was not affected. `country_of` stays for `VIA country_of` from a country to what lives there.

## [0.5.2] - 2026-12-05

### Added

- **The measures corpus** (`queries/kql/measures`, goldens per dialect) now holds 24 queries, all run with
  the rows of the DuckDB golden on SQL Server, Snowflake, PostgreSQL, MariaDB, Oracle, Trino, SQLite and
  DuckDB: a derived and a joined measure, `chained_join_measure` in the plain form, a `ROLLUP` over an
  expression key, `DISTINCT`, block pass-through, and four queries for a domain of its own per measure
  (`rooted_left_flow`, `rooted_rollup`, `rooted_null_group`, `rooted_cross_small`). The self relation
  `reports_to` gives `rooted_null_group` its row without a partner, so no extra data was needed.
- **Northwind as an Ossie model** (`ossie/northwind.ossie.yaml`, Layer 1), and fixtures and goldens on all
  eight dialects for the Ossie functions and `try_to_*`.
- `country_of`, the inverse of `same_country`, and a block join fixture (`block_join_explicit_columns`).
- The integrity test knows `flatsql` as a kind of golden.
- `to_utc_date` and `at_zone_date` in the temporal bed: `to_utc` and `at_zone` of a `DATE`, which is its midnight
  (goldens for all eight dialects; SQLite has the violation). They need a `koryki-core` that reads a date given to a zone
  function as its midnight.

### Changed

- The Snowflake goldens of the temporal bed (`to_utc_date`, `at_zone_date`), the block join and the rooted
  measures queries are written; Snowflake was offline when those fixtures were added.
- The MariaDB JDBC driver is 4.0.0 (was 3.5.10); the other Gradle dependencies follow Dependabot's
  minor and patch group.
- **Breaking: `DATE_WALLCLOCK` is gone from the temporal bed.** A date is a calendar day and is never
  converted between time zones, as in OrionBelt and Apache Ossie, so `date_new_york` is a plain `DATE`
  in the eight `temporal` catalogs and `zoned_wallclock_date` (query, goldens and CSV) is removed. It needs
  a `koryki-core` that refuses the encoding.
- `now()`, `clock_now()`, `today()` and the current-time conformance query render the current time in the
  model zone: the goldens of the dialects that changed are regenerated (DuckDB, the generic one, PostgreSQL,
  MariaDB, Oracle, Trino, SQL Server and Snowflake; SQLite is unchanged, it is UTC only).
- MariaDB: the wall-clock columns of `check_temporal` (`timestamp_timestamp`, `ts_new_york`,
  `time_from_timestamp`, `ts_diff_base`, `ts_diff_intraday`, `ts_diff_multiday`) are `DATETIME`, not
  `TIMESTAMP`. A `TIMESTAMP` is an instant that follows the session zone, so a wall-clock in one moves with
  a non-UTC model zone. A bed created earlier needs `ALTER TABLE check_temporal MODIFY … DATETIME NULL` for
  those six columns (under `SET time_zone = '+00:00'`).
- `to_utc`, `docs/datetime/to_utc` and `zoned_wallclock_timestamp` goldens (SQL of the generic dialect and
  seven engines, and the IQL of the last): a wall-clock declared in a zone with daylight saving time is
  read as its first occurrence on the doubled hour, which is a `CASE` that repeats the conversion. The
  result files are unchanged. The comment of `zoned_wallclock_timestamp.kql` no longer calls the overlap hour
  not portable. It needs a `koryki-core` with the same rule.

## [0.5.1] - 2026-11-27

### Added

- Every published module ships a CycloneDX 1.6 SBOM as `<artifact>-<version>-cyclonedx.json` next to its
  jar, signed with the rest of the release. The modules are data and scripts without runtime
  dependencies, so the lists of components are empty: the file says exactly that. It carries a
  generation time and a serial number, so it is not reproducible.

## [0.4.0] - 2026-10-17

### Added

- The schema `unnest` of the fixture corpus: seventeen queries that all eight dialects run over their
  complex bed, and nine `invalid_*` queries that must be refused. A list of structs and a list of
  scalars made into rows, with the position of the element, aggregated and filtered, in the outer
  form, from what a lambda made, from the rows of an earlier unnest, and the array that the catalog
  declares inside JSON. The results are shared; the SQL, and what a dialect cannot do, are per
  dialect (`expected/<dialect>/unnest/sql` and `violations`): SQLite, MariaDB and SQL Server have no
  lists and reject the queries that read one, Oracle has no position for a collection's elements,
  and Trino, Snowflake, Oracle and SQL Server take no condition on the rows of an outer unnest.
  Snowflake `FLATTEN` leaves a NULL element out, which `unnest_tags` and `unnest_tags_position` say
  with `// ignore=snowflake`. [`SPEC.md`](SPEC.md) describes the schema; the format version stays 1.
  It is for `koryki-core` 0.4.0, which reads a list made into rows as a source.

## [0.2.3] - 2026-10-15

### Changed

- The complex and temporal models say in their own words everything their schema says: the
  attributes carry the wording of the parts of nested columns as `members`, and
  `time_sec_from_midnight` its description. The German Northwind model has the two labels it left
  out (`shippers.company_name`, `suppliers.phone`).

### Added

- `check_shared` on every dialect: a table whose columns `home` and `work`, and the elements of
  `route`, are one concept `point`, defined once in the `concepts` of the schema and worded once in a
  `notions` entry of the model, in English and German. DuckDB, PostgreSQL (composite type), Oracle
  (object type and VARRAY), Trino and Snowflake store it natively, MariaDB, SQL Server and SQLite as
  JSON. Catalog `<dialect>/databases/shared`, script `data_check_shared.sql`, and a `createShared`
  task for PostgreSQL, MariaDB, Oracle, SQL Server and Snowflake that creates only that table. On
  Trino the script runs with `createDatabase`; in SQLite it is part of the built database.
- `CatalogWordingTest` in the `catalog` module: every model leaves no word of its `db.json`
  unsaid, for the columns, for the parts of nested columns and for the shared concepts.

## [0.2.2] - 2026-10-15

### Changed

- **Breaking:** every `db.json` says what a column is, and what it means, in a `concept` of the
  column (`typeFamily`, `typeEncoding`, `dialectType`, `label`, `comment`, `description`, `unit`,
  `quantity`, `presentation`), or in a `conceptRef` naming a concept of the schema's `concepts`.
  The same fields directly on a column are gone. A reader of the old layout, such as `koryki-core`
  0.2.1 or the released `koryki-derivation`, no longer reads these catalogs; `koryki-core` and
  `koryki-derivation` have to be released with them.
- A concept of a container (ARRAY, STRUCT, MAP, JSON with a declared shape) names its parts in
  `entries`, each the spelling of a type, the name of a concept, or a concept of its own.
- The JDBC drivers of the database builders are versions of the catalog of the build
  (`libs.versions.toml`), aligned with `koryki-java/core`; `spotless` 8.10.3.

### Added

- `check_complex` in the DuckDB database: one column per shape of ARRAY, STRUCT, MAP and JSON,
  nested up to four levels, three rows (full, empty or NULL containers, NULL elements). Catalog
  `duckdb/databases/complex` and the fixture queries with their goldens: selectors, lambdas, casts
  of a JSON member, the list functions, flatten views of the list columns, declared members of the
  JSON column, and hostile keys and lambda parameters.
- `check_complex` on the other dialects: the full set on PostgreSQL, Oracle, Trino (in its memory
  catalog) and Snowflake, the JSON column on MariaDB, SQL Server and SQLite; each with its catalog.
- The database builders of the other dialects moved here from `koryki-java/core`: modules
  `postgresql`, `mariadb`, `oracle`, `mssql`, `snowflake` and `sqlite` hold the scripts and a
  `createDatabase` task each, `loader` the shared script splitter and connection. A schema change no
  longer needs a release of `core`.
- `koryki-northwind-sqlite`: the SQLite database, built from the scripts when the artifact is built.
  `core` no longer carries a committed `northwind.sqlite`.

## [0.2.1] - 2026-09-27

### Added

- Block-chain fixtures: a block that uses an earlier sibling block as its leading source, the way a
  SQL CTE may select from an earlier CTE. Three queries, `block_chain`, `block_chain_join` and
  `block_chain_three_deep`, with their SQL, CSV and German translation goldens.

## [0.2.0] - 2026-09-27

### Added

- Fixtures for the aggregate functions `median`, `quantile_cont` and `quantile_disc` and for the
  window function `percent_rank`, among the function docs, with two queries over the categories
  (`aggregate_median_quantile_by_category`, `window_percent_rank_revenue_per_category`); SQL, CSV and
  German translation goldens for each.

### Changed

- `jackson-databind` 3.2.2 to 3.2.3.

## [0.1.2] - 2026-09-22

### Changed

- POM metadata: added an `<organization>` block (`koryki`, https://koryki.ai), and rewrote the
  `koryki-northwind-catalog` and `koryki-northwind-duckdb` descriptions to name the project and its
  purpose instead of only listing the files in the jar — both were indexed by Maven Central Search
  and mvnrepository.com under the old, terser text.
- Corrected the POM developer contact email.

### Fixed

- `README.md` and `SECURITY.md` still referenced the pre-0.1.1 artifact ID `koryki-catalog` in
  dependency snippets and verification commands; both now say `koryki-northwind-catalog`.

## [0.1.1] - 2026-09-20

### Changed

- **Breaking:** renamed the `catalog` module's Maven artifact ID from `koryki-catalog` to
  `koryki-northwind-catalog`, matching `koryki-northwind-duckdb`'s naming.

## [0.1.0] - 2026-09-20

Initial release. Publishes two signed artifacts to Maven Central:

- `ai.koryki.northwind:koryki-catalog` — `db.json` (physical schema) and `model.json` (semantic
  layer) for the shared test databases.
- `ai.koryki.northwind:koryki-northwind-duckdb` — DDL, per-table data scripts and the prebuilt
  `northwind.duckdb` for the Northwind sample database.

Both ship with sources and javadoc jars, `LICENSE`/`NOTICE` bundled into every jar, JAR
specification/implementation manifest attributes, JaCoCo coverage reports, and code formatted with
Spotless (`google-java-format`, AOSP style). Releases are signed in CI with an in-memory PGP key and
published to Maven Central via the Central Portal.

[0.4.0]: https://github.com/koryki-java/northwind/compare/v0.2.3...v0.4.0
[0.2.3]: https://github.com/koryki-java/northwind/compare/v0.2.2...v0.2.3
[0.2.2]: https://github.com/koryki-java/northwind/compare/v0.2.1...v0.2.2
[0.2.1]: https://github.com/koryki-java/northwind/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/koryki-java/northwind/compare/v0.1.2...v0.2.0
[0.1.2]: https://github.com/koryki-java/northwind/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/koryki-java/northwind/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/koryki-java/northwind/releases/tag/v0.1.0
