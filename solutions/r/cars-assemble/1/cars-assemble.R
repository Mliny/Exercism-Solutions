success_rate <- function(speed) {
  if (speed == 0) {
    return(0)
  } else if (1 <= speed && speed <= 4) {
    return(1)
  } else if (5 <= speed && speed <= 8) {
    return(0.90)
  } else if (speed == 9) {
    return(0.80)
  } else if (speed == 10) {
    return(0.77)
  }
}

production_rate_per_hour <- function(speed) {
  return((speed * 221) * success_rate(speed))
}

working_items_per_minute <- function(speed) {
  return(production_rate_per_hour(speed) %/% 60)
}
