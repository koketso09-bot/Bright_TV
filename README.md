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

---

## Insights📊

1. Sports Dominates Viewership: Sports content accounts for 821.3 of 1,523 total watch hours (53.9%), making it by far the most-watched genre. Music (385.4 hrs, 25.3%) and Animations (143.5 hrs, 9.4%) follow, while News (67.8 hrs, 4.4%) and Soapies (105.0 hrs, 6.9%) attract comparatively minimal engagement. This indicates BrightTV's audience is primarily sports-driven, and content investment should prioritize live sporting events and sports-related programming.
2. Saturday and Wednesday Are Peak Viewing Days: Saturday records the highest watch hours (299.1 hrs, 19.6% of total), followed by Friday (249.5 hrs) and Wednesday (234.6 hrs). Sunday (189.8 hrs) and Monday (117.6 hrs) are the lowest. Weekend viewership is consistently stronger, suggesting advertising spend and premium content releases should be concentrated on Saturdays and Fridays.
3. Afternoon and Mid-day Dominate Time-of-Day Viewing: The Afternoon slot (531.98 hrs, 34.9%) and Mid-day slot (415.70 hrs, 27.3%) together account for 62.2% of all viewership. Prime Time (256.56 hrs, 16.8%) and Breakfast (175.64 hrs, 11.5%) are secondary, while Overnight viewing is minimal (143.12 hrs, 9.4%). This pattern suggests the audience skews toward daytime viewing, possibly indicating retired, unemployed, or shift-working viewers, or that sports events air during afternoon hours.
4. Male Viewers Dominate; Gauteng Leads Geographically: Male viewers account for 1,348.2 watch hours (88.5%) versus 138.6 hours (9.1%) for females and 36.2 hours (2.4%) unknown. Geographically, Gauteng (553.6 hrs, 36.3%) and Western Cape (300.3 hrs, 19.7%) are the top two provinces, together representing 56% of total viewership. KwaZulu-Natal (158.2 hrs), Mpumalanga (130.7 hrs), and Eastern Cape (115.7 hrs) follow. This indicates a male-skewed, urban-centric audience concentrated in South Africa's economic hubs.
5. Top 5 Channels Drive 60% of Viewership; Supersport Live Events Leads: The top five channels—Supersport Live Events (1,662 users), ICC Cricket World Cup 2011 (1,465 users), Channel O (1,050 users), Trace TV (952 users), and SuperSport Blitz (896 users)—account for 6,025 of 10,000 user records (60.3%). Supersport Live Events and ICC Cricket World Cup 2011 alone represent 31.3% of all channel engagements. This confirms that live sports and music channels are the core drivers of platform engagement, and partnerships with sports rights holders are critical to viewer retention.


## Methodology & Conversion Notes🛠️

· UTC to SAST Conversion: Raw timestamps (e.g., 18:09:00 UTC) were shifted +2 hours to align time_of_day and Day_Name correctly for South African local viewing habits.
· Aggregation: Pivot tables in Watch_hours Categories and Viewerships sheets were cross-referenced against raw session records in Data.
· Zero-Duration Sessions: Sessions with Watch_hours = 0 (e.g., channel tune-ins or transmission breaks) were retained for user-count metrics but excluded from consumption averages.

