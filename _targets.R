# Global Open Data Index workflow ----------------------------------------------


## Load libraries and custom functions ----
suppressPackageStartupMessages(source("packages.R"))
for (f in list.files(here::here("R"), full.names = TRUE)) source (f)


## Build options ----

### Google authorisation ----
googledrive::drive_deauth()
googlesheets4::gs4_deauth()


## Create targets and list targets objects ----

### Data targets
data_targets <- tar_plan(
  odi_datasets_steering_file_gdrive_id = "1FslThR185r4fy_6zAQy6wQwuEqLeqmpgdW2tR_HM3QM",
  tar_target(
    name = odi_datasets_steering_file,
    command = googlesheets4::read_sheet(
      ss = odi_datasets_steering_file_gdrive_id, sheet = 1
    ),
    cue = tar_cue("always")
  ),
  odi_datasets_steering_file_list = split_to_list(odi_datasets_steering_file),
  odi_datasets_year = odi_datasets_steering_file$year,
  odi_datasets_type = odi_datasets_steering_file$type,
  odi_datasets_url = odi_datasets_steering_file$download_url,
  tar_target(
    name = odi_datasets_download,
    command = download_odi(
      .url = odi_datasets_url,
      year = odi_datasets_year,
      file = odi_datasets_type,
      directory = "data-raw"
    ),
    format = "file",
    pattern = map(odi_datasets_url, odi_datasets_year, odi_datasets_type)
  )
)


### Processing targets
processing_targets <- tar_plan(
  
)


### Analysis targets
analysis_targets <- tar_plan(
  
)


### Output targets
output_targets <- tar_plan(
  
)


### Reporting targets
report_targets <- tar_plan(
  
)


### Deploy targets
deploy_targets <- tar_plan(
  
)


## List targets
all_targets()
