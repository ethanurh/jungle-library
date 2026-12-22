-- Gold members with more than 6 borrows in the past year
CREATE OR REPLACE VIEW TopGoldMember AS
SELECT p.FirstName, p.LastName, lc.IssueDate AS MembershipEnrollDate
FROM Person p JOIN LibraryCard lc ON lc.PersonID = p.PersonID
WHERE lc.MembershipLevel = 'Gold'
  AND (SELECT COUNT(*) FROM BorrowingRecord br
       WHERE br.BorrowerID = p.PersonID
         AND br.IssueDate >= ADD_MONTHS(SYSDATE,-12)) > 6;

-- The 10 most borrowed books of the past year
CREATE OR REPLACE VIEW PopularBooks AS
SELECT * FROM (
    SELECT b.BookID, b.Title, b.Category, b.PublisherID,
           COUNT(br.BorrowID) AS TotalBorrows
    FROM Book b
    LEFT JOIN BorrowingRecord br ON br.BookID=b.BookID
          AND br.IssueDate >= ADD_MONTHS(SYSDATE,-12)
    GROUP BY b.BookID, b.Title, b.Category, b.PublisherID
    ORDER BY TotalBorrows DESC
) WHERE ROWNUM <= 10;

-- Publishers with more than 3 reviewed books and an average rating of 4.5 or higher
CREATE OR REPLACE VIEW BestRatingPublisher AS
SELECT pub.PublisherName
FROM Publisher pub
JOIN Book b ON b.PublisherID = pub.PublisherID
JOIN BookComment bc ON bc.BookID = b.BookID
GROUP BY pub.PublisherID, pub.PublisherName
HAVING COUNT(DISTINCT b.BookID) > 3 AND AVG(bc.Rating) >= 4.5;

-- Silver members with more than 2 borrows in the past year
CREATE OR REPLACE VIEW PotentialGoldMember AS
SELECT p.FirstName||' '||p.LastName AS FullName, pp.PhoneNumber, p.PersonID
FROM Person p
JOIN LibraryCard lc ON lc.PersonID = p.PersonID
JOIN PersonPhone pp ON pp.PersonID = p.PersonID
WHERE lc.MembershipLevel = 'Silver'
  AND (SELECT COUNT(*) FROM BorrowingRecord br
       WHERE br.BorrowerID = p.PersonID
         AND br.IssueDate >= ADD_MONTHS(SYSDATE,-12)) > 2;

-- Receptionists who resolved more than 10 inquiries in the past month
CREATE OR REPLACE VIEW ActiveReceptionist AS
SELECT p.FirstName||' '||p.LastName AS ReceptionistName
FROM Person p JOIN Employee e ON e.PersonID = p.PersonID
WHERE e.EmployeeType = 'Receptionist'
  AND (SELECT COUNT(*) FROM MemberInquiry mi
       WHERE mi.ReceptionistID = e.PersonID
         AND mi.ResolutionStatus = 'Resolved'
         AND mi.InquiryTime >= ADD_MONTHS(SYSDATE,-1)) > 10;
