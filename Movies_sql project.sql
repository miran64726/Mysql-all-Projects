use Project;
#Retrieve the names of all the Bollywood movies which are of drama genre in the dataset.
Select Movie_Name From movies_sql where Genre='Drama';
#Retrieve the names of all the Bollywood movies of Amir Khan in the dataset
Select Movie_name From movies_sql where Lead_Star ='Aamir khan';
#Retrieve the names of all the Bollywood movies which are directed by RamGopal Verma in the dataset.
Select Movie_Name From movies_sql where Director = 'Ramgopal Verma';
#Retrieve the names of all the Bollywood movies which have been released over more than 1000 number of screens in the dataset. 
Select Movie_name from movies_sql where Number_of_Screens > 1000;
#Retrieve the names of all the Bollywood movies which have generated Revenue(INRmore than 700000000 in the dataset
Select Movie_name FROM movies_sql where Revenue > 700000000;
#Retrieve the names of all the Bollywood movies which have budget less than 1cr in the dataset
Select Movie_name from movies_sql where budget < 10000000;
#Retrieve the names of all the Bollywood movies which are flop in the dataset.(flop=revenue – budget)
select *,Revenue - budget as Flop from movies_sql Where Budget > Revenue;  
#Retrieve the names and profit of all the Bollywood movies in the dataset.(profit=revenue – budget)
select *,Revenue - budget as Profit from movies_sql Where Budget < Revenue;
#.Retrieve the names and loss of all the Bollywood movies in the dataset.(loss=revenue – budget)
Select Movie_name,Revenue -Budget as Loss From movies_sql Where Budget > Revenue;
#Retrieve the names of all the Bollywood movies which have been released on holidays in the dataset.
Select Movie_name from movies_sql Where release_period = 'Holiday';
#Retrieve the names of all the Bollywood movies which have lead star as Akshay Kumar and directed by Priyadarshan in the dataset.
Select * From  Movies_sql Where Lead_star= 'Akshay Kumar' and Director = 'Priyadarshan';
#Retrieve the names of all the Bollywood movies starting with ‘a’ in the dataset.
select Movie_name From Movies_sql Where Movie_Name like 'A%';
#Retrieve the names of all the Bollywood movies ending with ‘a’ in the dataset. 
select Movie_name From Movies_sql Where Movie_Name like '%a';
#Retrieve the names of all the Bollywood movies having ‘a’ at second place of the name in the dataset.
Select Movie_name From movies_sql Where Movie_name like '_a%';
#Retrieve the names of all the Bollywood movies having music of amit trivedi the dataset.
Select * From movies_sql Where Music_Director = 'Amit Trivedi';
#Retrieve the names of all the comedy movies of Akshay Kumar in the dataset.
Select Movie_name from movies_sql Where Lead_star = 'Akshay Kumar' and Genre ='Comedy';
#Retrieve the names of movies and star name starring khan in the dataset.
select movie_name,lead_star from  movies_sql where lead_star like '%khan%' ;
#Retrieve all the information of movies race and race2 in the dataset.
Select * From movies_sql Where Movie_name in ('Race','Race 2');
#Retrieve the names of all the thriller Bollywood movies in the dataset.
Select Movie_name,Genre From Movies_sql Where Genre ='Thriller';
#Retrieve the names and budget of all the Bollywood movies according to the highest budget to lowest budget in the dataset
Select Movie_name,Budget From Movies_sql order by Budget Desc;
#Retrieve the names and budget of top 5 Bollywood movies with highest budget in the dataset.
Select Movie_name,Budget From Movies_sql order by Budget Desc limit 5;
#Retrieve the names of top 10 Bollywood movies with highest revenue generation in the dataset.
Select Movie_name,Revenue From Movies_sql order by Revenue Desc limit 10;
#Retrieve the names of top 5 movies of salman khan in the dataset.
Select Movie_name,Lead_star from Movies_sql Where Lead_star ='Salman Khan'Limit 5;
#Retrieve the names of top 5 floped movies in the dataset.
select Movie_name from movies_sql order by Budget > Revenue Desc Limit 5;
#Retrieve the names of top 5 hit movies in the dataset.
Select Movie_name From Movies_sql order by Budget < Revenue desc Limit 5;
#Which is the second movie released on maximum screens.
Select * From movies_sql order by Number_of_Screens Desc limit 1,1;
#Which is the 10th movies with highest budget.
Select * From Movies_sql order by Budget Desc Limit 10;
#Which is the 2nd movie of Amitabh Bachchan with highest budget. 
Select * From Movies_sql Where Lead_star ='Amitabh bachchan' order by budget Desc Limit 1,1;
#Which are the flopped movies of Akshay Kumar
Select * From Movies_sql Where Lead_star ='Akshay kumar' order by Budget > Revenue Desc;
#With which director Sharukh Khan have given the biggest hit movie .
Select * From Movies_sql Where Lead_star = 'Shahrukh khan' order by Budget < Revenue Desc;
  