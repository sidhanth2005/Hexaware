USE LibraryDB;
GO

SELECT COUNT(*) AS TotalAuthors FROM Authors;
SELECT COUNT(*) AS TotalBooks FROM Books;
SELECT COUNT(*) AS TotalMembers FROM Members;
SELECT COUNT(*) AS TotalBorrowings FROM Borrowings;

SELECT COUNT(*) AS UnreturnedBooks
FROM Borrowings
WHERE ReturnDate IS NULL;

SELECT COUNT(*) AS MembersWhoNeverBorrowed
FROM Members AS M
WHERE NOT EXISTS (
    SELECT 1 FROM Borrowings AS BR
    WHERE BR.MemberId = M.MemberId
);

SELECT COUNT(*) AS BooksNeverBorrowed
FROM Books AS B
WHERE NOT EXISTS (
    SELECT 1 FROM Borrowings AS BR
    WHERE BR.BookId = B.BookId
);

SELECT COUNT(*) AS AuthorsWithNoBooks
FROM Authors AS A
WHERE NOT EXISTS (
    SELECT 1 FROM Books AS B
    WHERE B.AuthorId = A.AuthorId
);

SELECT SUM(FineAmount) AS TotalFines
FROM Borrowings;

SELECT COUNT(*) AS MemberBookCombinations
FROM Members CROSS JOIN Books;

SELECT COUNT(DISTINCT Category) AS TotalCategories
FROM Books;
GO

-- Expected results: 8 authors, 12 books, 10 members, 15 borrowings,
-- 5 unreturned, 2 members never borrowed, 2 books never borrowed,
-- 1 author with no books, total fines 180, 120 combinations and 6 categories.
