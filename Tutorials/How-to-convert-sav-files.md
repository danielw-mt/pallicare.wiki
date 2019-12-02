Datasets can be saved as .sav file (which is usually the case if SPSS is used). 

To convert these files into .csv or .xlsx just use this jupyter notebook: [sav_to_csv.ipynb](uploads/ceefa8ccef954fe0fa1a215203e5bd9e/sav_to_csv.ipynb)  
(fyi: it might take a few seconds to convert larger datasets, especially to xlsx)


Or use this python code snippet (and adapt path and file names if necessary):

```
import pandas as pd
import openpyxl

df = pd.read_spss('./pone.0179415.s004.sav') 
# df.head()
df.to_csv('./dataset_anxiety.csv', index=0)
df.to_excel('./dataset_anxiety.xlsx', index=0)
```

(pandas, openpyxl has to be installed)