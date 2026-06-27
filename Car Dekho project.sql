use project;
#Read Car Data?
Select * From car_dekho;
#To get a count of total records?
Select count(*) From car_dekho;
#How many cars are available in 2023?
Select count(*) From car_dekho where year = 2023;
#How many cars are available in 2020,2021,2022?
Select year,count(*) From car_dekho where year in (2020,2021,2022) group by year;
#Print the total of all cars details by years?
Select year,count(*) from car_dekho group by year;  
#How many diesel car are availble in 2020?
Select count(*) From car_dekho where fuel ="diesel" and year = 2020;
#How many petrol car are availble in 2020?
Select count(*) From car_dekho where fuel ="petrol" and year = 2020;
#Print all the fuel cars come by all year?
Select year,count(*) From car_dekho where fuel ="petrol" group by year;
Select year,count(*) From car_dekho where fuel ="Diesel" group by year;
Select year,count(*) From car_dekho where fuel ="CNG" group by year;
#Which years had more than 100  cars?
Select year,count(*) from car_dekho  group by year having count(*)>=100;
#All car count details between 2010 to 2015?
Select count(*) From car_dekho where year between 2010 and 2015;
#All car details between 2016 to 2023?
Select * From car_dekho where year between 2016 and 2023;