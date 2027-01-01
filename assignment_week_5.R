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

# Remove the '' and 'region' columns.
turtle_sales <- select(turtle_sales, -Ranking, -Year, -Genre, -Publisher)


# Check the new data frame.
head(turtle_sales)

# Use the summary() function.
summary(turtle_sales)

turtle_sales[is.na(turtle_sales)]

# Use the group_by and aggregate functions.
# Group data based on Product and determine the sum per Product.

# Product is an ID number, so sales are totalled for each product.
product_sales <- aggregate(cbind(NA_Sales, EU_Sales, Global_Sales)~Product, turtle_sales, sum)
head(product_sales)

# Total the sales for each platform, highest global sales first.
platform_sales <- aggregate(cbind(NA_Sales, EU_Sales, Global_Sales)~Platform, turtle_sales, sum)
platform_sales <- platform_sales[order(-platform_sales$Global_Sales), ]
platform_sales

# Determine the unique values in each column
unique(turtle_sales$Product)

unique(turtle_sales$Platform)

unique(turtle_sales$Global_Sales)

# Bar plots compare the number of titles and the sales for each platform.

# 4. Visualise data

# Create barplots.

barplot(table(turtle_sales$Platform),
        main='Number of titles by platform',
        xlab='Platform',
        ylab='Number of titles',
        col='blue')

barplot(platform_sales$Global_Sales,
        names.arg=platform_sales$Platform,
        main='Global sales by platform',
        xlab='Platform',
        ylab='Global sales (millions)',
        col='blue')

# Boxplot
qplot(Platform,Product, data=turtle_sales, colour=I('red'), geom='boxplot')

# View the histogram.
plot(hist(turtle_sales$Global_Sales))
plot(hist(turtle_sales$EU_Sales))
plot(hist(turtle_sales$NA_Sales))




# 3. Distribution of the data.

# Specify boxplot function.
boxplot(turtle_sales$Product)


# Specify histogram function.
hist(turtle_sales$Product)

# 4. Determine normality of data.

# Specify qqnorm function (draw a qqplot).
qqnorm(turtle_sales$Global_Sales)
qqnorm(turtle_sales$EU_Sales)
qqnorm(turtle_sales$NA_Sales)


# Specify qqline function.
qqline(turtle_sales$Global_Sales) 
qqline(turtle_sales$EU_Sales) 
qqline(turtle_sales$NA_Sales)




## Shapiro-Wilk test:
# Specify shapiro.test function (Shapiro-Wilk test).
shapiro.test(turtle_sales$Global_Sales)
shapiro.test(turtle_sales$EU_Sales)
shapiro.test(turtle_sales$NA_Sales)
## Skewness and Kurtosis
# Install the moments package and load the library.
install.packages('moments') 
library(moments)

# Specify the skewness and kurtosis functions.
skewness(turtle_sales$Global_Sales)
kurtosis(turtle_sales$Global_Sales)

# Determine the correlation

# Specify the cor function.
# Set the first and second variables

cor(turtle_sales$EU_Sales, turtle_sales$NA_Sales) 

# 2. Creating ggplot for better insight.

# Create a scatterplot to view result.
ggplot(turtle_sales, 
       mapping=aes(x= Global_Sales, y=Product, col=Platform)) +
  geom_point() + scale_x_continuous(breaks=seq(0, 70, 5), "Global Sales") +
  scale_y_continuous(breaks=seq(0, 55000, 5000), "Number of products")


# Create a scatterplot to view result.
ggplot(turtle_sales, 
       mapping=aes(x= EU_Sales, y=Product, col=Platform)) +
  geom_point() + scale_x_continuous(breaks=seq(0, 70, 5), "European Sales") +
  scale_y_continuous(breaks=seq(0, 55000, 5000), "Number of Product")

# Create a scatterplot to view result.
ggplot(turtle_sales, 
       mapping=aes(x= NA_Sales, y=Product, col=Platform)) +
  geom_point() + scale_x_continuous(breaks=seq(0, 70, 5), "North american Sales") +
  scale_y_continuous(breaks=seq(0, 55000, 5000), "Number of Product")



