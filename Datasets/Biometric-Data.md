**What we want to measure**
* bmp (HR, contractions (beats) of heart per min)
* Bloodpressure
* Weight/body composition (body fat)
* Blood sugar

# Clinical database 
([Clinical database](https://physionet.org/about/database/)) 
 
## MIMIC Database 
([MIMIC Database](https://physionet.org/content/mimicdb/1.0.0/)) 
* 90 ICU (intensive care unit) patients --> 200 patient-days of real-time signals
* Signal & periodic measurement (bedside monitor)
* Length: at least 20 h, many 40 or more
* Divided into files each containing 10 min of recorded

| Type | Definition | 
| ------ | ------ | 
| qrs | ECG beat labels, all beats labelled normal) for all records |
| al | annotations for alarms related to changes in the patient's status |
| in | annotations related to changes in the functioning of the monitor) for all records after 055 |
| abp | arterial blood pressure |
| pap | pulmonary arterial pressure |
| cvp | central venous pressure (Blutdruck vor dem rechten Vorhof Herzens in oberen Hohlvene |
| ple | fingertip plethysmograph (Volumenschwankungen von Körperteilen / Organen graphisch registiert |

* **ABP**: Aterial Blood Pressure 
* **HR**: Heart Rate
* **SPO2**: peripheral capillary oxygen saturation
* **PULSE**: 
* **RESP**: Respiration
* **NBP**: Noninvasive Blood Pressure

--> **sometimes zero**

**Example 037 (01 bis 186)** 
([Example 037]( https://physionet.org/content/mimicdb/1.0.0/037/03700001.txt
))

![image](uploads/53d09abad1d6d2e421ee950003ee6e3f/image.png)

**Example 212 (01 bis 248)** 
([Example 212](https://physionet.org/content/mimicdb/1.0.0/
))

![image](uploads/247bc9f3b7d15848830de4b5410e3339/image.png)





