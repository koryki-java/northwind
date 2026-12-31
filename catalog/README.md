# koryki catalog

The catalog files a koryki implementation needs in order to resolve queries:

- **`db.json`** — the physical schema: tables, columns, types, keys, relations.
- **`model.json`** — the semantic layer per language: entities, attributes, links with their names
  and descriptions. These names are the vocabulary KQL is written in.

They live here rather than in the individual modules because several implementations need them —
the Java implementation via the classpath.

## Layout

The directories under `src/main/resources/` **are** the classpath paths under which the
`CatalogLoader` looks for the files. They must therefore not be rearranged.

Two rules, and the path tells you which one applies:

```
ai/koryki/databases/<schema>/            shared — one catalog that all dialects read
ai/koryki/<dialect>/databases/<schema>/  per dialect, because the physical types differ
```

`<schema>` is `northwind`, `keys`, `typecheck`, `temporal` or `complex`; below it live `db.json` and
`model/<locale>/model.json` with `<locale>` = `en` or `de`. `northwind` has four more: `es`, `fr`, `it` and `pt`
(Portuguese as written in Brazil). In each of them the entities, attributes and links have names of that language,
without accents, because KQL names are ASCII; `table`, `column` and `canonical` say which English name is meant.
`model/<locale>/measures.json` holds the labels and descriptions of the measures; their names stay English.

The difference is not a formality. `northwind` is **dialect-neutral** — its type names are those of
the standard (`character varying`, `smallint`, `real`), and the same catalog answers the queries for
all eight dialects. `temporal` and `typecheck`, by contrast, exist per dialect with that dialect's
own type names (`TIMESTAMP`, `INTERVAL`, `NUMBER`), because those very differences are what they
check.
`complex` exists for DuckDB only: ARRAY, STRUCT and MAP, nested to any depth, have no counterpart in most
of the other dialects, and its `dialectType` is the full nested spelling DuckDB prints.

Until July 2026 the shared northwind catalog lived under `ai/koryki/databases/duckdb/northwind/`.
The path lied: it named a dialect for something everyone reads, and forced every implementation into
a special rule. The duckdb-specific catalogs moved to `ai/koryki/duckdb/databases/` in the process,
where those of the other seven already were.

`keys` holds the keys no other catalog has: a unique key beside a primary key, a unique key without one, and no key.
It is shared like `northwind` and brings its own script, `ai/koryki/databases/keys/keys.sql`, which a test runs in an
empty DuckDB; no Northwind database holds its tables.

One exception remains:

```
ai/koryki/core/oraview/   special case for the view tests, without a databases level
```

## Why each dialect gets its own db.json

The same table has different types per database — Oracle has no `BIGINT`, SQLite no `NUMBER`. The
`db.json` reflects that. The `model.json`, by contrast, is the business view and is structurally
identical across dialects.
