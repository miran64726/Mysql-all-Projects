use  project;
#Select all columns for all passengers in the Titanic dataset
Select * From titanic;
#Display the number of passengers in each class (1st, 2nd, 3rd).
Select Pclass,count(Pclass) From Titanic group by Pclass;
#Find the number of male and female passengers.   
Select Sex,count(Sex) From titanic group by Sex;
#Display the names of passengers who survived.
Select Name,Survived From titanic Where Survived = 'Survived';
#Find the average age of passengers
Select avg(age) From Titanic;
#List the names and ages of passengers who were younger than 18.
Select Name,age from titanic Where age < 18;
#Display the number of passengers in each embarkation port (C, Q, S)
Select * From Titanic Where Embarked in ('C','q','s');
#Find the highest fare paid by any passenger.
Select * From Titanic order by Fare Desc Limit 1;
#List the average age of passengers for each class
Select PClass,avg(age) from Titanic group by Pclass;
#Display the passenger names and ages for those who survived and were in 1st class. 
Select Name,age From titanic Where Pclass =1 and Survived ='Survived';
#Find the number of passengers who paid more than 50 for their ticket.
Select count(*) From titanic Where Fare > 50;
#List the names of passengers who did not survive and were in 3rd class
Select Name,Pclass,Survived From Titanic Where Pclass =3 and Survived ='Died';
#Find the number of passengers with missing values in the "Age" column
Select Count(*) From Titanic Where age =null;
#Display the passenger names and ages for those who embarked at port 'S' and survived.
Select name,age,Embarked,Survived From Titanic Where Embarked ='S' and Survived='Survived';
#Calculate the total number of passengers on board
Select count(name) From Titanic;
#List the average fare for each class
Select Pclass,avg(Fare) From Titanic group by Pclass;
#Display the passenger names and ages for those with a known age and a fare greater than 100.
Select Name,Age,Fare From Titanic Where FARE >100;
#Find the percentage of passengers who survived
select (count(case when survived='survived' then 1 end)* 100.0/count(*)) as survival_passenger from Titanic;
#List the names of passengers who were in 2nd class and had a fare less than 20
Select Name,Pclass,Fare From Titanic Where Pclass =2 and FARE <20;
#Display the passenger names and ages for those who did not survive and were in 1st class.
Select name,Age,Pclass,Survived From Titanic Where Pclass = 1 and Survived ='Died';
#. Find the number of passengers for each combination of class and gender.
select Pclass,Sex,count(Pclass),count(Sex) From Titanic group by Pclass,Sex;
#List the names of passengers who survived and were in 3rd class with an age less than 20.
Select Name,Pclass,Age,Survived From Titanic Where age < 20 and Survived = 'Survived' and pclass =3;
#Display the passenger names for those with the name starting with 'Mr.'
Select name From Titanic Where name like 'mr%';
#Find the average age of male and female passengers
Select Sex,avg(age) From Titanic group by sex;
#List the names of passengers who paid the highest fare.
Select * From Titanic order by Fare Desc Limit 1;
#Find the number of passengers for each embarkation port and class
Select Pclass,Embarked,Count(Pclass) From Titanic group by Pclass,Embarked; 
#Display the passenger names and ages for those who survived and paid more than 200 for their ticket
Select name,age,Survived,Fare From Titanic Where Survived ='Survived' and Fare > 200;
#Find the average age of passengers who survived and those who did not.
Select Survived,avg(age) From Titanic group by Survived;
#List the names of passengers who were in 1st class and had an age greater than 50.
Select name,Pclass,age From Titanic Where  Pclass = 1 and age > 50;
#Display the passenger names for those with the name ending with 'sson'
Select name From Titanic Where name like '%sson';
  
   
  