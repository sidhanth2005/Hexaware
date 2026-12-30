USE LibraryDB;
GO

-- INNER JOIN
-- Q1
SELECT B.BookTitle, A.AuthorName
FROM Books AS B INNER JOIN Authors AS A ON B.AuthorId = A.AuthorId;
GO

-- Q2
SELECT B.BookTitle, A.AuthorName, A.Country
FROM Books AS B INNER JOIN Authors AS A ON B.AuthorId = A.AuthorId;
GO

-- Q3
SELECT M.MemberName, B.BookTitle
FROM Borrowings AS BR
INNER JOIN Members AS M ON BR.MemberId = M.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId;
GO

-- Q4
SELECT M.MemberName, B.BookTitle, BR.BorrowDate
FROM Borrowings AS BR
INNER JOIN Members AS M ON BR.MemberId = M.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId;
GO

-- Q5
SELECT M.MemberName, B.BookTitle, BR.FineAmount
FROM Borrowings AS BR
INNER JOIN Members AS M ON BR.MemberId = M.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId
WHERE BR.FineAmount > 0;
GO

-- Q6
SELECT M.MemberName, B.BookTitle
FROM Borrowings AS BR
INNER JOIN Members AS M ON BR.MemberId = M.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId
WHERE M.City = 'Hyderabad';
GO

-- Q7
SELECT M.MemberName, B.BookTitle
FROM Borrowings AS BR
INNER JOIN Members AS M ON BR.MemberId = M.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId
WHERE B.Category = 'Programming';
GO

-- Q8
SELECT M.MemberName, B.BookTitle, A.AuthorName, BR.BorrowDate
FROM Borrowings AS BR
INNER JOIN Members AS M ON BR.MemberId = M.MemberId
INNER JOIN Books AS B ON BR.BookId = B.BookId
INNER JOIN Authors AS A ON B.AuthorId = A.AuthorId;
GO

-- LEFT JOIN
-- Q9
SELECT M.MemberName, BR.BorrowId, B.BookTitle, BR.BorrowDate
FROM Members AS M
LEFT JOIN Borrowings AS BR ON M.MemberId = BR.MemberId
LEFT JOIN Books AS B ON BR.BookId = B.BookId;
GO

-- Q10
SELECT M.MemberId, M.MemberName
FROM Members AS M
LEFT JOIN Borrowings AS BR ON M.MemberId = BR.MemberId
WHERE BR.BorrowId IS NULL;
GO

-- Q11
SELECT B.BookTitle, BR.BorrowId, BR.MemberId, BR.BorrowDate
FROM Books AS B
LEFT JOIN Borrowings AS BR ON B.BookId = BR.BookId;
GO

-- Q12
SELECT B.BookId, B.BookTitle
FROM Books AS B
LEFT JOIN Borrowings AS BR ON B.BookId = BR.BookId
WHERE BR.BorrowId IS NULL;
GO

-- Q13
SELECT A.AuthorId, A.AuthorName
FROM Authors AS A
LEFT JOIN Books AS B ON A.AuthorId = B.AuthorId
WHERE B.BookId IS NULL;
GO

-- RIGHT JOIN
-- Q14
SELECT A.AuthorName, B.BookTitle
FROM Books AS B
RIGHT JOIN Authors AS A ON B.AuthorId = A.AuthorId;
GO

-- Q15
SELECT M.MemberName, BR.BorrowId, BR.BorrowDate
FROM Borrowings AS BR
RIGHT JOIN Members AS M ON BR.MemberId = M.MemberId;
GO

-- FULL OUTER JOIN
-- Q16
SELECT A.AuthorName, B.BookTitle
FROM Authors AS A
FULL OUTER JOIN Books AS B ON A.AuthorId = B.AuthorId;
GO

-- Q17
SELECT A.AuthorName, B.BookTitle
FROM Authors AS A
FULL OUTER JOIN Books AS B ON A.AuthorId = B.AuthorId
WHERE A.AuthorId IS NULL OR B.BookId IS NULL;
GO

-- SELF JOIN
-- Q18
SELECT M1.MemberName AS Member1, M2.MemberName AS Member2, M1.City
FROM Members AS M1
INNER JOIN Members AS M2
    ON M1.City = M2.City AND M1.MemberId < M2.MemberId;
GO

-- Q19
SELECT B1.BookTitle AS Book1, B2.BookTitle AS Book2, B1.AuthorId
FROM Books AS B1
INNER JOIN Books AS B2
    ON B1.AuthorId = B2.AuthorId AND B1.BookId < B2.BookId;
GO

-- CROSS JOIN
-- Q20
SELECT M.MemberName, B.BookTitle
FROM Members AS M CROSS JOIN Books AS B;
GO
