USE StudentMarksLab;
GO

-- Q1
SELECT *
FROM dbo.Students
ORDER BY Marks DESC;
GO

-- Q2
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks >= 85;
GO

-- Q3.1
SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId;
GO

-- Q3.2
SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';
GO

-- Q3.3
SELECT S.StudentName, S.Marks, C.CourseName
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId
WHERE S.Marks >= 90;
GO

-- Q3.4
SELECT C.CourseId, C.CourseName, S.StudentId, S.StudentName, S.Marks
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId;
GO

-- Q3.5
SELECT C.CourseId, C.CourseName
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;
GO

-- Q3.6
SELECT C.CourseName, COUNT(S.StudentId) AS StudentCount
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName
ORDER BY C.CourseId;
GO

-- Q4.1
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MAX(Marks) FROM dbo.Students);
GO

-- Q4.2
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MIN(Marks) FROM dbo.Students);
GO

-- Q4.3
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks > (SELECT AVG(CAST(Marks AS DECIMAL(10,2))) FROM dbo.Students)
ORDER BY Marks DESC;
GO

-- Q4.4
SELECT StudentName, Marks
FROM dbo.Students
WHERE CourseId = (
    SELECT CourseId
    FROM dbo.Courses
    WHERE CourseName = 'Java'
);
GO

-- Q4.5
SELECT MAX(Marks) AS SecondHighestMark
FROM dbo.Students
WHERE Marks < (SELECT MAX(Marks) FROM dbo.Students);
GO

-- Q5
SELECT
    StudentName,
    Marks,
    ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum,
    RANK() OVER (ORDER BY Marks DESC) AS RankNum,
    DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;
GO

-- SQL course ranking
-- Student   Marks   RowNum   RankNum   DenseRankNum
-- Asha       95       1        1          1
-- Bilal      90       2        2          2
-- Diya       90       3        2          2
-- Kabir      80       4        4          3
-- Meera      80       5        4          3
-- Ravi       75       6        6          4
--
-- Kabir's RANK is 4 and DENSE_RANK is 3 because RANK skips
-- rank numbers after a tie, while DENSE_RANK does not.

-- Q5.1
SELECT
    S.StudentName,
    S.Marks,
    RANK() OVER (ORDER BY S.Marks DESC) AS RankNum
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python'
ORDER BY S.Marks DESC, S.StudentId;
GO

-- Q6
-- Create this index only if it does not already exist.
CREATE UNIQUE CLUSTERED INDEX IX_StudentId
ON dbo.Students(StudentId);
GO

-- Compare the scan and seek in the actual execution plan (Ctrl+M in SSMS).
SELECT *
FROM dbo.Students WITH (FORCESCAN)
WHERE StudentId = 4;

SELECT *
FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;
GO
