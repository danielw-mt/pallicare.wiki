documentation for meetings with Tobias

**2019-11-08**


**Tobi´s Overview**
* Medical Devices    —> both in our database
* Psychometric Data
* Patient / Next of Kin
* HCP/ Ph
* Graphic UI: Appetite, Anxiety, … --> In- or Output Voice
* Information (suggestion) --> for Patienten
* HCP: only Information (suggestions: medical device) --> to patient & the other way around
* Motor: would use some kind of algo looking for some rules/ patterns --> only scientific

**Our Presentation**
* Tobi likes the logo —> little changes
* Overview: Next of Kin
  * Proxy Assessment (when patient is too sick) -> proxy ist ein Stellvertreter, Bevollmächtigter, kann zB ein family caregiver sein oder auch ein Arzt
  * Patient/by proxy
  * Educational aspect
  * desktop version would be preferred for doctors, ambulatory care maybe phone/tablet ok
 
* Backend implementation
  * Alternative: Server within frame of hospital
  * Decentralized storage of data --> PC at patient´s home (because of data security)
  * Data goes from smartphone to Raspberry Pi & then can be transferred 

* 1.User Story
  * Psychometric Data: only if yes/higher number is ticked, then an additional questions will be added (additional questions will be provided by Tobias) (not if zero is ticked)
  * use validated version of midos questionnaire for the psychometric data, maybe later include ipos questionnaire (IPOS)
  * for first sprint: only one parameter and focussing on it
  * Bloodpressure & pulse and bodyweight & bodywater measuring together in one medical device
  * Oxygen saturation --> manual input
  * We decide which device we want to have —> Tobi will buy it
  * Biometric data: drinking (volume of fluid) (manually), how often goes to toilette (frequency of stools), how mobile a patient is (backlog)
  * ECOG: 0 to 5 (dead) stages, describes how mobile a Patient ist (nr. 3: more than 50 % in bed than outside) https://www.kompetenznetz-leukaemie.de/content/aerzte/scores/performance_status/

 ![image](uploads/4c5bc9c29bf02bb66a2a9829ba1ac943/image.png)

  * **No yesterday option** (depends on patient) --> Algo decides by itself
  * Reminding Patient (call or ringing sound)
  * Scan paper -> not so useful 
  * Next of kin with alarm
  * Patient / by proxy

* 3.User Story —> later on!
  * automatic alert when biometric values are in critical range -> doctor and patient define critical ranges together as they are highly dependent on the patients
e.g. Patient always has high blood pressure —> Alarm goes on at different values than at other patients (scientific evaluation)

**MockUp App**
* Big letters & icons
* Patients aged 68 and older
* Bright and light is good but contrast should be clear
* Icons must be easy to differentiate
* AlertButton with cross or SOS
* Medical devices: show if they are still connected and if there is still battery left
* Educational Video how to use it (Walkthrough), everything kind of guided
* people do not try out what happens if they want to click the button, they want now before what will happen -> how to do that?
* maybe other hints on the buttons (suggestions were something like “Wie geht es mir heute” for the questionnaire and  “Was habe ich heute gemessen” for the biometric data)
* Want to see my history: should always be displayed
* print single scores of midos, not the overall score (because it is not that meaningfull), don’t show zero symptoms 

—> Offer that 2 elderly people look over MockUp and make suggestions / improvements


**2019-11-08**


* Dataset from Tobis Paper
  * "Supporting info 4"
  * Illness and psychometric data
  * Related to anxiety
  * More than 10.000 patient data
  * Also ECOG, if having brain tumor, ...
  * Data-mining approach?!

* Biometric data
  * Getting simulated database from Tobi (HiWi will do that)
  * Rule based learning 
  * Intraindividuel trends: over last 2 weeks and where it changes significantly 
  * **NOT:** Database from Prokosch --> only psychometric data, otherwise almost text
  * **Delphi-Method**: systematic, multi-stage survey procedure with feedback and is an estimation method which serves to be able to estimate future events, trends, technical developments and the like as well as possible (https://de.wikipedia.org/wiki/Delphi-Methode)

* Desktop-App for Doctor
  * Doctor and SAPV-Team using same Interface
  * Overiew of many patients with color 
  * With color (traffic lights) --> with gradient and critical graident are clearly visible
  * View must be clearly arranged and that also immediatly sees where it's critical --> data security
  * click on one "Person on Overview" and then it's highlighted what is critical 

* Next of Kin: Having patient interface
  * Enter for patient or as patient
  * also like in patient screen: sees that patient is not going well right now


* Outlook: SAPV-Team fastest and shortest route from patient to patient
  