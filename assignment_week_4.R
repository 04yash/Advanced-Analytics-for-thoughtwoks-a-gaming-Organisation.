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

# creating a new data frame from the subset of sales data frame.

# Remove the 'Ranking' and 'region' columns.
turtle_sales <- select(turtle_sales, -Ranking, -Year, -Genre, -Publisher)

# Check the new data frame.
head(turtle_sales)

# Use the summary() function.
summary(turtle_sales)


# Create a scatterplot
# Specify X as EU_Sales, y as Global_Sales , and turtle_sales as the data source 
# (the x-axis variable is passed first, followed by the y-axis,
#  and then the source of the data is specified).
qplot(Global_Sales, Product, data=turtle_sales)
qplot(NA_Sales, Product, data=turtle_sales)
qplot(EU_Sales, Product, data=turtle_sales)

qplot(Product, Platform, data=turtle_sales)

# Create a scatterplot with a -variable.
# Assign wage to the y variable, followed by the data source.
qplot(y=EU_Sales, data=turtle_sales)
qplot(y=Global_Sales, data=turtle_sales)
qplot(y=Platform, data=turtle_sales)
qplot(y=Product, data=turtle_sales)
qplot(y=NA_Sales, data=turtle_sales)
# Create a histogram
# First pass the x-variable, then specify the data source. 
qplot(Platform, data=turtle_sales)
qplot(Platform, bins=5, data=turtle_sales)

# Create a histogram
# First pass the x-variable, then specify the data source. 
qplot(Global_Sales, data=turtle_sales)
qplot(Global_Sales, bins=5, data=turtle_sales)

# Boxplot
qplot(NA_Sales, EU_Sales, data=turtle_sales, geom='boxplot')




# Observations and Insights from initial data.
# The platform histogram counts titles in the data set, not sales.
# Xbox 360 (47), PS3 (41) and PC (40) have the most titles, followed by Wii (30) and DS (26).
# Most titles sell modestly and a few sell very well, so sales are strongly right-skewed.
# Sales by platform are compared in week 5.
