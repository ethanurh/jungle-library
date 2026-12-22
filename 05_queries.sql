-- Q1: Members who borrowed in each of the past 6 months
SELECT p.FirstName||' '||p.LastName AS MemberName,
       lc.MembershipLevel
FROM Person p JOIN LibraryCard lc ON lc.PersonID = p.PersonID
WHERE 6 = (
    SELECT COUNT(DISTINCT TRUNC(br.IssueDate,'MM'))
    FROM BorrowingRecord br
    WHERE br.BorrowerID = p.PersonID
      AND br.IssueDate >= ADD_MONTHS(TRUNC(SYSDATE,'MM'),-6)
      AND br.IssueDate <  TRUNC(SYSDATE,'MM')
);

-- Q2: Top 3 gold members by different books borrowed in the past year
SELECT * FROM (
    SELECT p.FirstName||' '||p.LastName AS MemberName,
           COUNT(DISTINCT br.BookID) AS DistinctBooks
    FROM Person p
    JOIN LibraryCard lc ON lc.PersonID = p.PersonID
    JOIN BorrowingRecord br ON br.BorrowerID = p.PersonID
    WHERE lc.MembershipLevel = 'Gold'
      AND br.IssueDate >= ADD_MONTHS(SYSDATE,-12)
    GROUP BY p.PersonID, p.FirstName, p.LastName
    ORDER BY DistinctBooks DESC
) WHERE ROWNUM <= 3;

-- Q3: Books borrowed fewer than 3 times, including never
SELECT b.BookID, b.Title, COUNT(br.BorrowID) AS BorrowCount
FROM Book b LEFT JOIN BorrowingRecord br ON br.BookID = b.BookID
GROUP BY b.BookID, b.Title
HAVING COUNT(br.BorrowID) < 3
ORDER BY BorrowCount ASC;

-- Q4: Total borrows per publisher in the past year
SELECT pub.PublisherName, COUNT(br.BorrowID) AS TotalBorrows
FROM Publisher pub
LEFT JOIN Book b ON b.PublisherID = pub.PublisherID
LEFT JOIN BorrowingRecord br
       ON br.BookID = b.BookID
      AND br.IssueDate >= ADD_MONTHS(SYSDATE,-12)
GROUP BY pub.PublisherID, pub.PublisherName
ORDER BY TotalBorrows DESC;

-- Q5: Most borrowed author, including ties
SELECT a.FirstName||' '||a.LastName AS AuthorName,
       COUNT(br.BorrowID) AS TotalBorrows
FROM Author a
JOIN BookAuthor ba ON ba.AuthorID = a.AuthorID
JOIN BorrowingRecord br ON br.BookID = ba.BookID
GROUP BY a.AuthorID, a.FirstName, a.LastName
HAVING COUNT(br.BorrowID) = (
    SELECT MAX(cnt) FROM (
        SELECT COUNT(br2.BorrowID) AS cnt
        FROM Author a2
        JOIN BookAuthor ba2 ON ba2.AuthorID = a2.AuthorID
        JOIN BorrowingRecord br2 ON br2.BookID = ba2.BookID
        GROUP BY a2.AuthorID
    )
);

-- Q6: Employees who are also members and borrowed a book someone else checked out
SELECT DISTINCT p.FirstName||' '||p.LastName AS EmployeeName
FROM Person p
JOIN Employee e ON e.PersonID = p.PersonID
JOIN LibraryCard lc ON lc.PersonID = p.PersonID
WHERE EXISTS (
    SELECT 1 FROM BorrowingRecord br
    WHERE br.BorrowerID = p.PersonID
      AND br.ReceptionistID != p.PersonID
);

-- Q7: Receptionists with 5 or more resolved inquiries and an average rating of 4.5 or higher
SELECT p.FirstName||' '||p.LastName AS ReceptionistName,
       COUNT(mi.InquiryID)           AS ResolvedCount,
       ROUND(AVG(mi.MemberRating),2) AS AvgRating
FROM Person p
JOIN Employee e ON e.PersonID = p.PersonID
JOIN MemberInquiry mi ON mi.ReceptionistID = e.PersonID
WHERE e.EmployeeType = 'Receptionist'
  AND mi.ResolutionStatus = 'Resolved'
  AND mi.MemberRating IS NOT NULL
GROUP BY p.PersonID, p.FirstName, p.LastName
HAVING COUNT(mi.InquiryID) >= 5
   AND AVG(mi.MemberRating) >= 4.5;

-- Q8: Silver members who borrowed in 10 or more months and 20 or more times
SELECT p.FirstName||' '||p.LastName AS MemberName,
       pp.PhoneNumber
FROM Person p
JOIN LibraryCard lc ON lc.PersonID = p.PersonID
JOIN PersonPhone pp ON pp.PersonID = p.PersonID
WHERE lc.MembershipLevel = 'Silver'
  AND p.PersonID IN (
      SELECT br.BorrowerID FROM BorrowingRecord br
      GROUP BY br.BorrowerID
      HAVING COUNT(DISTINCT TRUNC(br.IssueDate,'MM')) >= 10
         AND COUNT(*) >= 20
  );

-- Q9: Books borrowed in every month of the last calendar year
SELECT b.BookID, b.Title
FROM Book b
WHERE 12 = (
    SELECT COUNT(DISTINCT TRUNC(br.IssueDate,'MM'))
    FROM BorrowingRecord br
    WHERE br.BookID    = b.BookID
      AND br.IssueDate >= ADD_MONTHS(TRUNC(SYSDATE,'YYYY'),-12)
      AND br.IssueDate <  TRUNC(SYSDATE,'YYYY')
);

-- Q10: For each trainer, how many of their receptionists resolved 10 or more inquiries
SELECT p.FirstName||' '||p.LastName AS TrainerName,
       COUNT(rt.ReceptionistID)      AS QualifiedReceptionists
FROM Person p
JOIN Employee e ON e.PersonID = p.PersonID
JOIN ReceptionistTraining rt ON rt.TrainerID = e.PersonID
WHERE e.EmployeeType = 'LibrarySupervisor'
  AND (SELECT COUNT(*) FROM MemberInquiry mi
       WHERE mi.ReceptionistID = rt.ReceptionistID
         AND mi.ResolutionStatus = 'Resolved') >= 10
GROUP BY p.PersonID, p.FirstName, p.LastName
ORDER BY QualifiedReceptionists DESC;
