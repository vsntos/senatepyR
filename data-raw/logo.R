library(ggplot2)
library(hexSticker)

# Colors
red <- "#D52B1E"
white <- "#FFFFFF"
blue <- "#0038A8"
border <- "#000000"

# Data with equal bars
stripe_data <- data.frame(
  category = factor(c("Red Stripe", "White Stripe", "Blue Stripe"),
                     levels = c("Blue Stripe", "White Stripe", "Red Stripe")),
  value = c(1, 1, 1),
  color = c(blue, white, red)
)

# Plot
p <- ggplot(stripe_data, aes(x = value, y = category, fill = color)) +
  geom_col(color = border, width = 0.9) +
  scale_fill_identity() +
  theme_void() +
  coord_fixed(ratio = 0.2)

# Final sticker
sticker(
  subplot = p,
  package = "senatepyR",
  p_size = 20,
  p_color = "black",
  s_x = 1,
  s_y = 0.86,       # lower to move the chart below the text
  s_width = 1.6,
  s_height = 0.8,
  h_fill = "white",
  h_color = "#003366",
  url = "https://github.com/vsntos/senatepyR",
  u_color = "black",
  u_size = 3.5,
  u_x = 1,
  u_y = 0.08,
  filename = "man/figures/senatepyR_hex_final.png"
)
