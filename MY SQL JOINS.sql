create database Joins;
use Joins;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    phone VARCHAR(15) UNIQUE
);

INSERT INTO Customers VALUES
(1, 'Ravi Kumar', 'Bangalore', '9876543210'),
(2, 'Priya Sharma', 'Delhi', '9876543211'),
(3, 'Aman Gupta', 'Mumbai', '9876543212'),
(4, 'Sneha Iyer', 'Chennai', '9876543213'),
(5, 'Karan Mehta', 'Pune', '9876543214'),
(6, 'Divya Nair', 'Delhi', '9876543215'),
(7, 'Rohit Verma', 'Mumbai', '9876543216'),
(8, 'Anjali Singh', 'Bangalore', '9876543217');

select * from Customers;
CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(10,2) DEFAULT 0.00 CHECK (balance >= 0),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Accounts VALUES
(201, 1, 'Savings', 25000.00),
(202, 2, 'Current', 150000.00),
(203, 3, 'Savings', 8000.00),
(204, 4, 'Savings', 42000.00),
(205, 5, 'Current', 90000.00),
(206, 6, 'Savings', 15000.00),
(207, NULL, 'Savings', 5000.00),
(208, NULL, 'Current', 12000.00);

select * from Accounts;
#inner join
SELECT c.*,a.*
from Customers c
inner join
Accounts a
on c.customer_id=a.customer_id;
#left join (left join+common data)
SELECT c.*,a.*
from Customers c
left join
Accounts a
on c.customer_id=a.customer_id;
#right join (right join+common data)
SELECT c.*,a.*
from Customers c
right join
Accounts a
on c.customer_id=a.customer_id;

SELECT c.customer_id,a.*
from Customers c
left join
Accounts a
on c.customer_id=a.customer_id;

#find the customers with no account
select c.customer_id,c.customer_name
from Customers c
left join
Accounts a
on c.customer_id=a.customer_id
where a.customer_id is null;

#find account details with no assigened customer
select a.*
from Customers c
right join
Accounts a
on c.customer_id=a.customer_id
where c.customer_id is null;

create database Joins_Questions;
use Joins_Questions;

CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL UNIQUE,
    city VARCHAR(50),
    founded_year INT CHECK (founded_year >= 1900)
);

INSERT INTO Teams VALUES
(1, 'Mumbai Strikers', 'Mumbai', 2005),
(2, 'Delhi Dynamos', 'Delhi', 2010),
(3, 'Chennai Chargers', 'Chennai', 2008),
(4, 'Bangalore Blasters', 'Bangalore', 2012),
(5, 'Kolkata Kings', 'Kolkata', 2003);

CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(50) NOT NULL,
    team_id INT,
    position VARCHAR(20) NOT NULL,
    jersey_number INT,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

INSERT INTO Players VALUES
(101, 'Ravi Kumar', 1, 'Forward', 9),
(102, 'Aman Gupta', 1, 'Midfielder', 8),
(103, 'Priya Sharma', 2, 'Forward', 11),
(104, 'Karan Mehta', 2, 'Defender', 4),
(105, 'Sneha Iyer', 3, 'Forward', 7),
(106, 'Rohit Verma', 3, 'Midfielder', 10),
(107, 'Divya Nair', 4, 'Defender', 3),
(108, 'Anjali Singh', 4, 'Forward', 15),
(109, 'Vikram Rao', 5, 'Midfielder', 6),
(110, 'Neha Joshi', 5, 'Forward', 19);

