USE LibraryDB;
GO

-- Q1
SELECT * FROM Authors;
GO

-- Q2
SELECT BookTitle, Price FROM Books;
GO

-- Q3
SELECT * FROM Books WHERE Category = 'Fiction';
GO

-- Q4
SELECT * FROM Books WHERE Price > 500;
GO

-- Q5
SELECT * FROM Books WHERE Price BETWEEN 300 AND 700;
GO

-- Q6
SELECT * FROM Members WHERE City = 'Hyderabad';
GO

-- Q7
SELECT * FROM Members WHERE City IN ('Hyderabad', 'Chennai');
GO

-- Q8
SELECT * FROM Members WHERE MemberName LIKE 'A%';
GO

-- Q9
SELECT * FROM Books WHERE BookTitle LIKE '%Clean%';
GO

-- Q10
SELECT * FROM Books WHERE AvailableCopies < 5;
GO

-- Q11
SELECT * FROM Books WHERE AvailableCopies = 0;
GO

-- Q12
SELECT TOP 5 * FROM Books ORDER BY Price DESC;
GO

-- Q13
SELECT DISTINCT Category FROM Books;
GO

-- Q14
SELECT * FROM Books ORDER BY Price DESC;
GO

-- Q15
SELECT * FROM Members WHERE JoiningDate > '2025-06-01';
GO

-- Q16
SELECT * FROM Borrowings WHERE ReturnDate IS NULL;
GO

-- Q17
SELECT * FROM Borrowings WHERE FineAmount > 0;
GO

-- Q18
SELECT B.BookTitle, BR.BorrowDate
FROM Borrowings AS BR
INNER JOIN Books AS B ON BR.BookId = B.BookId
WHERE BR.BorrowDate >= '2026-02-01'
  AND BR.BorrowDate < '2026-03-01';
GO
