import pandas as pd
import openpyxl

df_encoded = pd.read_spss('./pone.0179415.s004.sav', convert_categoricals=False)
df_decoded = pd.read_spss('./pone.0179415.s004.sav')

df_encoded.head()
df_decoded.head()

df_encoded.to_csv('./results/dataset_anxiety_encoded.csv', index=0)
df_decoded.to_csv('./results/dataset_anxiety_decoded.csv', index=0)

# df_encoded.to_excel('./results/dataset_anxiety_encoded.xlsx', index=0)
# df_decoded.to_excel('./results/dataset_anxiety_decoded.xlsx', index=0)