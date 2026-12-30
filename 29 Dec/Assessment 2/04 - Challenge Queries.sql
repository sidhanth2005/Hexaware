USE LibraryDB;
GO

-- Q1
SELECT MAX(Price) AS SecondHighestPrice
FROM Books
WHERE Price < (SELECT MAX(Price) FROM Books);
GO

-- Q2
SELECT BookTitle, Price
FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books);
GO

-- Q3
SELECT B.BookTitle, B.Category, B.Price
FROM Books AS B
WHERE B.Price = (
    SELECT MAX(B2.Price)
    FROM Books AS B2
    WHERE B2.Category = B.Category
);
GO

-- Q4
SELECT M.MemberName
FROM Members AS M
INNER JOIN Borrowings AS BR ON M.MemberId = BR.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(DISTINCT B.Category) > 1;
GO

-- Q5
SELECT M.MemberName
FROM Members AS M
WHERE EXISTS (
    SELECT 1 FROM Borrowings AS BR
    WHERE BR.MemberId = M.MemberId
)
AND NOT EXISTS (
    SELECT 1 FROM Borrowings AS BR
    WHERE BR.MemberId = M.MemberId AND BR.FineAmount > 0
);
GO

-- Q6
SELECT B.BookTitle, BR.BorrowId, BR.DueDate
FROM Borrowings AS BR
INNER JOIN Books AS B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL
  AND BR.DueDate < '2026-12-29';
GO

-- Q7
SELECT BR.BorrowId, B.BookTitle, BR.DueDate,
       DATEDIFF(DAY, BR.DueDate, '2026-12-29') AS OverdueDays,
       DATEDIFF(DAY, BR.DueDate, '2026-12-29') * 10 AS PendingFine
FROM Borrowings AS BR
INNER JOIN Books AS B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL
  AND BR.DueDate < '2026-12-29';
GO

-- Q8
SELECT A.AuthorName, COUNT(BR.BorrowId) AS BorrowingCount
FROM Authors AS A
INNER JOIN Books AS B ON A.AuthorId = B.AuthorId
INNER JOIN Borrowings AS BR ON B.BookId = BR.BookId
GROUP BY A.AuthorId, A.AuthorName
HAVING COUNT(BR.BorrowId) = (
    SELECT MAX(AuthorBorrowCount)
    FROM (
        SELECT COUNT(BR2.BorrowId) AS AuthorBorrowCount
        FROM Books AS B2
        INNER JOIN Borrowings AS BR2 ON B2.BookId = BR2.BookId
        GROUP BY B2.AuthorId
    ) AS AuthorCounts
);
GO

-- Q9
SELECT TOP 3 M.MemberId, M.MemberName,
       COUNT(BR.BorrowId) AS BorrowingCount
FROM Members AS M
LEFT JOIN Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
ORDER BY COUNT(BR.BorrowId) DESC, M.MemberId;
GO

-- Q10
SELECT M.MemberName, M.City, B.BookTitle, A.AuthorName,
       BR.BorrowDate, BR.DueDate, BR.ReturnDate, BR.FineAmount,
       CASE
           WHEN BR.ReturnDate IS NOT NULL AND BR.ReturnDate <= BR.DueDate THEN 'Returned on Time'
           WHEN BR.ReturnDate IS NOT NULL AND BR.ReturnDate > BR.DueDate THEN 'Returned Late'
           WHEN BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29' THEN 'Overdue'
           ELSE 'Currently Borrowed'
       END AS BorrowStatus
FROM Borrowings AS BR
INNER JOIN Members AS M ON BR.MemberId = M.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId
INNER JOIN Authors AS A ON B.AuthorId = A.AuthorId
ORDER BY BR.BorrowId;
GO
