# clean all

# warning and last chance
ans <- readline("Type `OK` to reset the project (delete rasters [.tif], saves [.RData], plots [.jpg|.pdf] & tables [.RData])... ")
if (ans == "OK") {
  # remove plots
  unlink(x = list.files(
    path = here::here("outputs"), pattern = ".jpg|.pdf",
    recursive = TRUE, full.names = TRUE
  ))

  # remove data saves; includes tables
  unlink(x = list.files(
    path = here::here("outputs"), pattern = ".RData",
    recursive = TRUE, full.names = TRUE
  ))
  unlink(x = list.files(
    path = here::here("data"), pattern = ".RData",
    recursive = TRUE, full.names = TRUE
  ))

  # removes data from ./data directory
  unlink(x = list.files(
    path = here::here("data"), pattern = ".tif",
    recursive = TRUE, full.names = TRUE
  ))
}
