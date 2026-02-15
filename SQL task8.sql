CREATE DATABASE TASKPrescribtion

USE TASKPrescribtion

GO

CREATE TABLE PATIENTS
(
UR_Number int primary key identity,
P_Names char (50),
P_Addresses char(50),
P_Ages int ,
P_Email char(70),
P_Phone int ,
P_CardNumber int ,
Docters_ID int
)

CREATE TABLE Drugs
(
D_ID int PRIMARY KEY identity ,
D_TradeName char (50) ,
D_Strenght int ,
PC_Name char (50)
)

CREATE TABLE PatientsDrugs
(
UR_Number int ,
D_ID int ,
PRIMARY KEY (UR_Number , D_ID) ,
FOREIGN KEY (UR_Number)  references PATIENTS(UR_Number) ,
FOREIGN KEY (D_ID)  references Drugs(D_ID)
)

CREATE TABLE pharmaceuticalcompanies
(
PC_Name char (50) PRIMARY KEY ,
PC_Address char (70) ,
PC_PhoneNumber int
)

CREATE TABLE Docters
(
ID int PRIMARY KEY identity ,
D_Name char (50) ,
D_Email char (50) ,
D_Phone int ,
D_Specialty char (50) ,
D_YOE int 
)

CREATE TABLE DoctersDrugs
(
D_ID int ,
ID int ,
PRIMARY KEY(D_ID ,ID) ,
FOREIGN KEY (D_ID) references Drugs(D_ID) ,
FOREIGN KEY (ID) references Docters(ID)
)

--1)SELECT: Retrieve all columns from the Doctor table.   
select * from Docters

--2)ORDER BY: List patients in the Patient table in ascending order of their ages.
select * from PATIENTS
order by P_Ages ASC

--3)OFFSET FETCH: Retrieve the first 10 patients from the Patient table, starting from the 5th record.
select * from PATIENTS
order by P_Names
offset 4 rows
fetch next 10 rows only;

--4)SELECT TOP: Retrieve the top 5 doctors from the Doctor table.
select top 5 *
from Docters;

--5)SELECT DISTINCT: Get a list of unique address from the Patient table.
select distinct P_Addresses
from PATIENTS

--6)WHERE: Retrieve patients from the Patient table who are aged 25.
select * from PATIENTS
where P_Ages = 25

--7)NULL: Retrieve patients from the Patient table whose email is not provided.
select * from PATIENTS
where P_Email is NULL

--8)AND: Retrieve doctors from the Doctor table who have experience greater than 5 years and specialize in 'Cardiology'.
select * from Docters
where D_YOE > 5 and D_Specialty = 'Cardiology'

--9)IN: Retrieve doctors from the Doctor table whose speciality is either 'Dermatology' or 'Oncology'.
select * from Docters
where D_Specialty in ('Dermatology' , 'Oncology')

--10)BETWEEN: Retrieve patients from the Patient table whose ages are between 18 and 30.
select * from PATIENTS
where P_Ages between 18 and 30

--11)LIKE: Retrieve doctors from the Doctor table whose names start with 'Dr.'.
select * from Docters
where D_Name like 'Dr%'

--12)Column & Table Aliases: Select the name and email of doctors, aliasing them as 'DoctorName' and 'DoctorEmail'.
select D_Name as octorName , D_Email as DoctorEmail
from Docters

ALTER TABLE PATIENTS
ADD P_prescriptions char(100)

ALTER TABLE  PATIENTS
drop column P_prescriptions

CREATE TABLE Prescriptions
(
P_ID int identity 
)
ALTER TABLE Prescriptions
ADD Prescription char (100)
--13)Joins: Retrieve all prescriptions with corresponding patient names.
select p.P_ID , pat.P_Names
from Prescriptions P
JOIN PATIENTS pat
ON p.P_ID = pat.UR_Number

ALTER TABLE PATIENTS
ADD P_City char (50)

ALTER TABLE  PATIENTS
drop column P_City


--14)GROUP BY: Retrieve the count of patients grouped by their cities.
select P_Addresses , count(*)  as TotalPatient
from PATIENTS
GROUP BY P_Addresses

--15)HAVING: Retrieve cities with more than 3 patients.
select P_Addresses , count(*)  as TotalPatient
from PATIENTS
GROUP BY P_Addresses
HAVING count(*) > 3

--16)EXISTS: Retrieve patients who have at least one prescription.
select *
from PATIENTS P
where EXISTS (
select 1 
from Prescriptions PR
where PR.P_ID = P.UR_Number
);

--17)UNION: Retrieve a combined list of doctors and patients.
select D_Name from Docters
UNION
select P_Names from PATIENTS

--18)INSERT: Insert a new doctor into the Doctor table.
INSERT into Docters (D_Name , D_Email , D_Specialty , D_YOE)
VALUES ('Dr Mohamed' , 'mohamed@gmail.com' , 'Cardiology' , 8);




