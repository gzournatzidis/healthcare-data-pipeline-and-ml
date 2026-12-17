# Medical charges | When does a threshold help?

Does explicitly flagging smokers with BMI ≥ 30 improve predictions more for a linear model than for a random forest? The analysis follows one CSV through validation, SQL aggregation and five regression runs.

[Notebook](notebooks/portfolio.ipynb) · [SQLite query](sql/charge_segments.sql)

## Results on 268 held-out records

**Adding the smoking and BMI indicator reduced linear regression RMSE by 30.1%.** The random forest improved by 0.4%. Trees can split on smoking and then on BMI, whereas the baseline linear model uses a common BMI slope and a fixed smoking offset.

| Model | R² | RMSE (USD) |
|---|---:|---:|
| Linear / base | 0.8069 | 5,956.34 |
| Forest / base | 0.8798 | 4,700.55 |
| Linear / flag | 0.9057 | 4,163.41 |
| Forest / flag | 0.8807 | 4,681.88 |
| Linear / flag + age² | 0.9047 | 4,185.52 |

Adding squared age increased RMSE by $22.11 on this split. That difference is small relative to the overall error. Repeated validation would help assess its stability.

![Charge distribution and BMI by smoking status](figures/distribution.png)

The distribution has a long right tail. Mean charges were $32,050 for smokers and $8,434 for non-smokers. Among smokers the records form two visible bands around the BMI threshold. These observational comparisons do not control for other differences.

The base forest relied most on smoking status, followed by BMI and age. Even the best model underestimates some charges by more than $15,000. See the [residual plots and full run](PORTFOLIO_RESULTS.md).

## Reproduce the analysis
1. Download [Medical Cost Personal Datasets by Miri Choi](https://www.kaggle.com/datasets/mirichoi0218/insurance). Extract the original file to `data/insurance.csv`. The CSV stays local.
2. Open the project root in VS Code. For a fresh Windows environment, use PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

3. Open `notebooks/portfolio.ipynb`, select the project .venv kernel and run all cells. Save the executed notebook. Run from the repository root or the notebooks folder.
4. Open [the generated results](PORTFOLIO_RESULTS.md) after execution for metrics and four plots. Reruns replace this summary and the figures.

## Design
- Check schema, categories, numeric ranges and missing values. Report repeated rows. Descriptive statistics use all records. Models use distinct rows to prevent exact copies crossing the split. Without person IDs this may remove different individuals with identical records.
- Load an in-memory SQLite table. Use a CTE and a window function to rank regional means within smoking groups. Check that group counts reconcile with the source.
- Hold out 20% once with seed 42. Compare linear regression and a 100-tree forest with and without the smoking/BMI flag. Test squared age as a fifth specification.
- Compare RMSE in dollars and R² on the same records. Check residuals and permutation importance. Model comparisons are exploratory. Regional differences may reflect population mix. The data cannot establish causal effects or justify individual pricing decisions.

## Source and scope
Contains analysis of [Medical Cost Personal Datasets](https://www.kaggle.com/datasets/mirichoi0218/insurance), made available under the [Open Database License](https://opendatacommons.org/licenses/odbl/1-0/) and [Database Contents License](https://opendatacommons.org/licenses/dbcl/1-0/). The source data is not redistributed here.

This portfolio implementation was developed with generative AI assistance. These results use 1,338 supplied records with no missing values and one repeated row. See [tested versions](versions.txt).
