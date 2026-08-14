# closing commands --------------------------------------------------------

# stop the clock
time_taken <- difftime(time1 = Sys.time(),
                       time2 = timer,
                       units = "hours")

# email notification
if (cnfg$notify_me) {
  
  msg <- paste0("Model fitting finished in ", round(time_taken, 2), " hours.")
  # something to do with Microsoft365R
  
}
