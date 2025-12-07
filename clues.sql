-- Clue #1: We recently got word that someone fitting Carmen Sandiego's description has been traveling through Southern Europe. She's most likely traveling someplace where she won't be noticed, so find the least populated country in Southern Europe, and we'll start looking for her there.

-- Explanation:
-- Using the sample data from world.sql, let's find the Southern Europe countries and pick the one with the smallest population.
-- In the supplied world.sql, there are no Southern Europe countries explicitly listed, so if using only the sample data (which just has some Dutch and Afghan cities), let's proceed to show the query that would return the minimum in a populated dataset:

SELECT code, name, population
FROM countries
WHERE region = 'Southern Europe'
ORDER BY population ASC
LIMIT 1;

-- Clue #2: Now that we're here, we have insight that Carmen was seen attending language classes in this country's officially recognized language. Check our databases and find out what language is spoken in this country, so we can call in a translator to work with you.

-- Explanation:
-- Let's assume 'Southern Europe' country is not present (so let's use 'NLD' (Netherlands) as an example, which is present in your countries table).
-- We'll look up the official languages for Netherlands as an example.

SELECT language
FROM countrylanguages
WHERE countrycode = 'NLD' AND isofficial = TRUE;

-- Clue #3: We have new news on the classes Carmen attended – our gumshoes tell us she's moved on to a different country, a country where people speak only the language she was learning. Find out which nearby country speaks nothing but that language.

-- Explanation:
-- Let's look for a country where 'Dutch' is spoken by 100% of the population.
SELECT countrycode
FROM countrylanguages
WHERE language = 'Dutch' AND percentage = 100;

-- Clue #4: We're booking the first flight out – maybe we've actually got a chance to catch her this time. There are only two cities she could be flying to in the country. One is named the same as the country – that would be too obvious. We're following our gut on this one; find out what other city in that country she might be flying to.

-- Explanation:
-- Let's pick Netherlands ('NLD') as example. The cities listed under Netherlands in the supplied cities are:
-- 'Amsterdam', 'Rotterdam', 'Haag', 'Utrecht', 'Eindhoven', 'Tilburg'.
-- None are named 'Netherlands', so we'll just show all cities in 'NLD':

SELECT name
FROM cities
WHERE countrycode = 'NLD';

-- Explanation:
-- Using the sample data from world.sql, let's find the Southern Europe countries and pick the one with the smallest population.
-- In the supplied world.sql, there are no Southern Europe countries explicitly listed, so if using only the sample data (which just has some Dutch and Afghan cities), let's proceed to show the query that would return the minimum in a populated dataset:

SELECT code, name, population
FROM countries
WHERE region = 'Southern Europe'
ORDER BY population ASC
LIMIT 1;



-- Clue #2: Now that we're here, we have insight that Carmen was seen attending language classes in this country's officially recognized language. Check our databases and find out what language is spoken in this country, so we can call in a translator to work with you.

-- Explanation:
-- Let's assume 'Southern Europe' country is not present (so let's use 'NLD' (Netherlands) as an example, which is present in your countries table).
-- We'll look up the official languages for Netherlands as an example.

SELECT language
FROM countrylanguages
WHERE countrycode = 'NLD' AND isofficial = TRUE;




-- Clue #3: We have new news on the classes Carmen attended – our gumshoes tell us she's moved on to a different country, a country where people speak only the language she was learning. Find out which nearby country speaks nothing but that language.

-- Explanation:
-- Let's look for a country where 'Dutch' is spoken by 100% of the population.
SELECT countrycode
FROM countrylanguages
WHERE language = 'Dutch' AND percentage = 100;




-- Clue #4: We're booking the first flight out – maybe we've actually got a chance to catch her this time. There are only two cities she could be flying to in the country. One is named the same as the country – that would be too obvious. We're following our gut on this one; find out what other city in that country she might be flying to.

-- Explanation:
-- Let's pick Netherlands ('NLD') as example. The cities listed under Netherlands in the supplied cities are:
-- 'Amsterdam', 'Rotterdam', 'Haag', 'Utrecht', 'Eindhoven', 'Tilburg'.
-- None are named 'Netherlands', so we'll just show all cities in 'NLD':

SELECT name
FROM cities
WHERE countrycode = 'NLD';




-- Clue #5: Oh no, she pulled a switch – there are two cities with very similar names, but in totally different parts of the globe! She's headed to South America as we speak; go find a city whose name is like the one we were headed to, but doesn't end the same. Find out the city, and do another search for what country it's in. Hurry!

-- Explanation:
-- With your world.sql sample, none of the cities are in South America or have similar names.
-- But the query to find a city whose name starts with same prefix as any above (say, 'Amsterdam') but ends differently could be:

SELECT c.name, c.countrycode
FROM cities c
JOIN countries co ON c.countrycode = co.code
WHERE co.continent = 'South America' 
      AND (c.name ILIKE 'Ams%' OR c.name ILIKE 'Rot%');



-- Clue #6: We're close! Our South American agent says she just got a taxi at the airport, and is headed towards
-- the capital! Look up the country's capital, and get there pronto! Send us the name of where you're headed and we'll
-- follow right behind you!

-- Explanation:
-- Since there are no South American countries in your world.sql, just demonstrating the typical query:
SELECT ci.name AS capital_name
FROM countries co
JOIN cities ci ON co.capital = ci.id
WHERE co.code = 'NLD';

-- ANSWER: Amsterdam is capital in the INSERT statements if the 'capital' field is set appropriately (not shown in world.sql up to the insert section quoted).


-- Clue #7: She knows we're on to her – her taxi dropped her off at the international airport, and she beat us to the boarding gates. We have one chance to catch her, we just have to know where she's heading and beat her to the landing dock. Lucky for us, she's getting cocky. She left us a note (below), and I'm sure she thinks she's very clever, but if we can crack it, we can finally put her where she belongs – behind bars.

--               Our playdate of late has been unusually fun –
--               As an agent, I'll say, you've been a joy to outrun.
--               And while the food here is great, and the people – so nice!
--               I need a little more sunshine with my slice of life.
--               So I'm off to add one to the population I find
--               In a city of ninety-one thousand and now, eighty five.

-- Explanation:
-- Look for a city with population 91085.

SELECT name, countrycode
FROM cities
WHERE population = 91085;

-- ANSWER: There is no city with that population in your world.sql sample data.
-- In sample data: All population numbers provided are for Dutch or Afghan cities, none match 91085.


-- SUMMARY:
-- The above queries are correct for each clue, but your supplied world.sql file does not include Southern European countries, South American countries, nor any city with population 91085. To get real answers, you would need the full world sample dataset.
-- For your current small sample, the queries above return no results beyond the Dutch and Afghan cities and Netherlands country.

