a_1 = c(130, 90, 80, 80, 50, 40, 50 ,70)
a_2 = c(50, 30 , 50, 40, 20, 40, 40, 10)

sd(a_1)
sd(a_2)

t.test(a_1,a_2)

t_value <- 3.4204

## plot citical region
library(ggplot2)

# --- Define Parameters ---
df <- 7 
alpha <- 0.05 
t_value <- 3.4204 #

# --- Calculate Critical Values for a Two-Tailed Test ---
# For a two-tailed test, we use alpha/2 in each tail.
alpha_tail <- alpha / 2

# Critical t-value (left tail)
critical_t_left <- qt(alpha_tail, df = df)
# Critical t-value (right tail)
critical_t_right <- qt(1 - alpha_tail, df = df)

# Determine if the t-value is in the critical region
is_in_critical_region <- (t_value <= critical_t_left) | (t_value >= critical_t_right)

if (is_in_critical_region) {
  cat("Conclusion: The t-value (3.4204) IS in the critical region. Reject H0.\n")
} else {
  cat("Conclusion: The t-value (3.4204) is NOT in the critical region. Fail to Reject H0.\n")
}


x_range <- seq(-4, 4, length.out = 500)
density_data <- data.frame(
  x = x_range,
  y = dt(x_range, df = df)
)


p <- ggplot(density_data, aes(x = x, y = y)) +
  # 1. Draw the t-distribution curve
  geom_line(color = "darkblue", linewidth = 1) +
  
  # 2. Shade the left critical region (Rejection Region)
  geom_area(data = subset(density_data, x <= critical_t_left), 
            fill = "red", alpha = 0.6) +
  
  # 3. Shade the right critical region (Rejection Region)
  geom_area(data = subset(density_data, x >= critical_t_right), 
            fill = "red", alpha = 0.6) +
  
  # 4. Add vertical lines for the Critical t-values (Boundaries)
  geom_vline(xintercept = c(critical_t_left, critical_t_right), 
             linetype = "dashed", color = "red") +
  
  # 5. Add a vertical line for your calculated t-value
  geom_vline(xintercept = t_value, 
             linetype = "solid", color = "black", linewidth = 1.2) +
  
  # 6. Add a label for the calculated t-value
  annotate("text", 
           x = t_value, 
           y = dt(t_value, df=df) + 0.02, # Position slightly above the line
           label = paste("t =", round(t_value, 4)), 
           color = "black", 
           size = 4, 
           vjust = 0) +
  
  # 7. Labels and Title
  labs(title = paste("t-Distribution Critical Region (df =", df, ", α =", alpha, ")"),
       x = "t-Score",
       y = "Density") +
  
  theme_minimal()

# Display the plot
print(p)





