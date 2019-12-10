CREATE SCHEMA pallicare;

CREATE TABLE pallicare.device_type ( 
	device_type_id       int UNSIGNED NOT NULL  AUTO_INCREMENT,
	`type`               varchar(100)  NOT NULL  ,
	CONSTRAINT pk_device_type_device_type_id PRIMARY KEY ( device_type_id )
 );

CREATE TABLE pallicare.measurement_heartrate ( 
 );

CREATE TABLE pallicare.permission_type ( 
	permission_type_id   int UNSIGNED NOT NULL  AUTO_INCREMENT,
	`type`               varchar(50)  NOT NULL  ,
	CONSTRAINT pk_permission_type_id_permission_type PRIMARY KEY ( permission_type_id )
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
	phone_number         varchar(50)  NOT NULL  ,
	user_type_id         int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_user_user_id PRIMARY KEY ( user_id ),
	CONSTRAINT fk_user_type FOREIGN KEY ( user_type_id ) REFERENCES pallicare.user_type( user_type_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

CREATE TABLE pallicare.device ( 
	device_id            int UNSIGNED NOT NULL  AUTO_INCREMENT,
	name                 varchar(100)  NOT NULL  ,
	hw_address           varchar(30)  NOT NULL  ,
	timestamp            datetime  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
	patient_id           int UNSIGNED NOT NULL  ,
	device_type_id       int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_devices_device_id PRIMARY KEY ( device_id ),
	CONSTRAINT fk_device_type FOREIGN KEY ( device_type_id ) REFERENCES pallicare.device_type( device_type_id ) ON DELETE NO ACTION ON UPDATE NO ACTION,
	CONSTRAINT fk_device_user FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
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

CREATE TABLE pallicare.measurement_scale ( 
	measurement_scale_id int UNSIGNED NOT NULL  AUTO_INCREMENT,
	weight               float UNSIGNED NOT NULL  ,
	fat                  float UNSIGNED NOT NULL  ,
	muscle               float UNSIGNED NOT NULL  ,
	water                float UNSIGNED NOT NULL  ,
	timestamp            datetime  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
	patient_id           int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_measurement_weight_measurement_weight_id PRIMARY KEY ( measurement_scale_id ),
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
	permission_write     int UNSIGNED NOT NULL  ,
	permission_read_biometrical int UNSIGNED NOT NULL  ,
	permission_read_psychometrical int UNSIGNED NOT NULL  ,
	patient_id           int UNSIGNED NOT NULL  ,
	requester_id         int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_permission_permission_id PRIMARY KEY ( permission_id ),
	CONSTRAINT fk_user FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION,
	CONSTRAINT fk_requester FOREIGN KEY ( requester_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION,
	CONSTRAINT fk_permission_permission_type FOREIGN KEY ( permission_write ) REFERENCES pallicare.permission_type( permission_type_id ) ON DELETE NO ACTION ON UPDATE NO ACTION,
	CONSTRAINT fk_permission_permission_type_rb FOREIGN KEY ( permission_read_biometrical ) REFERENCES pallicare.permission_type( permission_type_id ) ON DELETE NO ACTION ON UPDATE NO ACTION,
	CONSTRAINT fk_permission_permission_type_rp FOREIGN KEY ( permission_read_psychometrical ) REFERENCES pallicare.permission_type( permission_type_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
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
	overall_situation    int UNSIGNED NOT NULL  ,
	filled_out_yourself  bool  NOT NULL  ,
	additional_details   varchar(200)    ,
	timestamp            datetime  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
	patient_id           int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_questionnaire_questionnaire_id PRIMARY KEY ( questionnaire_id ),
	CONSTRAINT fk_patient FOREIGN KEY ( patient_id ) REFERENCES pallicare.`user`( user_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

ALTER TABLE pallicare.questionnaire ADD CONSTRAINT check_questionnaire CHECK ( pain<=3 AND nausea <=3 AND shortness_of_breath <=3 AND vomit <=3 AND constipation <=3 AND weakness<=3 AND loss_of_appetite<=3 AND fatigue<=3 AND depression<=3 AND anxiety<=3 AND overall_situation<=3 );

CREATE TABLE pallicare.other_suffering ( 
	other_suffering_id   int UNSIGNED NOT NULL  AUTO_INCREMENT,
	other_suffering      varchar(200)  NOT NULL  ,
	rating               int UNSIGNED NOT NULL  ,
	questionnaire_id     int UNSIGNED NOT NULL  ,
	CONSTRAINT pk_saved_answer_saved_answer_id PRIMARY KEY ( other_suffering_id ),
	CONSTRAINT fk_other_suffering FOREIGN KEY ( questionnaire_id ) REFERENCES pallicare.questionnaire( questionnaire_id ) ON DELETE NO ACTION ON UPDATE NO ACTION
 );

ALTER TABLE pallicare.other_suffering ADD CONSTRAINT cns_other_suffer CHECK ( rating<=3 );
