USE LibraryDB;
GO

-- Q1
SELECT COUNT(*) AS TotalBooks FROM Books;
GO

-- Q2
SELECT SUM(AvailableCopies) AS TotalAvailableCopies FROM Books;
GO

-- Q3
SELECT MAX(Price) AS HighestPrice FROM Books;
GO

-- Q4
SELECT MIN(Price) AS LowestPrice FROM Books;
GO

-- Q5
SELECT AVG(Price) AS AveragePrice FROM Books;
GO

-- Q6
SELECT SUM(FineAmount) AS TotalFines FROM Borrowings;
GO

-- Q7
SELECT City, COUNT(*) AS MemberCount
FROM Members GROUP BY City;
GO

-- Q8
SELECT Category, COUNT(*) AS BookCount
FROM Books GROUP BY Category;
GO

-- Q9
SELECT Category, AVG(Price) AS AveragePrice
FROM Books GROUP BY Category;
GO

-- Q10
SELECT A.AuthorName, COUNT(B.BookId) AS BookCount
FROM Authors AS A
LEFT JOIN Books AS B ON A.AuthorId = B.AuthorId
GROUP BY A.AuthorId, A.AuthorName;
GO

-- Q11
SELECT M.MemberName, COUNT(BR.BorrowId) AS BorrowingCount
FROM Members AS M
LEFT JOIN Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;
GO

-- Q12
SELECT M.MemberName, COUNT(BR.BorrowId) AS BorrowingCount
FROM Members AS M
INNER JOIN Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(BR.BorrowId) > 1;
GO

-- Q13
SELECT Category, COUNT(*) AS BookCount
FROM Books GROUP BY Category
HAVING COUNT(*) > 2;
GO

-- Q14
SELECT M.MemberName, SUM(BR.FineAmount) AS TotalFine
FROM Members AS M
INNER JOIN Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;
GO

-- Q15
SELECT B.BookTitle, COUNT(BR.BorrowId) AS BorrowingCount
FROM Books AS B
LEFT JOIN Borrowings AS BR ON B.BookId = BR.BookId
GROUP BY B.BookId, B.BookTitle
HAVING COUNT(BR.BorrowId) = (
    SELECT MAX(BookBorrowCount)
    FROM (
        SELECT COUNT(*) AS BookBorrowCount
        FROM Borrowings GROUP BY BookId
    ) AS BookCounts
);
GO

-- Q16
SELECT SUM(Price * AvailableCopies) AS TotalInventoryValue
FROM Books;
GO
