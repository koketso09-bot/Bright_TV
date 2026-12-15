# BrightTV Viewership Analytics Case Study

## Project Overview📌

This repository contains the exploratory data analysis (EDA), KPIs, and strategic insights derived from the BrightTV dataset. The objective of this analysis is to support BrightTV’s CEO and the Customer Value Management (CVM) team in growing the company's subscription base for the current financial year.

The analysis addresses four core business questions:

1. Insights on user and usage trends.
2. Factors influencing consumption.
3. Content recommendations to increase consumption on low-engagement days.
4. Initiatives to further grow the user base.

---

## Dataset Description & Notes 📂 

The dataset contains user profiles and viewer transaction logs (split per session).

Critical Data Notes:

· Timezone: Dates and times in the raw dataset are supplied in UTC and must be converted to South African Standard Time (SAST / UTC+2) for accurate time-of-day classification.
· Granularity: Consumption is split per session (1 record per session per subscriber).
· Total Base in Sample: 10,000 unique userIDs.
· Total Watch Time Analyzed: 37.30 hours (representing aggregated sample watch hours / 2,238 watch minutes).

### Data Dictionary (Key Fields)

Column Description
userID Unique identifier for the BrightTV subscriber.
RecordDate2 / Actual_Date Timestamp and date of the viewing session (UTC -> SAST).
Day_Name / DayofWeek Day of the week (Sun–Sat).
time_of_day Categorized as Breakfast_time, Mid-day, Afternoon, Prime_time, Overnight.
day_classification Weekday vs. Weekend.
duration_period Session length bucket (short, medium, long, extra long).
Watch_hours / Watch_Minutes Viewing duration for the session.
Channel2 / Channel_category Specific channel and genre (Sports, Music, Animations, News, Soapies).
Province Subscriber location (9 SA provinces + None/Unknown).
Race, Sex, age_group Demographic attributes (african, coloured, indian_asian, white, other, Unknown; male/female; infant & toddler, child, teenager, young_adult, adult, senior, old_age).

---

## Key Performance Indicators (KPIs)📊

KPI Metric Value / Finding Business Interpretation
Total Registered Users (Sample) 10,000 Total user profiles in dataset.
Total Watch Hours 37.30 hrs (2,238 mins) Aggregate consumption volume across sessions.
Top Province by Users Gauteng (3,654 users / 36.5%) Core market concentration; followed by Western Cape (1,845) and KZN (1,001).
Province with Missing Data None (263 users) Data quality gap (~2.6% of users lack province attribution).
Top Province by Watch Time Gauteng (11.01 hrs) Followed by KZN (7.72 hrs) and Western Cape (7.03 hrs).
Gender Split (Consumption) Male: 32.14 hrs (86.2%)   Female: 5.16 hrs (13.8%) Heavy male skew in viewing duration.
Gender Split (Demographic base) Predominantly male across all provinces Female viewership is highest in Eastern Cape (2.99 hrs) and KZN (1.36 hrs), but near-zero in Gauteng/WC/NW.
Top Content Category Sports (15.62 hrs / 41.9%) Followed by Music (13.61 hrs / 36.5%).
Lowest Content Category News (2.40 hrs) & Soapies (2.42 hrs) Each represents ~6.4%–6.5% of watch time.
Top Channel Supersport Live Events (1,662 users) Followed by ICC Cricket World Cup 2011 (1,465) and Channel O (1,050).
Peak Viewing Day Saturday (7.28 hrs) Followed by Thursday (5.95 hrs) and Sunday (5.62 hrs).
Lowest Viewing Day Monday (3.62 hrs) Followed by Wednesday (4.42 hrs) and Friday (4.97 hrs).
Peak Time of Day Mid-day (13.80 hrs / 37.0%) Followed by Afternoon (10.61 hrs / 28.4%).
Lowest Time of Day Breakfast_time (2.85 hrs / 7.6%) Followed by Overnight (3.99 hrs).
Top Age Group Senior (19.59 hrs / 52.5%) Followed by teenager (16.91 hrs / 45.3%). old_age and young_adult under-index in total hours.
Top Race by Watch Time African (18.50 hrs / 49.6%) Followed by coloured (7.35 hrs), white (4.88 hrs), indian_asian (4.50 hrs).
Unknown/Demographic Gaps Unknown Race (1.54 hrs), None Surname/Province Indicates onboarding data capture needs improvement.

---

## Insights & Analysis (Mapped to Presentation Topics)🔍 

### 1. User and Usage Trends

