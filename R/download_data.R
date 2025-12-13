#'
#' Download Global ODI dataset
#' 

download_odi <- function(.url,
                         year = NULL, 
                         file = c("datasets", "entries", "places", "questions"),
                         directory = "data-raw", 
                         overwrite = FALSE) {
  ## Get year ----
  if (year < 2013 | year > 2016)
    stop(
      "Data available only from 2013 to 2016.",
      " Please specify an appropriate year."
    )

  ## Get file ----
  file <- match.arg(file)
  
  ## Create file path ----
  if (year == 2016) {
    file_path <- file.path(
      directory, paste0("opendataindex_data_", year, ".zip")
    )
  } else {
    file_path <- file.path(directory, paste0(file, "_", year, ".csv"))
  }
  
  if (!file.exists(file_path) | overwrite) {
    download.file(url = .url, destfile = file_path, mode = "wb")
  } else {
    file_path
  }

  if (year == 2016) {
    unzip(
      zipfile = file_path,
      files = paste0(file, ".csv"),
      exdir = directory
    )

    file_from <- file.path(directory, paste0(file, ".csv"))
    file_path <- file.path(directory, paste0(file, "_", year, ".csv"))

    file.rename(from = file_from, to = file_path)    
  }
  
  file_path
}
