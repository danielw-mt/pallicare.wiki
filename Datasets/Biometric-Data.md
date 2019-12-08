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

**Example 208** 
([Example 208](https://physionet.org/content/mimicdb/1.0.0/208/20800001.txt
))

![image](uploads/fef99b2ad8791427b0d1513869d4380a/image.png)

# Waveform Database

## Multi-Parameter Database
* variety of digitized physiologic signals in each recording
 
**MGH/MF Waveform Database** 
([MGH/MF Waveform Database](https://physionet.org/content/mghdb/1.0.0/))
* electronic recordings of hemodynamic and electrocardiographic waveforms of stable and unstable patients in critical care units, operating rooms, and cardiac catheterization laboratories
* Recordings from 250 patients 
* Individual recordings vary in length from 12 to 86 minutes, and in most cases are about an hour long
* Patient Guide: additional info age, sex, diagnoses, pertinent medical history, ECG interpretation, ventilation, a timeline of events that occurred during the recording, and additional clinical observations
* Typical recording: 
** 3 ECG leads
** arterial pressure
** pulmonary arterial pressure
** central venous pressure, respiratory impedance
** airway CO2 waveforms
** Some recordings: intra-cranial, left atrial, ventricular and/or intra-aortic-balloon pressure waveforms, ECG calibration, pressure zero, pressure calibration, pressure/catheter frequency response tests 


