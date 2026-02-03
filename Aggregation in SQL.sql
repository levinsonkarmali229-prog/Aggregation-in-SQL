use world ;
select * from city ;
select * from country;
select * from countrylanguage;

 -- Question 1 : Count how many cities are there in each country? --
 
select CountryCode, COUNT(*) as Number_of_Cities
from city
group by CountryCode;

-- Question 2 : Display all continents having more than 30 countries.--

select Continent from country 
group by Continent 
having Count(*) > 30 ;

-- Question 3 : List regions whose total population exceeds 200 million.--

select region , sum(population) as Total_Population
from country
group by region
having sum(population) > 2000000 ;

-- Question 4 : Find the top 5 continents by average GNP per country.-- 

select continent , avg(GNP) as Top_5
from country 
group by continent 
order by Top_5 desc 
limit 5 ;

-- Question 5 : Find the total number of official languages spoken in each continent.--

 SELECT c.Continent,
COUNT(DISTINCT cl.Language) AS Total_Official_Languages
FROM Country c
JOIN CountryLanguage cl ON c.Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY c.Continent;

-- Question 6 : Find the maximum and minimum GNP for each continent.--

select  Continent,
MAX(GNP) as Maximum_GNP,
MIN(GNP) as Minimum_GNP
from country
group by Continent ;

-- Question 7 : Find the country with the highest average city population.--

select c.Name as Country, avg(ci.Population) as Avg_City_Population
from Country c
join City ci ON c.Code = ci.CountryCode
group by c.Name
order by Avg_City_Population desc
limit 1 ;

-- Question 8 : List continents where the average city population is greater than 2,00,000. --

select c.Continent, avg(ci.Population) as Avg_City_Population
from Country c
join City ci ON c.Code = ci.CountryCode
group by c.Continent
having avg(ci.Population) > 200000;


-- Question 9 : Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.--

select c.Continent,
sum(c.Population) as TotalPopulation,
avg(c.LifeExpectancy) as AvgLifeExpectancy
from country c
group by c.Continent
order by AvgLifeExpectancy desc ;

-- Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million. --

select c.Continent,
sum(c.Population) as TotalPopulation,
avg(c.LifeExpectancy) as AvgLifeExpectancy
from country c
group by c.Continent
having sum(c.Population) > 200000000
order by AvgLifeExpectancy desc
limit 3 ;






