# Shared Python setup for every page on this site. Executed from an invisible
# setup chunk so each page can be rendered on its own. Paths are
# project-relative because `execute-dir: project` is set in _quarto.yml.

import numpy as np
import pandas as pd

pd.set_option("display.width", 76)
pd.set_option("display.max_columns", 12)
np.random.seed(1234)

# The same data as the R side, so predictions are directly comparable.
cars = pd.read_csv("data/mtcars.csv")


def show_sql(sql, width=76):
    """Print generated SQL, truncating the very long tree-ensemble queries."""
    if len(sql) > 1500:
        print(sql[:1500] + f"\n... [{len(sql) - 1500} more characters]")
    else:
        print(sql)
