# Shared R setup for every page on this site. Sourced from an invisible setup
# chunk so each page can be rendered on its own. Paths are project-relative
# because `execute-dir: project` is set in _quarto.yml.

set.seed(1234)

options(
  width = 76,
  pillar.min_title_chars = Inf,
  digits = 4
)

suppressPackageStartupMessages({
  library(orbital)
  library(recipes)
  library(parsnip)
  library(workflows)
  library(dplyr)
  library(dbplyr)
  library(DBI)
  library(duckdb)
})

# The same data on both sides of the site, so R and Python predictions are
# directly comparable.
cars <- read.csv("data/mtcars.csv")

# A fresh in-memory DuckDB, with `cars` already loaded. Every page that needs a
# database calls this rather than sharing one connection across pages.
cars_con <- function() {
  con <- dbConnect(duckdb(dbdir = ":memory:", shared_home = FALSE))
  dbWriteTable(con, "cars", cars)
  con
}

# `predict()` on a lazy table builds a query; this renders it as a complete,
# runnable SELECT statement, which `orbital_sql()` does not do (it returns one
# SQL fragment per equation).
orbital_query <- function(x, tbl) {
  as.character(dbplyr::sql_render(predict(x, tbl)))
}
