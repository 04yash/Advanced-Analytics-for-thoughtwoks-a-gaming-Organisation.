# 1. Import the necessary package
# Import the tidyverse package.
library('tidyverse')

# Import the data set.
# You can choose how to import the CSV file.
turtle_sales <- read.csv(file.choose(), header=T)

# View the data frame.
head(turtle_sales)

# Print the data frame.
turtle_sales 

# Remove the 'Ranking' and 'region' columns.
turtle_sales <- select(turtle_sales, -Ranking, -Year, -Genre, -Publisher)



# Use the summary() function.
summary(turtle_sales)

turtle_sales[is.na(turtle_sales)]

# Sense-check the new data set.
# The top six rows of the data frame.
head(turtle_sales)

sapply(turtle_sales, mode)



###############################################################################

# 3. Total the sales for each product.

# Product is an ID number, not a measurement, so it is used for grouping and never as a
# variable in a model.
product_sales <- aggregate(cbind(NA_Sales, EU_Sales, Global_Sales)~Product,
                           data=turtle_sales, FUN=sum)
head(product_sales)
dim(product_sales)


###############################################################################

# 4. Simple linear regression: one region at a time.

model1 <- lm(Global_Sales~NA_Sales, data=product_sales)
summary(model1)

model2 <- lm(Global_Sales~EU_Sales, data=product_sales)
summary(model2)

# Plot the first relationship with its line of best fit.
plot(product_sales$NA_Sales, product_sales$Global_Sales,
     xlab='North American sales', ylab='Global sales')
abline(coefficients(model1))

# Check the residuals.
plot(model1$residuals)


###############################################################################

# 5. Multiple linear regression: both regions together.

# Correlation between the sales columns.
cor(product_sales[, c('NA_Sales', 'EU_Sales', 'Global_Sales')])

model3 <- lm(Global_Sales~NA_Sales+EU_Sales, data=product_sales)
summary(model3)


###############################################################################

# 6. Predict global sales for five given pairs of regional sales.

new_sales <- data.frame(NA_Sales=c(34.02, 3.93, 2.73, 2.26, 22.08),
                        EU_Sales=c(23.80, 1.56, 0.65, 0.97, 0.52))
predict(model3, newdata=new_sales, interval='prediction')


###############################################################################

# 7. Observations and insights


# North American sales alone explain about 84% of the variation in global sales (R-squared 0.840).
# European sales alone explain about 72% (R-squared 0.720).
# Together they explain about 97% (R-squared 0.967), and both are statistically significant.
# This strong fit is partly built in, because global sales include both regions. The model is
# useful for estimating global sales from regional sales, but it does not explain why games sell.
# For North American sales of 34.02 and European sales of 23.80, the model predicts 68.06.
# The actual global figure for that title is 67.85.
