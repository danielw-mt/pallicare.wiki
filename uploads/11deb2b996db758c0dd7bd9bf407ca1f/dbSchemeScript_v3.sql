CREATE SCHEMA pallicare;

CREATE TABLE pallicare.device_category ( 
	device_category_id   int UNSIGNED NOT NULL  AUTO_INCREMENT,
	category             varchar(100)  NOT NULL  ,
	CONSTRAINT pk_device_category_device_category_id PRIMARY KEY ( device_category_id )
 );

CREATE TABLE pallicare.user_type ( 
	user_type_id         int UNSIGNED NOT NULL  AUTO_INCREMENT,
	`type`               varchar(100)  NOT NULL  ,
	CONSTRAINT pk_user_type_user_type_id PRIMARY KEY ( user_type_id )
 );

CREATE TABLE pallicare.`user` ( 
	user_id              int UNSIGNED NOT NULL  AUTO_INCREMENT,
	surname              varchar(100)  NOT NULL  ,
	name                 varchar(100)  NOT NULL  ,
	username             varchar(50)  NOT NULL  ,
	password_hash        varchar(256)  NOT NULL  ,
	salt                 varchar(256)  NOT NULL  ,
	created_date         date  NOT NULL DEFAULT CURRENT_DATE ,
	phone_number         bool  NOT NULL  ,
	user_type_id         int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_user_user_id PRIMARY KEY ( user_id ),
	CONSTRAINT fk_user_type FOREIGN KEY ( user_type_id ) REFERENCES pallicare.user_type( user_type_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.devices ( 
	device_id            int UNSIGNED NOT NULL  AUTO_INCREMENT,
	name                 varchar(100)  NOT NULL  ,
	mac_address          varchar(30)  NOT NULL  ,
	timestamp            datetime  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
	pateint_id           int UNSIGNED NOT NULL  ,
	device_category_id   int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_devices_device_id PRIMARY KEY ( device_id ),
	CONSTRAINT fk_patient FOREIGN KEY ( pateint_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION,
	CONSTRAINT fk_device_category FOREIGN KEY ( device_category_id ) REFERENCES pallicare.device_category( device_category_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.measurement_bloodpressure ( 
	measurement_bloodpressure_id int UNSIGNED NOT NULL  AUTO_INCREMENT,
	systolic             int  NOT NULL  ,
	diastolic            int  NOT NULL  ,
	timestamp            datetime  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
	patient_id           int  NOT NULL  ,
	CONSTRAINT pk_measurement_bloodpressure_measurement_bloodpressure_id PRIMARY KEY ( measurement_bloodpressure_id ),
	CONSTRAINT fk_patient FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.measurement_weight ( 
	measurement_weight_id int UNSIGNED NOT NULL  AUTO_INCREMENT,
	weight               float(5) UNSIGNED NOT NULL  ,
	timestamp            datetime  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
	patient_id           int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_measurement_weight_measurement_weight_id PRIMARY KEY ( measurement_weight_id ),
	CONSTRAINT fk_patient FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.patient_member ( 
	patient_member_id    int UNSIGNED NOT NULL  AUTO_INCREMENT,
	patient_id           int UNSIGNED NOT NULL  ,
	person_id            int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_patient_doctor_patient_doctor_id PRIMARY KEY ( patient_member_id ),
	CONSTRAINT fk_patient FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.permission ( 
	permission_id        int UNSIGNED NOT NULL  AUTO_INCREMENT,
	permission_write     int  NOT NULL DEFAULT -1 ,
	permission_read_biometrical int  NOT NULL DEFAULT -1 ,
	permission_read_psychometrical int  NOT NULL DEFAULT -1 ,
	patient_id           int UNSIGNED NOT NULL  ,
	requester_id         int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_permission_permission_id PRIMARY KEY ( permission_id ),
	CONSTRAINT fk_user FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION,
	CONSTRAINT fk_requester FOREIGN KEY ( requester_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.questionnaire ( 
	questionnaire_id     int UNSIGNED NOT NULL  AUTO_INCREMENT,
	pain                 int UNSIGNED NOT NULL  ,
	nausea               int UNSIGNED NOT NULL  ,
	shortness_of_breath  int UNSIGNED NOT NULL  ,
	vomit                int UNSIGNED NOT NULL  ,
	constipation         int UNSIGNED NOT NULL  ,
	weakness             int UNSIGNED NOT NULL  ,
	loss_of_appetite     int UNSIGNED NOT NULL  ,
	fatigue              int UNSIGNED NOT NULL  ,
	depression           int UNSIGNED NOT NULL  ,
	anxiety              int UNSIGNED NOT NULL  ,
	timestamp            datetime  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
	patient_id           int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_questionnaire_questionnaire_id PRIMARY KEY ( questionnaire_id ),
	CONSTRAINT fk_patient FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.saved_answer ( 
	saved_answer_id      int UNSIGNED NOT NULL  AUTO_INCREMENT,
	answer               varchar(200)  NOT NULL  ,
	questionnaire_id     int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_saved_answer_saved_answer_id PRIMARY KEY ( saved_answer_id ),
	CONSTRAINT fk_saved_answer_questionnaire FOREIGN KEY ( questionnaire_id ) REFERENCES pallicare.questionnaire( questionnaire_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );
