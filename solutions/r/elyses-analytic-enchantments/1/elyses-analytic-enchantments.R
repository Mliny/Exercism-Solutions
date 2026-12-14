does_stack_include_card <- function(stack, card) {
  return(card %in% stack)
}

get_card_position <- function(stack, card) {
  if (does_stack_include_card(stack, card)) {
    return(stack[card])
  } else {
    return(-1)
  }
}

is_each_card_even <- function(stack) {
  all(stack %% 2 == 0)
}

does_stack_include_odd_card <- function(stack) {
  any(stack %% 2 != 0)
}

get_first_odd_card <- function(stack) {
  odds <- stack[stack %% 2 != 0]
  if (!any(stack %% 2 != 0)) {
    return(-1)
  }
  return(odds[1])
}

get_first_even_card_position <- function(stack) {
  evenspo <- which(stack %% 2 == 0)
  if (all(stack %% 2 != 0)) {
    return(-1)
  } else {
    return(evenspo[1])
  }
}