# We have chosen the Platform vs Product plot.
ggplot(turtle_sales, aes(x=Platform, y=Product,)) +
  geom_boxplot(fill='yellow',
               notch=TRUE,
               outlier.color='blue')


# 2c) Create three new scatterplots


# Change colours, adjust size and alpha of points.
ggplot(turtle_sales,
       mapping=aes(x=NA_Sales, y=EU_Sales,)) +
  geom_point(color='purple',
             alpha=0.75,
             size=2.5) +
  # Add labels and change axes marks.
  scale_x_continuous(breaks=seq(0, 70, 5), "North American Sales") +
  scale_y_continuous(breaks=seq(0, 55000, 5000), "European Sales") +
  # Add a title and subtitle.
  labs(title="Relationship between north american and european data on various platform",
       subtitle=" the sales number are not that different") +
  # Facet by product.
  facet_wrap(~Platform)


# Change colours, adjust size and alpha of points.
ggplot(turtle_sales,
       mapping=aes(x=NA_Sales, y=Product)) +
  geom_point(color='red',
             alpha=0.75,
             size=2.5) +
  # Add labels and change axes marks.
  scale_x_continuous(breaks=seq(0, 70, 5), "North American Sales") +
  scale_y_continuous(breaks=seq(0, 55000, 5000), "Product") +
  # Add a title and subtitle.
  labs(title="Relationship between north american sales and product purchase on various platform",
       subtitle=" the product purchase across north america ") +
  # Facet by product.
  facet_wrap(~Platform)

# Change colours, adjust size and alpha of points.
ggplot(turtle_sales,
       mapping=aes(x=Global_Sales, y=Product)) +
  geom_point(color='orange',
             alpha=0.75,
             size=2.5) +
  # Add labels and change axes marks.
  scale_x_continuous(breaks=seq(0, 70, 5), "Global  Sales") +
  scale_y_continuous(breaks=seq(0, 55000, 5000), "Product") +
  # Add a title and subtitle.
  labs(title="Relationship between Global sales and product purchase across the platform",
       subtitle=" the product purchase across  the globe ") +
  # Facet by product.
  facet_wrap(~Platform)

# Change colours, adjust size and alpha of points.
ggplot(turtle_sales,
       mapping=aes(x=EU_Sales, y=Product)) +
  geom_point(color='green',
             alpha=0.75,
             size=2.5) +
  # Add labels and change axes marks.
  scale_x_continuous(breaks=seq(0, 70, 5), "European Sales") +
  scale_y_continuous(breaks=seq(0, 55000, 5000), "Product") +
  # Add a title and subtitle.
  labs(title="Relationship between European sales and product purchase on various gaming platform",
       subtitle=" the product purchase across European Sales ") +
  # Facet by product.
  facet_wrap(~Platform)


# Any relationship between Platform, EU_Sales, and NA_Sales?
# View the third plot.
qplot(NA_Sales,
      EU_Sales,
      colour=Platform,
      data=turtle_sales,
      geom='boxplot') 
     
ggplot(data = turtle_sales, aes(x = Product , y =Platform , size = NA_Sales,colour=EU_Sales,)) +
  geom_line()


# Any relationship between Platform, Global_Sales, and NA_Sales?
# View the third plot.
qplot(NA_Sales,
      Global_Sales,
      colour=Platform,
      data=turtle_sales,
      geom='boxplot') 

ggplot(data = turtle_sales, aes(x = Product , y =Platform , size = Global_Sales,colour=NA_Sales,)) +
  geom_line()
ggplot(data = turtle_sales, aes(x = Product , y =Platform , size = NA_Sales,colour=Global_Sales)) +
  geom_line()


# Observations and Insights

# Wii has the highest global sales (312.6), ahead of Xbox 360 (253.8), PS3 (211.6) and DS (205.0).
# Xbox 360 has the most titles, so Wii earns more per title.
# Total sales are higher in North America (885.6) than in Europe (578.6).
# Wii sells more in North America (149.5) than in Europe (105.0).
# PS3, PS4 and PC are the main platforms that sell more in Europe than in North America.
# NES, SNES and GB sell far more in North America than in Europe.
# North American and European sales are positively correlated (about 0.71), so titles that do well
# in one market tend to do well in the other.
# The sales columns are not normally distributed: a few very large titles pull the average up.
