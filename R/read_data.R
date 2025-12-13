#'
#' Read 2016 data from zip file
#' 

read_data_2016 <- function(zip_path,
                           file = c("datasets", "entries", "places", "questions")) {
  ## Set file to read ----
  file <- match.arg(file)
  
  ## Create staging directory ----
  exdir <- tempdir()

  ## Expected file path for selected file ----
  file_path <- file.path(exdir, paste0(file, ".csv"))

  ## Extract file from zipfile ----
  unzip(
    zipfile = zip_path, files = paste0(file, ".csv"),
    overwrite = FALSE, exdir = exdir
  )

  read.csv(file.path)
}


#'
#' Read 2015 data
#' 