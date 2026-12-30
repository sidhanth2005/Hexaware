USE StudentMarksLab;
GO

-- 1. Display all students, highest marks first
SELECT *
FROM dbo.Students
ORDER BY Marks DESC;
GO

-- 2. Show students who scored at least 85
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks >= 85;
GO

-- 3. Join students and courses

-- 3.1 Display student name, course name and marks
SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId;
GO

-- 3.2 Show only students enrolled in Python
SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';
GO

-- 3.3 Students who scored 90 or higher with their course names
SELECT S.StudentName, S.Marks, C.CourseName
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId
WHERE S.Marks >= 90;
GO

-- 3.4 Show every course, including courses with no students
SELECT C.CourseId, C.CourseName, S.StudentId, S.StudentName, S.Marks
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId;
GO

-- 3.5 Find courses that have no students
SELECT C.CourseId, C.CourseName
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;
GO

-- 3.6 Count students in each course, including courses with zero students
SELECT C.CourseName, COUNT(S.StudentId) AS StudentCount
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName
ORDER BY C.CourseId;
GO

-- Expected student counts:
-- SQL = 6, Python = 4, Java = 2, Angular = 0


-- 4. Subqueries

-- 4.1 Find the student or students with the highest marks
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MAX(Marks) FROM dbo.Students);
GO

-- 4.2 Find the student or students with the lowest marks
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MIN(Marks) FROM dbo.Students);
GO

-- 4.3 Find students whose marks are above the class average
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks > (SELECT AVG(CAST(Marks AS DECIMAL(10,2))) FROM dbo.Students)
ORDER BY Marks DESC;
GO

-- 4.4 Find the CourseId for Java and list the students in that course
SELECT StudentName, Marks
FROM dbo.Students
WHERE CourseId = (
    SELECT CourseId
    FROM dbo.Courses
    WHERE CourseName = 'Java'
);
GO

-- 4.5 Find the second-highest distinct mark
SELECT MAX(Marks) AS SecondHighestMark
FROM dbo.Students
WHERE Marks < (SELECT MAX(Marks) FROM dbo.Students);
GO


-- 5. Rank the six SQL students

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

-- SQL ranking from the marks shown in the assessment:
-- Asha  : 95, RowNum 1, Rank 1, DenseRank 1
-- Bilal : 90, RowNum 2, Rank 2, DenseRank 2
-- Diya  : 90, RowNum 3, Rank 2, DenseRank 2
-- Kabir : 80, RowNum 4, Rank 4, DenseRank 3
-- Meera : 80, RowNum 5, Rank 4, DenseRank 3
-- Ravi  : 75, RowNum 6, Rank 6, DenseRank 4

-- Kabir's RANK is 4 because the two students with 90 marks occupy
-- ranks 2 and 3. DENSE_RANK is 3 because it does not skip rank numbers.

-- 5.1 Find Python students who share a rank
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


-- 6. Create a clustered index and compare scan and seek

-- Run this statement once. If the index already exists, do not run it again.
CREATE UNIQUE CLUSTERED INDEX IX_StudentId
ON dbo.Students(StudentId);
GO

-- In SSMS, press Ctrl+M to include the actual execution plan.
-- Both queries should return Kabir with 80 marks (StudentId = 4).

SELECT *
FROM dbo.Students WITH (FORCESCAN)
WHERE StudentId = 4;

SELECT *
FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;
GO

-- Execution plan notes:
-- FORCESCAN forces a scan of the table/index.
-- FORCESEEK forces an index seek using the StudentId index.
-- Both return one row. FORCESEEK should read fewer rows for this lookup.
-- Record the exact Actual Rows Read values shown in your own execution plan.
