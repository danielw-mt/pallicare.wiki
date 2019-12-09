
**Database_Scheme_Pallicare**
- This database scheme was created with the software "DBSchema", which provides an graphical user interface for designing a database scheme for MariaDB as well as SQLite. Afterwards the scheme was exported as SQL-Script, which can be used to implement the database-scheme in the web-server and the local database of the android-application.
- The script is attached below the image

**DB-Scheme-v1**

![dataScheme_v3](uploads/14566cd8ac68212c2267fb29243c0290/dataScheme_v3.png)

[dbSchemeScript_v3.sql](uploads/11deb2b996db758c0dd7bd9bf407ca1f/dbSchemeScript_v3.sql)

### DB-Scheme-v2

| Description | This database scheme is a template for saving data in a normalised, structured way to ensure integrity for the data stored on the local device as well as the web-server  |
| ------ | ------ |
| Primary author | Patrick Höfner |
| External libraries used | DbSchema.exe |

| Tables | Each table represents one object with several attributes |
| ------ | ------ |
| user | represents one specific user of the application, the user-type is set by a Foreign-Key relationship to the user_type-table|
| user_type | represents one specific user-type (patient, doctor, next-of-kin) |
| permission | represents the permission a user will have to modify patient-data, the Foreign-Key patient_id is related to a specific patient (user where user_type = patient) whose data should be accessed, the Foreign-key requester_id is related to a specific user (user_type = patient, doctor, NoK) who requests a permission to access patient data, the access-level of data is set by a ForeignKey to the permission_type-table |
| permission_type |represents the access-level which is granted by a permission (0=removed 1=denied 2=requested 3=granted) |
| questionnaire | |
| other_suffer | |
| device | |
| device_type | |
| measurement_scale| |
| measurement_bloodpressure| |

| Relationships | ... |
| Constraints | ... |
| Development history | ... |