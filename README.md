# IEU Gapminder practical

This starter project explores Gapminder life expectancy, GDP per capita, and population data in R. It contains two R Markdown reports:

- **`01-data.Rmd`** inventories the source workbooks and explains how the data are joined.
- **`02-chart.Rmd`** creates an animated Gapminder-style chart by country and region.

The repository also includes pre-rendered `01-data.html` and `02-chart.html` reports. Re-render the R Markdown files after changing the R code or source data.

## Prepare the project

1. Open this repository folder in RStudio or another R-aware editor.
2. Put the three Gapminder Excel workbooks in a `data/` folder at the repository root.
3. In an R console, install the required packages:

   ```r
   install.packages(c("readxl", "rmarkdown", "knitr", "plotly"))
   ```

4. Confirm that Pandoc is available:

   ```r
   rmarkdown::pandoc_available()
   ```

   If this returns `FALSE`, install Pandoc and restart R before continuing.

## Render the reports

Run the following commands from the repository root in a terminal:

```bash
Rscript -e "rmarkdown::render('01-data.Rmd')"
Rscript -e "rmarkdown::render('02-chart.Rmd')"
```

You can also render each report from an R console:

```r
rmarkdown::render("01-data.Rmd")
rmarkdown::render("02-chart.Rmd")
```

Open the resulting `01-data.html` or `02-chart.html` files in a web browser. The report HTML is generated from the R Markdown source and should be refreshed whenever the source or data changes.

## Workshop workflow

Start with `01-data.Rmd`. Use `R/data.R` to inspect the workbook-reading and joining code. The reports rely on the geography code and year as the key for matching rows across the three releases.

The source tables use the `data-for-countries-etc-by-year` sheet in each workbook. Use the supplied workbooks consistently when checking values: the life-expectancy, GDP, and population releases may use different release numbers and columns.

## Source workbooks

The `R/data.R` configuration identifies these Gapminder releases:

| Indicator | Local workbook | Version |
|---|---|---|
| Life expectancy | `_GM-Life Expectancy- Dataset - v14.xlsx` | v14 |
| GDP per capita | `GM-GDP per capita - Dataset - v30.xlsx` | v30 |
| Population | `GM-Population - Dataset - v7.xlsx` | v7 |

GDP values use constant 2017 international dollars on a purchasing-power-parity basis. Population values are people, and life expectancy values are years.

Each workbook contains release notes, source details, and attribution in its `ABOUT` sheet:

- [Life expectancy documentation](https://www.gapminder.org/data/documentation/gd004/)
- [GDP per capita documentation](https://www.gapminder.org/data/documentation/gd001/)
- [Population documentation](https://www.gapminder.org/data/documentation/gd003/)
