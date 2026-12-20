WITH CTE AS

(
    SELECT COALESCE(UserID0,userID4) AS userID, ----I am combining to userid columns in User_profile.

-----Date function
RecordDate2,
DAYNAME(RecordDate2) AS Day_Name,
DAYOFWEEK(RecordDate2) AS DayofWeek,
MONTHNAME(RecordDate2) AS MonthName,
DATE_FORMAT(TO_DATE(RecordDate2), 'yyyy:MM') AS Month_id,
DATE_FORMAT(RecordDate2, 'HH:mm:ss') AS TIME,
TO_DATE(RecordDate2) AS Actual_Date,
YEAR(RecordDate2) AS Year,
Channel2,

----Categorizing time of day
CASE
WHEN TIME >= '22:00:00' OR TIME <= '05:59:59' THEN 'Overnight'
WHEN TIME BETWEEN '06:00:00' AND '08:59:59' THEN 'Breakfast_time'
WHEN TIME BETWEEN '09:00:00' AND '12:59:59' THEN 'Mid-day'
WHEN TIME BETWEEN '13:00:00' AND '18:00:00' THEN 'Afternoon'
WHEN TIME BETWEEN '18:00:00' AND '21:59:59' THEN 'Prime_time'
END AS time_of_day,

---Categorizing days
CASE 
WHEN DAYNAME(TO_DATE(RecordDate2)) IN ('Sat','Sun') THEN 'Weekend'
ELSE 'Weekday'
END AS day_classification,

---Categorizing duration
CASE
WHEN CAST(DATE_FORMAT(`Duration 2`, 'HH:mm:ss') AS INTERVAL HOUR TO SECOND) < INTERVAL '0:10:00' HOUR TO SECOND THEN 'short duration'
WHEN CAST(DATE_FORMAT(`Duration 2`, 'HH:mm:ss') AS INTERVAL HOUR TO SECOND) BETWEEN INTERVAL '0:10:00' HOUR TO SECOND AND INTERVAL '0:29:59' HOUR TO SECOND THEN 'medium duration'
WHEN CAST(DATE_FORMAT(`Duration 2`, 'HH:mm:ss') AS INTERVAL HOUR TO SECOND)BETWEEN INTERVAL '0:30:00' HOUR TO SECOND AND INTERVAL '0:59:59' HOUR TO SECOND THEN 'long duration'
ELSE 'extra long duration'
END AS duration_period,

--Formating Duration2 to hours
CASE
WHEN `Duration 2` IS NULL THEN 0
ELSE (HOUR(`Duration 2`) + MINUTE(`Duration 2`)/ 60 + SECOND(`Duration 2`) / 3600)
END AS Watch_hours,

--Formating Duration2 to minutes
CASE
WHEN `Duration 2` IS NULL THEN 0
ELSE (HOUR(`Duration 2`) * 60) + MINUTE(`Duration 2`) + SECOND(`Duration 2`) / 60
END AS Watch_Minutes,

---Categorizing channels
CASE
WHEN Channel2 IN ('Trace TV','Channel O','MK') THEN 'Music'
WHEN Channel2 IN ('ICC Cricket World Cup 2011', 'Supersport Live Events', 'SuperSport Live Events', 'SuperSport Blitz', 'DStv Events 1', 'Live on SuperSport') THEN 'Sports'
WHEN Channel2 IN ('SawSee', 'Sawsee', 'E! Entertainment', 'Break in transmission', 'Africa Magic', 'kykNET', 'Vuzu', 'M-Net') THEN 'Soapies'
WHEN Channel2 = 'CNN' THEN 'News'
WHEN Channel2 IN ('Boomerang', 'Cartoon Network', 'Wimbledon') THEN 'Animations'
ELSE 'Other'
END AS Channel_category
FROM brightie.podcasts.viewership),

----Moving to USer_profile dataset
CTE_2 AS

(
SELECT UserID,
 Surname, Name, Province,
 
 ----Scanning Race column and replacing blanks
CASE
    WHEN Race = ' ' THEN 'Unknown'
    WHEN Race = 'None' THEN 'Unknown'
    WHEN Race IS NULL THEN 'Unknown'
    WHEN Race = 'black' THEN 'african'
    ELSE Race
    END AS Race,

 ----Scanning gender column and replacing blanks
 CASE 
     WHEN Gender = ' ' THEN 'Unknown'
     WHEN Gender = 'None' THEN 'Unknown'
     WHEN GEnder IS NULL THEN 'Unknown'
     ELSE Gender
     END AS Sex,
     
 ----Scanning age column and replacing blanks
 CASE 
     WHEN age  BETWEEN 0 AND 4 THEN 'infant & toddler'
     WHEN age  BETWEEN 5 AND 12 THEN 'child'
     WHEN age  BETWEEN 13 AND 17 THEN 'teenager'
     WHEN age  BETWEEN 18 AND 24 THEN 'young_adult'
     WHEN age  BETWEEN 25 AND 55 THEN 'adult'
     WHEN age  BETWEEN 55 AND 64 THEN 'senior'
     WHEN age  BETWEEN 65 AND 75 THEN 'elderly'
     WHEN age > 75 THEN 'old_age'
     ELSE 'Unknown'
     END AS age_group
FROM brightie.podcasts.user_profiles
)


SELECT CTE.*, CTE_2.* EXCEPT (UserID)
FROM CTE
LEFT JOIN CTE_2
ON CTE.userID = CTE_2.UserID;
