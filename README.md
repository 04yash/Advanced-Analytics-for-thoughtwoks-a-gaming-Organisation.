# Turtle Games: customer and sales analysis

An analysis of customers, reviews and video game sales for Turtle Games, a fictional games retailer. I completed it in January 2023 for the London School of Economics Data Analytics Career Accelerator, using Python and R.

## Questions and findings

| Question | Method | Finding |
|---|---|---|
| What drives loyalty points? | Linear regression | Spending score alone explains 45% of the variation and income 38%. Together they explain 83%. Age explains almost none. |
| Which customer groups exist? | K-means clustering | Five groups by income and spending. The largest has 774 of the 2,000 customers. High income, high spending customers hold the most loyalty points. |
| How do customers feel about products? | Sentiment analysis with TextBlob | Reviews lean positive: about 73% positive, 15% neutral and 12% negative. |
| Which platforms sell best? | Exploratory analysis in R | Wii has the highest global sales, although Xbox 360 has the most titles. North America outsells Europe overall. |
| Can regional sales predict global sales? | Multiple regression in R | North American and European sales together explain 97% of the variation. Part of this is built in, because global sales include both regions. |

## Files

| File | Contents |
|---|---|
| `assigmnet_week1.ipynb` | Data cleaning and regression on loyalty points |
| `assigment_week_2.ipynb` | Customer segmentation |
| `assignment_week_3.ipynb` | Review text and sentiment analysis |
| `assignment_week_4.R` | First look at the sales data |
| `assignment_week_5.R` | Sales by platform and region, and checks on the distribution |
| `assignment_week_6.R` | Sales regression and predictions |

## Running it

The data files, `turtle_reviews.csv` and `turtle_sales.csv`, were provided by the course and are not included here. Put them in the same folder as the notebooks. The R scripts ask you to choose the file.

- **Python:** pandas, statsmodels, scikit-learn, seaborn, nltk, textblob, wordcloud
- **R:** tidyverse, moments

## Update, January 2027

I corrected several interpretations, the age regression line and the week 6 sales model, which had treated the product ID as a measurement. I also added the combined loyalty model.