· Geographic Concentration: Gauteng dominates both subscriber count (36.5%) and watch hours (29.5%). However, Eastern Cape punches above its weight in watch hours (5.57 hrs) despite having only 690 users—driven largely by female viewers (2.99 hrs, >53% of EC consumption).
· Weekday vs. Weekend Behavior: Consumption peaks on Saturday (7.28 hrs), heavily driven by Mid-day viewing (4.67 hrs on Sat Mid-day alone). Monday is the weakest day (3.62 hrs).
· Dayparting Anomaly: Unlike traditional TV where Prime Time dominates, Mid-day (13.80 hrs) and Afternoon (10.61 hrs) account for 65.4% of total watch time. Prime Time accounts for only 6.04 hrs (16.2%). This suggests BrightTV is heavily used during daytime (potentially by seniors, teenagers, or shift workers).
· Demographic Skew:
  · Age: Seniors (19.59 hrs) and Teenagers (16.91 hrs) are the primary drivers. Seniors consume heavily in Sports (10.49 hrs) and Music (4.75 hrs); Teenagers consume heavily in Music (8.63 hrs) and Sports (4.97 hrs).
  · Gender: 86% of watch hours are male. Female consumption is concentrated in Eastern Cape and KZN.
· Channel Concentration: The Top 5 channels account for 60.25% of user engagement (6,025 counts out of 10,000). Sports channels (Supersport Live Events, ICC Cricket World Cup 2011, SuperSport Blitz) and Music (Channel O, Trace TV) dominate.

### 2. Factors Influencing Consumption

· Time of Day & Day of Week: Mid-day weekend slots (especially Saturday Mid-day) are the strongest consumption drivers. Overnight (especially Thursday overnight at 2.87 hrs) shows a niche spike, potentially live international sports.
· Content Genre: Sports is the single largest driver (41.9%). When live events (e.g., ICC Cricket World Cup, Supersport Live Events) occur during daytime/weekends, they generate "extra long duration" sessions (e.g., 301 mins / 5.02 hrs in single sessions).
· Session Duration & Frequency: Most sessions are classified as short duration, but total watch hours are heavily skewed by a small number of extra long duration sports/music sessions.
· Demographics: Being male, African, and in the Senior or Teenager age group strongly correlates with higher watch hours.
· Data Completeness: Users with Unknown race/province (e.g., infant & toddler profiles with no name/surname) show lower engagement or unassigned viewing, suggesting shared/family accounts or poor profile setup.

### 3. Content Recommendations for Low-Consumption Days

Low-consumption days: Monday (3.62 hrs) and Wednesday (4.42 hrs).

· Target Monday/Wednesday Mid-day & Afternoon: Since Mid-day drives overall volume, schedule daytime Sports replays/magazine shows and Music countdowns on Mondays/Wednesdays between 10:00 and 15:00 SAST.
· Leverage Music & Teen/Senior Preferences:
  · Launch "Senior Music & Retro" blocks on Monday mid-day (Seniors watch 4.75 hrs of Music).
  · Launch "Teen Pop/Urban Music" after school (Wednesday Afternoon) via Channel O and Trace TV (Teenagers watch 8.63 hrs of Music).
· Localized Soapies/News for Women: Monday/Wednesday afternoons in Eastern Cape and KZN should feature targeted Soapies (SawSee, Africa Magic) to grow female engagement.
· Gamified Sports Previews: Create Monday "Matchweek Review" and Wednesday "Mid-week Sports Blitz" to bridge the gap between weekend live events.

### 4. Initiatives to Grow the User Base

· "Sports + Music" Bundle Positioning: Market BrightTV as the ultimate home for Supersport Live Events + Music (Channel O/Trace). Acquire new users via targeted campaigns around major cricket/football tournaments.
· Female & Eastern Cape Expansion: Eastern Cape has high female watch time; replicate this with targeted community/family packages and localized marketing in EC, KZN, and Limpopo.
· Fix Onboarding Data Gaps: Mandate Province, Race, and Date of Birth during sign-up to eliminate the 263 None province users and Unknown demographic records, enabling precise CVM targeting.
· Multi-Profile Household Plans: Since infant & toddler / Unknown profiles exist alongside Seniors and Teenagers, introduce a "Family Profile" onboarding flow that segments viewing by age group to push relevant animations (Cartoon Network, Boomerang) and adult content simultaneously.
· Daytime / Shift-Worker Campaigns: Given the Mid-day dominance and Overnight Thursday spikes, partner with employers/shift workers or promote mobile/tablet viewing for daytime audiences.

---

## Methodology & Conversion Notes🛠️

· UTC to SAST Conversion: Raw timestamps (e.g., 18:09:00 UTC) were shifted +2 hours to align time_of_day and Day_Name correctly for South African local viewing habits.
· Aggregation: Pivot tables in Watch_hours Categories and Viewerships sheets were cross-referenced against raw session records in Data.
· Zero-Duration Sessions: Sessions with Watch_hours = 0 (e.g., channel tune-ins or transmission breaks) were retained for user-count metrics but excluded from consumption averages.

