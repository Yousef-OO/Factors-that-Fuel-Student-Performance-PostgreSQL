-- Question 1: Do more study hours and extracurricular activities lead to better scores?
-- Analyze how studying more than 10 hours per week, while also participating in extracurricular activities, impacts exam performance.
-- The output should include two columns: hours_studied, and avg_exam_score. sort the results by hours_studied in descending order.


-- Answer

SELECT
	hours_studied,
	AVG(exam_score) AS avg_exam_score
FROM student_performance
WHERE extracurricular_activities = 'Yes' AND hours_studied > 10
GROUP BY hours_studied
ORDER BY hours_studied DESC;

------------------------------------------------------------------------------------

-- Question 2: Is there a spot for study hours? 
-- Explore how different ranges of study hours impact exam performance by calculating the average exam score for each study range.
-- Categorize students into four groups based on hours studied per week: 1-5 hours, 6-10 hours, 11-15 hours, and 16+ hours.
-- The output should contain two columns: hours_studied_range, and avg_exam_score. sort them by avg_exam_score in descending order.


-- Answer

SELECT
	CASE
		WHEN hours_studied <= 5 THEN '1-5 hours'
		WHEN hours_studied <= 10 THEN '6-10 hours'
		WHEN hours_studied <= 15 THEN '11-15 hours'
		ELSE '16+ hours'
	END AS hours_studied_range,
	AVG(exam_score) AS avg_exam_score
FROM student_performance
GROUP BY hours_studied_range
ORDER BY avg_exam_score DESC;

------------------------------------------------------------------------------------

-- Question 3: A teacher wants to show their students their relative rank in the class, without revealing their exam scores to each other.
-- Assign ranks based on exam_score, ensuring that students with the same exam score share the same rank and no ranks are skipped.
-- Return the columns attendance, hours_studied, sleep_hours, tutoring_sessions, and exam_rank. The students with the highest exam score
-- should be at the top of the results, so order your query by exam_rank in ascending order. Limit your query to 30 students.


-- Answer

SELECT
	attendance,
	hours_studied,
	sleep_hours,
	tutoring_sessions,
	DENSE_RANK() OVER(ORDER BY exam_score DESC) AS exam_rank
FROM student_performance
ORDER BY exam_rank
LIMIT 30;

