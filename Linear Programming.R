college <- read.csv("regression-example.csv", header = TRUE)
college
describe(college)

# creating a function where gpa is a function of SAT

linmod <- lm(GPA ~ SAT, data = college)

ggplot(college, aes(SAT, GPA)) +
  geom_point() +
  theme_light() +
  labs(x = "SAT Scores",
       y = "GPA upon graduation",
       title = "SAT and GPA") + 
  stat_smooth(method = "lm", se = FALSE)

summary(linmod)
# ŷ = β₀ + β₁x
# GPA = 0.275 + 0.0017 * SAT 
