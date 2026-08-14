# run analysis

# optional reset
if (0) {
  source(here::here("code", "clean-all.R"))
  if (length(names(sessionInfo()$otherPkgs)) > 0) {
    invisible(x = lapply(
      X = paste0("package:", names(sessionInfo()$otherPkgs)),
      FUN = \(x) detach(x, character.only = TRUE, unload = TRUE)
    ))
  }
}

# start clean
rm(list = ls())

# load config
cnfg <- yaml::yaml.load_file(here::here("configs", "config.yml"))

# project name
if (all(c("here", "stringr") %in% rownames(installed.packages()))) {
  prj_nm <- here::here() |> stringr::str_extract("[^/]*$")
} else {
  prj_nm <- readline("Please enter a project name: ")
}

# load (install if required) libraries
require("here")
source(here::here("code", "libraries.R"))

# get functions
source(here::here("code", "functions.R"))

# get global variables
source(here::here("code", "global-variables.R"))

# get scripts
run_lst <- list.files(
  path = here::here("code"),
  pattern = "^[0-9]+-",
  full.names = TRUE
)

# timer
timer <- Sys.time()

# run scripts
invisible(x = lapply(X = run_lst, FUN = source))

# close
source(here("code", "close.R"))