CREATE TABLE MatchStats (
    stat_id INT PRIMARY KEY,
    player_id INT,
    match_date DATE,
    goals_scored INT DEFAULT 0 CHECK (goals_scored >= 0),
    assists INT DEFAULT 0 CHECK (assists >= 0),
    minutes_played INT CHECK (minutes_played BETWEEN 0 AND 90),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

INSERT INTO MatchStats VALUES
(1, 101, '2026-06-01', 2, 1, 90),
(2, 101, '2026-06-08', 1, 0, 85),
(3, 102, '2026-06-01', 0, 2, 90),
(4, 102, '2026-06-08', 1, 1, 78),
(5, 103, '2026-06-02', 3, 0, 90),
(6, 103, '2026-06-09', 0, 1, 60),
(7, 104, '2026-06-02', 0, 0, 90),
(8, 105, '2026-06-03', 2, 1, 88),
(9, 105, '2026-06-10', 1, 0, 70),
(10, 106, '2026-06-03', 0, 3, 90),
(11, 107, '2026-06-04', 0, 0, 90),
(12, 108, '2026-06-04', 2, 0, 65),
(13, 108, '2026-06-11', 2, 1, 90),
(14, 109, '2026-06-05', 0, 2, 90),
(15, 110, '2026-06-05', 3, 0, 75),
(16, 110, '2026-06-12', 1, 1, 90);

select * from Teams;
select * from Players;
select * from MatchStats;

#list every player along with their team name
select p.player_id,p.player_name,t.team_name
from Players p 
inner join
teams t
on p.team_id = t.team_id;

#Find the total number of players in each team
select t.team_name,count(p.player_id) as total_players
from Teams t 
inner join
Players p
on p.team_id = t.team_id
group by t.team_name;

#find teams that have more number of 2 playes
select t.team_name,count(p.player_id) as total_players
from Teams t 
inner join
Players p
on p.team_id = t.team_id
group by t.team_name
having total_players > 2;

#find the total goals scored by each player
select p.player_name,sum(m.goals_scored) as total_goals
from Players p 
inner join
MatchStats m 
on p.player_id = m.player_id 
group by p.player_name
order by total_goals desc ;

#Find the total goals scored by each team
select t.team_name,
sum(m.goals_scored) as Total_goals
from Teams t
inner join Players p 
on t.team_id = p.team_id
inner join MatchStats m 
on p.player_id = m.player_id
group by t.team_name
order by Total_goals desc;
/*
1- Find players who have scored more than 2 goals in total.
2- Find teams whose total goals scored is more than 4.
3- Find the average goals scored per match for each player.
4- Find players whose average assists per match is  greater than 1.
5- Find the number of matches played by each player.
6- Find the total minutes played by each team.
7- Find the total goals scored by players in each position (Forward, Midfielder, Defender).
8- Find positions where the average goals 
9- scored per match is more than 1.
10- Find players who have not scored a single goal in any match.
11- Find the team with the highest total goals scored.
 */
 #1. 
SELECT p.player_name, count(m.goals_scored) AS total_goals
FROM  Players p
INNER JOIN  MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name
HAVING total_goals > 2;


#2. 
SELECT t.team_name, SUM(m.goals_scored) AS total_goals
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name
HAVING total_goals > 4;


#3. 
SELECT p.player_name, AVG(m.goals_scored) AS avg_goals
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name;

#4. 
SELECT p.player_name, AVG(m.assists) AS avg_assists
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name
HAVING avg_assists > 1;

#5. 
SELECT p.player_name, COUNT(m.stat_id) AS matches_played
FROM Players p
INNER JOIN MatchStats m
 ON p.player_id = m.player_id
GROUP BY p.player_name;

#6. 
SELECT t.team_name, SUM(m.minutes_played) AS total_minutes
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name;

#7. 
SELECT p.position, SUM(m.goals_scored) AS total_goals
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.position;

#8
SELECT p.position, AVG(m.goals_scored) AS avg_goals
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.position;

#9 
SELECT p.position, AVG(m.goals_scored) AS avg_goals
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.position
HAVING avg_goals > 1;

#10
SELECT p.player_name
FROM Players p
LEFT JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name
HAVING SUM(m.goals_scored) = 0 
OR SUM(m.goals_scored) IS NULL;

#11
SELECT t.team_name, SUM(m.goals_scored) AS total_goals
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name
ORDER BY total_goals DESC
LIMIT 1;

 
 /*
12 - Find positions where the average goals scored per match is more than 1.
13- Find players who have not scored a single goal in any match.
14- Find the team with the highest total goals scored.
15- Find the total assists given by each team.
16- Find teams whose total assists are less than 3.
17- Find the number of players per position across the whole league.
18- Find the average minutes played by players in each team.
19- Find teams where the average minutes played is more than 80.
20- Find the highest single-match goal count recorded by each player.
21- Find players whose best single-match goal count is 3 or more.
22- Find the total number of matches recorded for each team.
23- Find the combined goals + assists (total contributions) for each player.
24- Find players whose combined goals + assists is greater than 4.
25- Find the minimum minutes played in a single match for each player.
26- Find the number of goals scored by each team, only counting teams founded after 2005.
27- Find positions where more than 3 matches have been recorded in total.
28- Find teams whose players have collectively played more than 300 total minutes.
29- Find each team's average goals scored per player (total team goals divided by number of distinct players who scored), showing only teams averaging more than 1 goal per player.
*/
 #12. 
 SELECT p.position, AVG(m.goals_scored) AS avg_goals
FROM Players p
INNER JOIN 
MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.position
HAVING avg_goals > 1;
#13 
SELECT p.player_name
FROM Players p
LEFT JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name
HAVING SUM(m.goals_scored) = 0 OR SUM(m.goals_scored) IS NULL;
#14
SELECT t.team_name, SUM(m.goals_scored) AS total_goals
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name
ORDER BY total_goals DESC
LIMIT 1;
#15
SELECT t.team_name, SUM(m.assists) AS total_assists
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name;
#16 
SELECT t.team_name, SUM(m.assists) AS total_assists
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name
HAVING total_assists < 3;
#17 
SELECT position, COUNT(player_id) AS total_players
FROM Players
GROUP BY position;
#18
SELECT t.team_name, AVG(m.minutes_played) AS avg_minutes
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name;
#19 
SELECT t.team_name, AVG(m.minutes_played) AS avg_minutes
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name
HAVING avg_minutes > 80;
#20
SELECT p.player_name, MAX(m.goals_scored) AS max_goals
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name;
#21
SELECT p.player_name, MAX(m.goals_scored) AS max_goals
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name
HAVING max_goals >= 3;
#22 
SELECT t.team_name, COUNT(m.stat_id) AS total_matches
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name;
#23
SELECT p.player_name, SUM(m.goals_scored + m.assists) AS total_contributions
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name;
#24
SELECT p.player_name, SUM(m.goals_scored + m.assists) AS total_contributions
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name
HAVING total_contributions > 4;
#25 
SELECT p.player_name, MIN(m.minutes_played) AS min_minutes
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name;
#26 
SELECT t.team_name, SUM(m.goals_scored) AS total_goals
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m
ON p.player_id = m.player_id
WHERE t.founded_year > 2005
GROUP BY t.team_name;
#27 
SELECT p.position, COUNT(m.stat_id) AS total_matches
FROM Players p
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.position
HAVING total_matches > 3;
#28 
SELECT t.team_name, SUM(m.minutes_played) AS total_minutes
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name
HAVING total_minutes > 300;
#29 
SELECT t.team_name,
SUM(m.goals_scored) / COUNT(DISTINCT p.player_id) AS avg_goals_per_player
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name
HAVING avg_goals_per_player > 1;
/*
A VIEW IS A VERTUAL TABLE BASED ON THE RESULT OF A SELECT QUERY.IT DOESNOT STORE DATA ITSELF.IT STORE THE QUERY,AND RUNS IT FRESH EVERY TIME 
YOU ACCESS THE VIEW.THIS IS ESPECIALLY USEFUL WITH JOINS,SINCE YOU CAN SAVE A COMPLEX MULTI-TABLE JOIN ONCE AND REDUCE IT LIKE A SIMPLE TABLE.
*/
CREATE VIEW PlayerTeamView as
select p.player_id,p.player_name,p.position
,t.team_name,t.city
from Players p
inner join
Teams t on
p.team_id=t.team_id;
-- calling the view itsself now
select * from PlayerTeamView;
-- condition based view
select * from PlayerTeamView
where city = 'Delhi';
-- updating the existing  view with different Query
create or replace view PlayerTeamView as
select p.player_name,t.team_name,t.city
from Players p 
inner join
Teams t on
p.team_id = t.team_id;

select * from PlayerTeamView;
-- create a view HighScoringPlayers (Total_goals>2)
-- table(player_name,Total_goals)
create view HighScoringPlayers as
select p.player_name,sum(m.goals_scored) as Total_goals
from Players p 
inner join
MatchStats m 
on p.player_id = m.player_id
group by p.player_name
order by Total_goals desc;

select * from HighScoringPlayers
where Total_goals>2;

/*
Create a view named PlayerAssistsView that shows each player's 
name, their team name, and the total number of assists they 
have made across all matches. Then write a query to select all 
players from this view who have more than 1 total assist.

Create a view named TeamMatchSummaryView that shows each team's 
name along with the total number of matches played and the total 
minutes played by all its players combined (joining Teams, 
Players, and MatchStats). Then write a query to select only the 
teams from this view where total minutes played is greater 
than 250.

 Create a view named ForwardScorersView that shows the player name,
 team name, and total goals scored, but only for players whose 
 position is 'Forward'. Then write a query to select from this 
 view the player with the highest total goals.

*/
#drop view PlayerAssistsView;

#Q1
CREATE VIEW PlayerAssistsView AS
SELECT p.player_name,t.team_name,SUM(m.Assists) AS Total_Assists
FROM Players p
INNER JOIN Teams t 
ON p.team_id = t.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
GROUP BY p.player_name,t.team_name;



select * from PlayerAssistsView
where Total_Assists>1;

#Q2
CREATE VIEW TeamMatchSummaryView AS
SELECT t.team_name,COUNT(DISTINCT m.stat_id) AS TotalMatchesPlayed,SUM(m.minutes_played) AS TotalMinutesPlayed
FROM Teams t
INNER JOIN Players p 
ON t.team_id = p.team_id
INNER JOIN  MatchStats m 
ON p.player_id = m.player_id
GROUP BY t.team_name;

SELECT *
FROM TeamMatchSummaryView
WHERE TotalMinutesPlayed > 250;

#Q3
CREATE VIEW ForwardScorersView AS
SELECT p.player_name,t.team_name,SUM(m.goals_scored) AS TotalGoals
FROM Players p
INNER JOIN Teams t 
ON p.team_id = t.team_id
INNER JOIN MatchStats m 
ON p.player_id = m.player_id
WHERE p.position = 'Forward'
GROUP BY p.Player_name,t.team_name;

SELECT *
FROM ForwardScorersView
ORDER BY TotalGoals DESC;


# drop view ForwardScorersView;
-- subquery in where clause
-- find players who play for 'Mumbai Strikers'

select player_name,position 
from Players
where team_id = (select team_id  from teams where team_name = 'Mumbai Strikers');
  
-- subquery in (multiple condition)
-- Find Players who belong to teams from Delhi or Mumbai

select player_name,team_id
from Players
where team_id in
(select team_id from Teams where city in ('Delhi' ,' Mumbai'));
/*CTEs (Common Table Expressions)
A CTE is a named temporary result set, 
defined using WITH, that you can reference 
later in the same query. It's like a subquery
but more readable, especially when reused or chained.*/

# Basic CTE
WITH TeamGoals AS (
    SELECT p.team_id, SUM(m.goals_scored) AS total_goals
    FROM Players p
    INNER JOIN MatchStats m ON p.player_id = m.player_id
    GROUP BY p.team_id
)
SELECT Teams.team_name, tg.total_goals
FROM TeamGoals tg
INNER JOIN Teams ON tg.team_id = Teams.team_id
WHERE tg.total_goals > 2;

-- CTE WITH JOINS TO EXPLAIN EACH PLAYER,S CONTRIBUTION
WITH PlayerContribution AS(
select p.player_id,p.player_name,p.team_id,
sum(m.goals_scored) as goals,
sum(m.assists) as assists
from Players p 
inner join MatchStats m on p.player_id = m.player_id
group by p.player_id,p.player_name,p.team_id
)
select pc.player_name,t.team_name,pc.goals,pc.assists
from PlayerContribution pc
inner join Teams t on pc.team_id = t.team_id
where pc.goals + pc.assists >3;

/* 
Questions on Subqueries and CTEs for data table players,matches and teams.

1- Find all players who belong to the team 'Chennai Chargers'.
2- Find the details of the team where player 'Ravi Kumar' plays.
3- Find all match records of the player who wears jersey number 9.
4- Find the team founded in the year 2003.
5- Find all players who belong to teams based in 'Delhi' or 'Mumbai'.
6- Find all match records of players whose position is 'Forward'.
7- Find all teams that have at least one player with jersey number greater than 10.
8- Find all players who have played a match with more than 85 minutes.

Questions for CTE

1- Using a CTE, find the total goals scored by each player.
2- Using a CTE, find players whose total assists are greater than 1.
3- Using a CTE, find the total number of matches played by each player.
4- Using a CTE, find the average minutes played by each player.
5- Using a CTE, find each player's name, team name, and total goals scored.
6- Using a CTE, find each team's name along with its total assists, joining Teams and Players.
7- Using a CTE, find each player's name, position, and total contribution (goals + assists), joined with their team name.
*/

create database Joins_Questions;
use Joins_Questions;

# Questions on Subqueries and CTEs for data table players,matches and teams.

#Q1
SELECT player_name
FROM Players
WHERE team_id = (
    SELECT team_id FROM Teams WHERE team_name = 'Chennai Chargers'
);
#Q2
SELECT *
FROM Teams
WHERE team_id = (
    SELECT team_id FROM Players WHERE player_name = 'Ravi Kumar'
);
#Q3
SELECT *
FROM MatchStats
WHERE player_id = (
    SELECT player_id FROM Players WHERE jersey_number = 9
);
#Q4
SELECT *
FROM Teams
WHERE founded_year = 2003;
#Q5
SELECT player_name
FROM Players
WHERE team_id IN (
    SELECT team_id FROM Teams WHERE city IN ('Delhi','Mumbai')
);
#Q6
SELECT *
FROM MatchStats
WHERE player_id IN (
    SELECT player_id FROM Players WHERE position = 'Forward'
);
#Q7
SELECT DISTINCT team_name
FROM Teams
WHERE team_id IN (
    SELECT team_id FROM Players WHERE jersey_number > 10
);
#Q8
SELECT DISTINCT p.player_name
FROM Players p
WHERE p.player_id IN (
    SELECT player_id FROM MatchStats WHERE minutes_played > 85
);

#Questions for CTE

#Q1
WITH PlayerGoals AS (
    SELECT player_id, SUM(goals_scored) AS total_goals
    FROM MatchStats
    GROUP BY player_id
)
SELECT p.player_name, pg.total_goals
FROM PlayerGoals pg
JOIN Players p ON pg.player_id = p.player_id;

#Q2
WITH PlayerAssists AS (
    SELECT player_id, SUM(assists) AS total_assists
    FROM MatchStats
    GROUP BY player_id
)
SELECT p.player_name, pa.total_assists
FROM PlayerAssists pa
JOIN Players p ON pa.player_id = p.player_id
WHERE pa.total_assists > 1;

#Q3
WITH PlayerMatches AS (
    SELECT player_id, COUNT(DISTINCT stat_id) AS matches_played
    FROM MatchStats
    GROUP BY player_id
)
SELECT p.player_name, pm.matches_played
FROM PlayerMatches pm
JOIN Players p ON pm.player_id = p.player_id;

#Q4
WITH AvgMinutes AS (
    SELECT player_id, AVG(minutes_played) AS avg_minutes
    FROM MatchStats
    GROUP BY player_id
)
SELECT p.player_name, am.avg_minutes
FROM AvgMinutes am
JOIN Players p ON am.player_id = p.player_id;

#Q5
WITH PlayerGoals AS (
    SELECT player_id, SUM(goals_scored) AS total_goals
    FROM MatchStats
    GROUP BY player_id
)
SELECT p.player_name, t.team_name, pg.total_goals
FROM PlayerGoals pg
JOIN Players p ON pg.player_id = p.player_id
JOIN Teams t ON p.team_id = t.team_id;

#Q6
WITH TeamAssists AS (
    SELECT p.team_id, SUM(m.assists) AS total_assists
    FROM Players p
    JOIN MatchStats m ON p.player_id = m.player_id
    GROUP BY p.team_id
)
SELECT t.team_name, ta.total_assists
FROM TeamAssists ta
JOIN Teams t ON ta.team_id = t.team_id;

#Q7
WITH PlayerContribution AS (
    SELECT p.player_id, p.player_name, p.position, p.team_id,
           SUM(m.goals_scored) AS goals,
           SUM(m.assists) AS assists
    FROM Players p
    JOIN MatchStats m ON p.player_id = m.player_id
    GROUP BY p.player_id, p.player_name, p.position, p.team_id
)
SELECT pc.player_name, pc.position, t.team_name,
       (pc.goals + pc.assists) AS total_contribution
FROM PlayerContribution pc
JOIN Teams t ON pc.team_id = t.team_id;



