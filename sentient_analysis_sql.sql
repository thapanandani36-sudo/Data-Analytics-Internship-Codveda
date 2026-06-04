SELECT current_database();
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
--Q1. How many total posts are there?
SELECT COUNT(*) AS total_posts
FROM sentiment_data;
--Q2. How many unique users are there?
SELECT COUNT(DISTINCT "User") AS unique_users
FROM sentiment_data;
--Q3. How many platforms are present?
SELECT COUNT(DISTINCT "Platform") AS total_platforms
FROM sentiment_data;
--Q4. What are the different sentiments?
SELECT DISTINCT "Sentiment"
FROM sentiment_data;
--Q5. Which platform has the most posts?
SELECT "Platform",
       COUNT(*) AS total_posts
FROM sentiment_data
GROUP BY "Platform"
ORDER BY total_posts DESC;
--Q6. Which platform gets the highest likes?
SELECT "Platform",
       SUM("Likes") AS total_likes
FROM sentiment_data
GROUP BY "Platform"
ORDER BY total_likes DESC;
--Q7. Which platform gets the highest engagement?
SELECT "Platform",
       SUM("Likes" + "Retweets") AS engagement
FROM sentiment_data
GROUP BY "Platform"
ORDER BY engagement DESC;
--Q8. What is the distribution of sentiments?
SELECT "Sentiment",
       COUNT(*) AS total_posts
FROM sentiment_data
GROUP BY "Sentiment"
ORDER BY total_posts DESC;
--Q9. Which sentiment receives the most likes?
SELECT "Sentiment",
       SUM("Likes") AS total_likes
FROM sentiment_data
GROUP BY "Sentiment"
ORDER BY total_likes DESC;
