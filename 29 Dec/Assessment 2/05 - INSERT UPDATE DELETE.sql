USE LibraryDB;
GO

-- INSERT
INSERT INTO Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

DECLARE @AuthorId INT = SCOPE_IDENTITY();

INSERT INTO Books (BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('The 5 AM Club', @AuthorId, 'Self Help', 600, 10),
('The Monk Who Sold His Ferrari', @AuthorId, 'Self Help', 450, 8);

INSERT INTO Members (MemberName, Email, City)
VALUES
('Zaid', 'zaid@example.com', 'Hyderabad'),
('Kavya', 'kavya@example.com', 'Bangalore');

DECLARE @ZaidId INT = (SELECT MemberId FROM Members WHERE Email = 'zaid@example.com');
DECLARE @BookId INT = (
    SELECT BookId FROM Books
    WHERE BookTitle = 'The 5 AM Club' AND AuthorId = @AuthorId
);

INSERT INTO Borrowings (MemberId, BookId, BorrowDate, DueDate, ReturnDate)
VALUES (@ZaidId, @BookId, '2026-12-20', '2027-01-03', NULL);
GO

-- UPDATE
UPDATE Books SET Price = 650 WHERE BookTitle = 'Atomic Habits';
GO

UPDATE Books SET Price = Price * 1.10 WHERE Category = 'Programming';
GO

UPDATE Books SET Price = Price * 0.95 WHERE Category = 'Fiction';
GO

UPDATE Members SET City = 'Bangalore' WHERE MemberName = 'Rahul';
GO

UPDATE Members SET IsActive = 0 WHERE MemberName = 'Neha';
GO

UPDATE Books SET AvailableCopies = AvailableCopies + 5 WHERE BookTitle = 'Clean Code';
GO

UPDATE Books SET AvailableCopies = 10 WHERE BookTitle = 'Two States';
GO

UPDATE Books SET AvailableCopies = AvailableCopies - 1
WHERE BookTitle = 'The 5 AM Club'
  AND AuthorId = (SELECT AuthorId FROM Authors WHERE AuthorName = 'Robin Sharma');
GO

UPDATE Borrowings SET ReturnDate = '2026-01-25' WHERE BorrowId = 3;
GO

UPDATE Borrowings
SET FineAmount = DATEDIFF(DAY, DueDate, ReturnDate) * 10
WHERE BorrowId = 3 AND ReturnDate > DueDate;
GO

-- DELETE
DELETE FROM Members WHERE Email = 'kavya@example.com';
GO

DELETE FROM Members
WHERE IsActive = 0
  AND NOT EXISTS (
      SELECT 1 FROM Borrowings
      WHERE Borrowings.MemberId = Members.MemberId
  );
GO

DELETE FROM Books WHERE BookTitle = 'The Pilgrimage';
GO

DELETE FROM Authors
WHERE NOT EXISTS (
    SELECT 1 FROM Books
    WHERE Books.AuthorId = Authors.AuthorId
);
GO

DELETE FROM Borrowings WHERE ReturnDate < '2026-02-01';
GO

-- This is expected to fail because Robin Sharma still has books.
-- Run this statement separately to see the foreign key error.
DELETE FROM Authors WHERE AuthorName = 'Robin Sharma';
GO
