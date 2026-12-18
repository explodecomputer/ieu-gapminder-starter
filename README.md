# IEU Gapminder practical

Open this folder in your editor. Start with 01-data.Rmd and the participant worksheet. The starter report runs, but its numerical summary needs checking.

Note it has a couple of bugs that need fixing...!

In an R console, install the workshop packages once:

    install.packages(c("readxl", "rmarkdown", "knitr", "plotly", "testthat"))

Install Pandoc if rmarkdown::pandoc_available() returns FALSE. From the project terminal, render the report and run the starter checks:

    Rscript -e "rmarkdown::render('01-data.Rmd')"
    Rscript check_data.R

Open 01-data.html in a browser. In an R console the equivalent commands are rmarkdown::render("01-data.Rmd") and source("check_data.R"). Rerun the checks after fixing each failure. Use the same workbooks and expected values throughout the exercise.

## Public inputs

Life expectancy v14, GDP per capita v30 (constant 2017 PPP dollars) and population v7 are supplied by Gapminder. Each workbook contains release notes, source details and attribution in its ABOUT sheet. [Life expectancy](https://www.gapminder.org/data/documentation/gd004/) · [GDP per capita](https://www.gapminder.org/data/documentation/gd001/) · [Population](https://www.gapminder.org/data/documentation/gd003/).
