# Healthcare Data Pipeline & Cost Prediction

An end-to-end data analysis project exploring the factors associated with medical insurance charges using Python, SQL and Machine Learning.

The project investigates how feature engineering affects the predictive performance of Linear Regression and Random Forest models.

[View Jupyter Notebook](notebooks/portfolio.ipynb) · [SQL Query](sql/charge_segments.sql) · [Detailed Results](PORTFOLIO_RESULTS.md)

## Technologies

- **Programming:** Python, SQL
- **Data Analysis:** Pandas, NumPy
- **Data Visualization:** Matplotlib, Seaborn
- **Machine Learning:** Scikit-learn
- **Database:** SQLite
- **Development Environment:** Jupyter Notebook, VS Code
- **Version Control:** Git, GitHub

## Project Objectives

- Validate and preprocess healthcare insurance data.
- Perform exploratory data analysis (EDA).
- Implement a data pipeline using Python and SQLite.
- Investigate relationships between demographic characteristics, lifestyle factors and medical charges.
- Evaluate the impact of feature engineering on regression models.

## Dataset

The dataset contains 1,338 observations and 7 variables.

| Variable | Description |
|---|---|
| age | Age of the insured individual |
| sex | Sex of the insured individual |
| bmi | Body Mass Index |
| children | Number of dependents |
| smoker | Smoking status |
| region | Residential region |
| charges | Medical insurance charges (target variable) |

Data validation identified no missing values and one duplicate record.

All observations were retained for descriptive analysis. The duplicate record was removed before model training.

## Exploratory Data Analysis

![Distribution of Medical Charges and BMI](figures/distribution.png)

### Key Findings

- Medical charges exhibit a right-skewed distribution.
- Smokers have substantially higher average medical charges.
- The relationship between BMI and medical charges differs according to smoking status.
- A distinct increase in charges is observed among smokers with a BMI of 30 or higher.

| Smoking Status | Average Medical Charges (USD) |
|---|---:|
| Non-smokers | 8,434.27 |
| Smokers | 32,050.23 |
| Difference | 23,615.96 |

## SQL Data Analysis

The dataset is loaded into an in-memory SQLite database using Python.

The SQL analysis includes:

- Data aggregation using GROUP BY.
- Common Table Expressions (CTEs).
- Window functions using RANK() and PARTITION BY.
- Regional comparisons of average medical charges by smoking status.
- Validation of aggregated record counts against the original dataset.

[Explore the SQL query](sql/charge_segments.sql)

## Feature Engineering

The preprocessing pipeline includes binary encoding, one-hot encoding and the creation of additional predictive features.

### Obese Smoker Indicator

A binary feature named `obese_smoker` captures the combined effect of smoking and a BMI of 30 or higher.

| Condition | Value |
|---|---:|
| Smoker and BMI ≥ 30 | 1 |
| Otherwise | 0 |

An additional experiment introduces `age_squared` to investigate potential nonlinear relationships between age and medical charges.

## Machine Learning

Two regression algorithms were evaluated across five model configurations.

- Linear Regression
- Random Forest Regressor (100 estimators)

### Experimental Setup

- Training set — 80% (1,069 records)
- Test set — 20% (268 records)
- Random state — 42
- Evaluation metrics — R² and RMSE

### Model Performance

| Model | R² | RMSE (USD) |
|---|---:|---:|
| Linear Regression | 0.8069 | 5,956.34 |
| Random Forest | 0.8799 | 4,697.78 |
| **Linear Regression + obese_smoker** | **0.9057** | **4,163.41** |
| Random Forest + obese_smoker | 0.8807 | 4,682.18 |
| Linear Regression + obese_smoker + age² | 0.9047 | 4,185.52 |

![Actual vs Predicted Medical Charges](figures/predictions.png)

### Performance Insights

Adding the `obese_smoker` feature reduced the Linear Regression RMSE by **30.1%** and the Random Forest RMSE by approximately **0.3%**.

Decision trees can capture interactions through successive splits, while a standard linear regression model benefits from explicitly engineered interaction features.

Adding squared age increased RMSE by $22.11 on this test split.

## Feature Importance

![Feature Importance](figures/importance.png)

Permutation importance identified smoking status, BMI and age as the most influential predictors in the baseline Random Forest model.

## Residual Analysis

![Residual Analysis](figures/residuals.png)

Residual analysis highlights prediction errors across different levels of medical expenditure and reveals cases where both models underestimate substantially higher charges.

## Conclusions

- Feature engineering substantially improved Linear Regression performance.
- Linear Regression with the engineered smoking and BMI indicator achieved the lowest test RMSE.
- Random Forest demonstrated an ability to capture nonlinear relationships with the original features.
- Increasing model complexity did not necessarily improve predictive performance.

## Limitations

The evaluation is based on a single train-test split. Further validation would be required to assess the stability and generalizability of the results.

The observed relationships are statistical associations and do not establish causality.

## How to Run

1. Clone the repository.

```bash
git clone https://github.com/gzournatzidis/healthcare-data-pipeline-and-ml.git
```

2. Navigate to the project directory.

```bash
cd healthcare-data-pipeline-and-ml
```

3. Create and activate a virtual environment using Windows PowerShell.

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

4. Install the required dependencies.

```bash
python -m pip install -r requirements.txt
```

5. Download the dataset from Kaggle, create a `data` directory and place the CSV file at `data/insurance.csv`.

6. Open `notebooks/portfolio.ipynb`, select the virtual environment as the kernel and run all cells.

## Data Source

[Medical Cost Personal Datasets — Miri Choi, Kaggle](https://www.kaggle.com/datasets/mirichoi0218/insurance)

The source dataset is available under the [Open Database License](https://opendatacommons.org/licenses/odbl/1-0/) and [Database Contents License](https://opendatacommons.org/licenses/dbcl/1-0/).

The original dataset is not redistributed in this repository.

## Development Note

This portfolio implementation was developed with generative AI assistance.

## Author

**Georgios Zournatzidis**

MSc Data Science Student | BSc Mathematics

[GitHub Profile](https://github.com/gzournatzidis)
