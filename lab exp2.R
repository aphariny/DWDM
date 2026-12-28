# Values in $ millions
p_good <- 0.45
p_bad  <- 0.55
ev_expand <- p_good * 7 + p_bad * 3 - 2
ev_no     <- p_good * 4 + p_bad * 1.5
best <- if (ev_expand > ev_no) "EXPAND" else "DO NOT EXPAND"

par(mar = c(0, 0, 0, 0))
plot.new()
plot.window(xlim = c(0, 100), ylim = c(0, 100))

# Draws a box with text inside
box_text <- function(x, y, label, fill, w = 26, h = 13) {
  rect(x - w/2, y - h/2, x + w/2, y + h/2, col = fill, border = "black", lwd = 2)
  text(x, y, label, cex = 0.9, font = 2, col = "black")
}

# Connectors
segments(50, 87, c(25, 75), 72, lwd = 2)
segments(25, 59, c(13, 37), 41, lwd = 2)
segments(75, 59, c(63, 87), 41, lwd = 2)

# Level 1: decision
box_text(50, 92, "DECISION\nExpand the factory?", "khaki", w = 30, h = 11)

# Level 2: the two choices
box_text(25, 65.5, paste0("EXPAND\nCost = $2M\nExpected value = $", ev_expand, "M"),
         "lightgreen", w = 32)
box_text(75, 65.5, paste0("DO NOT EXPAND\nCost = $0\nExpected value = $", ev_no, "M"),
         "lightpink", w = 32)

# Level 3: outcomes
box_text(13, 33, "Good economy\nProbability 0.45\nRevenue $7M\nNet $5M", "honeydew", w = 22, h = 16)
box_text(37, 33, "Bad economy\nProbability 0.55\nRevenue $3M\nNet $1M", "honeydew", w = 22, h = 16)
box_text(63, 33, "Good economy\nProbability 0.45\nRevenue $4M\nNet $4M", "mistyrose", w = 22, h = 16)
box_text(87, 33, "Bad economy\nProbability 0.55\nRevenue $1.5M\nNet $1.5M", "mistyrose", w = 22, h = 16)

# Final result
box_text(50, 10, paste0("BEST DECISION: ", best, "\n$", ev_expand, "M is greater than $", ev_no, "M"),
         "lightblue", w = 50, h = 11)