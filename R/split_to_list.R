#'
#' Split data.frame into a list per row
#' 

split_to_list <- function(df) {
  df$id <- seq_len(nrow(df))

  split(x = df, f = ~ id)
}