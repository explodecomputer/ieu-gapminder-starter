workbooks <- data.frame(
  indicator = c("life_exp", "gdp_pc", "population"),
  file = c("_GM-Life Expectancy- Dataset - v14.xlsx",
           "GM-GDP per capita - Dataset - v30.xlsx",
           "GM-Population - Dataset - v7.xlsx"),
  column = c("Life expectancy", "Income per person", "Population"),
  units = c("years", "constant 2017 international dollars (PPP)", "people")
)
country_sheet <- "data-for-countries-etc-by-year"

check_keys <- function(x) {
  if (anyNA(x[c("geo", "year")]) || any(!nzchar(x$geo)))
    stop("Missing geography or year")
  if (anyDuplicated(x[c("geo", "year")])) stop("Duplicate geography-year key")
  invisible(x)
}

read_sources <- function(directory = "data") {
  tables <- lapply(seq_len(nrow(workbooks)), function(i) {
    w <- workbooks[i, ]
    raw <- readxl::read_excel(file.path(directory, w$file), sheet = country_sheet)
    names(raw) <- trimws(names(raw))
    x <- as.data.frame(raw[c("geo", "name", "time", w$column)])
    names(x) <- c("geo", "name", "year", w$indicator)
    if (!is.numeric(x$year) || any(x$year != floor(x$year), na.rm = TRUE) ||
        !is.numeric(x[[w$indicator]])) stop("Unexpected workbook schema in ", w$file)
    check_keys(x)
    x
  })
  setNames(tables, workbooks$indicator)
}

join_sources <- function(tables) {
  lapply(tables, check_keys)
  # Display labels can differ across releases. Only codes and years identify a row.
  panel <- tables$life_exp
  for (key in c("gdp_pc", "population")) {
    panel <- merge(panel, tables[[key]][c("geo", "year", key)],
                   by = c("geo", "year"), all = TRUE)
  }
  panel
}

source_inventory <- function(tables) {
  do.call(rbind, lapply(names(tables), function(k) {
    x <- tables[[k]]
    data.frame(indicator = k, geographies = length(unique(x$geo)),
               rows = nrow(x), first_year = min(x$year), last_year = max(x$year),
               missing_values = sum(is.na(x[[k]])))
  }))
}
