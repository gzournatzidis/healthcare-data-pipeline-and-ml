# Run summary

1338 source rows, 1069 training and 268 test rows after deduplication.

Mean smoking-group gap (yes minus no): $23,615.96

| Model | R² | RMSE (USD) |
|---|---:|---:|
| Linear / base | 0.8069 | 5,956.34 |
| Forest / base | 0.8799 | 4,697.78 |
| Linear / flag | 0.9057 | 4,163.41 |
| Forest / flag | 0.8807 | 4,682.18 |
| Linear / flag + age² | 0.9047 | 4,185.52 |

A negative reduction means the error increased.

- Linear RMSE reduction with the flag: $1,792.93
- Forest RMSE reduction with the flag: $15.60
- Linear RMSE reduction from adding age²: $-22.11

Single exploratory split. Associations do not establish causality.

![distribution](figures/distribution.png)
![predictions](figures/predictions.png)
![residuals](figures/residuals.png)
![importance](figures/importance.png)