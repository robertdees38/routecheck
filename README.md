# routecheck

I work in pest control, and some stops take way longer than others. I made
routecheck to see how much time I spent on services and which stops took
the longest. Each row is one stop, and the table needs a `minutes` column.

## Install

```r
devtools::install_github("robertdees38/routecheck")
library(routecheck)
```

## Example

These are made-up stops based on cities I work in.

```r
stops <- data.frame(
  city = c("Galt", "Lodi", "Elk Grove", "Galt", "Lodi"),
  service = c("Regular", "Regular", "Initial", "Regular", "Follow-up"),
  minutes = c(18, 25, 42, 20, 35)
)

route_summary(stops)
long_stops(stops, cutoff = 30)
```

`route_summary()` shows 5 stops, 140 total service minutes, and an
average of 28 minutes per stop. It uses an S3 print method to display
those three numbers.

`long_stops()` keeps the stops that took more than 30 minutes. In this
example, that's the initial service in Elk Grove and the follow-up in Lodi.

## AI use
I used ChatGPT to help simplify the R code and troubleshoot an Rtools issue. RStudio kept downloading Rtools44 even though I was using R 4.5.0. ChatGPT helped me spot the version mismatch and showed me how to run R CMD check directly. I ran it on my computer, and it finished with Status: OK.
