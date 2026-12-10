# orbital.posit.co

Documentation site for the two orbital packages: [orbital for R](https://github.com/tidymodels/orbital) and [orbital for Python](https://github.com/posit-dev/orbital).

## Every code chunk is executed

There are no hand-written outputs on this site. Every R and Python chunk runs when the site is built, including the ones that show errors (those are marked `#| error: true`). This is deliberate: the whole promise of orbital is that the converted model gives the same answers as the original, so the docs should demonstrate that rather than assert it.

The practical consequence is that building the site needs both an R and a Python environment, plus DuckDB and SQLite.

## Building

R and Python chunks coexist in one document via the knitr engine, with `{python}` chunks run through reticulate. `_environment` points reticulate at `.venv`.

```bash
# Python
uv venv .venv --python 3.12
uv pip install -r requirements.txt

# R
Rscript -e 'install.packages(c("orbital", "tidymodels", "tailor", "modeldata", "DBI", "duckdb", "RSQLite", "dbplyr", "arrow", "data.table", "xgboost", "lobstr", "kknn", "rpart", "reticulate"))'

quarto render
```

`execute: freeze: auto` is set, so a page is only re-executed when its source changes, and `_freeze/` is committed. A CI deploy that only touches prose does not need R, Python, or a database.

`project: execute-dir: project` is also set, so paths inside chunks are relative to the project root rather than to the page.

## Shared setup

- `_common.R` and `_common.py` hold the setup each page sources from an invisible chunk: library loads, options, the shared dataset, and a couple of helpers.
- `data/mtcars.csv` is read by both languages, so R and Python results on a page are directly comparable.
- `cars_con()` (R) returns a fresh in-memory DuckDB per page rather than sharing one connection.
- `orbital_query()` (R) renders a complete `SELECT` statement. Note that `orbital_sql()` returns one SQL *fragment* per equation, not a runnable statement, which is a common source of confusion.

## A note on the Python package name

Install `orbital`. Do **not** install `orbitalml`, which is a transitional proxy package that pins orbital 0.2.2, several releases behind, and fails against current sqlglot, protobuf, and scikit-learn.
