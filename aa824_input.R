aa824_input <- function(filename) {
  aa824_data <- readxl::read_excel(filename) |>
    mutate(time_chr  = format(Time, "%H:%M:%S"),
           Time = hms::as_hms(time_chr),
           Delta_time = Time - lag(Time),
           Delta_feet = Feet - lag(Feet)
           ) |>
    select(-time_chr)
  }

aa824_data <- aa824_input("aa824.xlsx")
