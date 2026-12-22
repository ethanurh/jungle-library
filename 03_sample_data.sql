-- PERSONS
INSERT INTO Person VALUES ('P001','Alice','M','Johnson','F',DATE '1990-03-15','100 Oak St','Dallas','TX','75201');
INSERT INTO Person VALUES ('P002','Bob',NULL,'Smith','M',DATE '1985-07-22','200 Pine Ave','Dallas','TX','75202');
INSERT INTO Person VALUES ('P003','Carol','A','Davis','F',DATE '1992-11-05','300 Elm Rd','Plano','TX','75023');
INSERT INTO Person VALUES ('P004','David',NULL,'Lee','M',DATE '1988-01-30','400 Maple Dr','Frisco','TX','75034');
INSERT INTO Person VALUES ('P005','Eva','R','Martinez','F',DATE '1995-06-18','500 Cedar Ln','Allen','TX','75013');
INSERT INTO Person VALUES ('P006','Frank',NULL,'Wilson','M',DATE '1980-09-12','600 Birch Blvd','McKinney','TX','75069');
INSERT INTO Person VALUES ('P007','Grace','L','Taylor','F',DATE '1993-04-25','700 Walnut St','Garland','TX','75040');
INSERT INTO Person VALUES ('P008','Henry',NULL,'Brown','M',DATE '1987-12-08','800 Spruce Ave','Irving','TX','75061');
INSERT INTO Person VALUES ('P009','Iris','K','Clark','F',DATE '1991-08-14','900 Ash Rd','Mesquite','TX','75149');
INSERT INTO Person VALUES ('P010','Jake',NULL,'White','M',DATE '1996-02-28','101 Poplar Dr','Carrollton','TX','75006');

-- PHONES
INSERT INTO PersonPhone VALUES ('P001','214-555-0101');
INSERT INTO PersonPhone VALUES ('P002','214-555-0202');
INSERT INTO PersonPhone VALUES ('P003','972-555-0303');
INSERT INTO PersonPhone VALUES ('P004','972-555-0404');
INSERT INTO PersonPhone VALUES ('P005','972-555-0505');
INSERT INTO PersonPhone VALUES ('P006','214-555-0606');
INSERT INTO PersonPhone VALUES ('P007','972-555-0707');
INSERT INTO PersonPhone VALUES ('P008','214-555-0808');
INSERT INTO PersonPhone VALUES ('P009','972-555-0909');
INSERT INTO PersonPhone VALUES ('P010','972-555-1010');

-- PUBLISHERS
INSERT INTO Publisher VALUES ('PUB001','Penguin Books','USA','info@penguin.com');
INSERT INTO Publisher VALUES ('PUB002','HarperCollins','USA','info@harpercollins.com');
INSERT INTO Publisher VALUES ('PUB003','Oxford Press','UK','info@oxford.com');

-- AUTHORS
INSERT INTO Author VALUES ('AUTH001','George','Orwell','British');
INSERT INTO Author VALUES ('AUTH002','Harper','Lee','American');
INSERT INTO Author VALUES ('AUTH003','F. Scott','Fitzgerald','American');
INSERT INTO Author VALUES ('AUTH004','Jane','Austen','British');

-- BOOKS
INSERT INTO Book VALUES ('B001','1984','Cate.1','PUB001',1949,'978-0451524935');
INSERT INTO Book VALUES ('B002','To Kill a Mockingbird','Cate.1','PUB002',1960,'978-0061935466');
INSERT INTO Book VALUES ('B003','The Great Gatsby','Cate.2','PUB001',1925,'978-0743273565');
INSERT INTO Book VALUES ('B004','Pride and Prejudice','Cate.2','PUB002',1813,'978-0141439518');
INSERT INTO Book VALUES ('B005','Animal Farm','Cate.1','PUB001',1945,'978-0451526342');
INSERT INTO Book VALUES ('B006','Go Set a Watchman','Cate.3','PUB002',2015,'978-0062409850');
INSERT INTO Book VALUES ('B007','Tender is the Night','Cate.2','PUB003',1934,'978-0684801544');
INSERT INTO Book VALUES ('B008','Sense and Sensibility','Cate.3','PUB003',1811,'978-0141439662');

-- BOOK-AUTHOR
INSERT INTO BookAuthor VALUES ('B001','AUTH001');
INSERT INTO BookAuthor VALUES ('B002','AUTH002');
INSERT INTO BookAuthor VALUES ('B003','AUTH003');
INSERT INTO BookAuthor VALUES ('B004','AUTH004');
INSERT INTO BookAuthor VALUES ('B005','AUTH001');
INSERT INTO BookAuthor VALUES ('B006','AUTH002');
INSERT INTO BookAuthor VALUES ('B007','AUTH003');
INSERT INTO BookAuthor VALUES ('B008','AUTH004');

-- EMPLOYEES
INSERT INTO Employee VALUES ('P006','LibrarySupervisor', DATE '2015-03-01');
INSERT INTO Employee VALUES ('P007','LibrarySupervisor', DATE '2016-06-15');
INSERT INTO Employee VALUES ('P008','CatalogingManager', DATE '2018-01-10');
INSERT INTO Employee VALUES ('P009','Receptionist',      DATE '2020-05-20');
INSERT INTO Employee VALUES ('P010','Receptionist',      DATE '2021-08-01');

-- RECEPTIONIST TRAINING
INSERT INTO ReceptionistTraining VALUES ('P009','P006', DATE '2020-06-01');
INSERT INTO ReceptionistTraining VALUES ('P010','P006', DATE '2021-09-01');

-- CATALOGING WORK
INSERT INTO CatalogingWork VALUES ('P008', DATE '2026-05-01', 'Cate.1');
INSERT INTO CatalogingWork VALUES ('P008', DATE '2026-05-02', 'Cate.2');
INSERT INTO CatalogingWork VALUES ('P008', DATE '2026-05-05', 'Cate.3');

-- LIBRARY CARDS (P006 is both an employee and a member)
INSERT INTO LibraryCard VALUES ('C001', DATE '2023-01-10', 'Gold',   'P001');
INSERT INTO LibraryCard VALUES ('C002', DATE '2023-03-22', 'Silver', 'P002');
INSERT INTO LibraryCard VALUES ('C003', DATE '2022-07-05', 'Gold',   'P003');
INSERT INTO LibraryCard VALUES ('C004', DATE '2023-09-18', 'Silver', 'P004');
INSERT INTO LibraryCard VALUES ('C005', DATE '2024-02-14', 'Silver', 'P005');
INSERT INTO LibraryCard VALUES ('C006', DATE '2022-11-30', 'Gold',   'P006');

-- GUEST LOG
INSERT INTO GuestLog VALUES ('C001','G001','Tom Guest','123 Guest St','555-9001');
INSERT INTO GuestLog VALUES ('C001','G002','Sue Guest','456 Guest Ave','555-9002');
INSERT INTO GuestLog VALUES ('C003','G001','Mike Guest','789 Guest Rd','555-9003');

-- PROMOTIONS
INSERT INTO Promotion VALUES ('PROMO10','10% off late fees');
INSERT INTO Promotion VALUES ('GOLDVIP','Gold VIP early access');

-- CARD PROMOTIONS
INSERT INTO CardPromotion VALUES ('C001','PROMO10');
INSERT INTO CardPromotion VALUES ('C001','GOLDVIP');
INSERT INTO CardPromotion VALUES ('C003','GOLDVIP');

-- PAYMENTS
INSERT INTO Payment VALUES ('PAY001','Cash',  TIMESTAMP '2025-05-10 10:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY002','Debit', TIMESTAMP '2025-06-12 11:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY003','Credit',TIMESTAMP '2025-07-08 09:30:00', 0.00);
INSERT INTO Payment VALUES ('PAY004','Cash',  TIMESTAMP '2025-08-15 14:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY005','Card',  TIMESTAMP '2025-09-20 10:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY006','Cash',  TIMESTAMP '2025-10-05 09:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY007','Debit', TIMESTAMP '2025-11-18 11:30:00', 0.00);
INSERT INTO Payment VALUES ('PAY008','Cash',  TIMESTAMP '2025-12-10 13:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY009','Credit',TIMESTAMP '2026-01-14 10:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY010','Cash',  TIMESTAMP '2026-02-20 09:30:00', 0.00);
INSERT INTO Payment VALUES ('PAY011','Debit', TIMESTAMP '2026-03-05 14:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY012','Cash',  TIMESTAMP '2026-04-22 11:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY013','Card',  TIMESTAMP '2025-05-03 10:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY014','Cash',  TIMESTAMP '2025-06-17 15:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY015','Debit', TIMESTAMP '2025-07-29 09:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY016','Cash',  TIMESTAMP '2025-08-11 13:30:00', 0.00);
INSERT INTO Payment VALUES ('PAY017','Credit',TIMESTAMP '2025-09-25 10:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY018','Cash',  TIMESTAMP '2025-10-30 11:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY019','Card',  TIMESTAMP '2025-11-07 14:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY020','Cash',  TIMESTAMP '2025-12-20 10:30:00', 0.00);
INSERT INTO Payment VALUES ('PAY021','Debit', TIMESTAMP '2026-01-08 09:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY022','Cash',  TIMESTAMP '2026-02-14 11:30:00', 0.00);
INSERT INTO Payment VALUES ('PAY023','Credit',TIMESTAMP '2026-03-19 10:00:00', 0.00);
INSERT INTO Payment VALUES ('PAY024','Cash',  TIMESTAMP '2026-04-03 13:00:00', 0.00);

-- BORROWING RECORDS
-- P001 borrows in each of 12 months
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B001','P001','P009','PAY001',DATE '2025-05-10',DATE '2025-05-24',DATE '2025-05-20');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B002','P001','P010','PAY002',DATE '2025-06-12',DATE '2025-06-26',DATE '2025-06-22');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B003','P001','P009','PAY003',DATE '2025-07-08',DATE '2025-07-22',DATE '2025-07-18');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B004','P001','P009','PAY004',DATE '2025-08-15',DATE '2025-08-29',DATE '2025-08-25');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B005','P001','P010','PAY005',DATE '2025-09-20',DATE '2025-10-04',DATE '2025-09-30');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B006','P001','P009','PAY006',DATE '2025-10-05',DATE '2025-10-19',DATE '2025-10-15');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B007','P001','P010','PAY007',DATE '2025-11-18',DATE '2025-12-02',DATE '2025-11-28');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B008','P001','P009','PAY008',DATE '2025-12-10',DATE '2025-12-24',DATE '2025-12-20');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B001','P001','P010','PAY009',DATE '2026-01-14',DATE '2026-01-28',DATE '2026-01-24');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B002','P001','P009','PAY010',DATE '2026-02-20',DATE '2026-03-06',DATE '2026-02-28');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B003','P001','P009','PAY011',DATE '2026-03-05',DATE '2026-03-19',DATE '2026-03-15');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B004','P001','P010','PAY012',DATE '2026-04-22',DATE '2026-05-06',DATE '2026-04-30');

-- P003 borrows 8 different books
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B001','P003','P009','PAY013',DATE '2025-05-03',DATE '2025-05-17',DATE '2025-05-12');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B002','P003','P010','PAY014',DATE '2025-06-17',DATE '2025-07-01',DATE '2025-06-25');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B003','P003','P009','PAY015',DATE '2025-07-29',DATE '2025-08-12',DATE '2025-08-05');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B004','P003','P009','PAY016',DATE '2025-08-11',DATE '2025-08-25',DATE '2025-08-20');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B005','P003','P010','PAY017',DATE '2025-09-25',DATE '2025-10-09',DATE '2025-10-01');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B006','P003','P009','PAY018',DATE '2025-10-30',DATE '2025-11-13',DATE '2025-11-08');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B007','P003','P010','PAY019',DATE '2025-11-07',DATE '2025-11-21',DATE '2025-11-16');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B008','P003','P009','PAY020',DATE '2025-12-20',DATE '2026-01-03',DATE '2025-12-29');

-- P002 (Silver) borrows 3 times
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B005','P002','P009','PAY021',DATE '2026-01-08',DATE '2026-01-22',DATE '2026-01-18');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B006','P002','P010','PAY022',DATE '2026-02-14',DATE '2026-02-28',DATE '2026-02-24');
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B007','P002','P009','PAY023',DATE '2026-03-19',DATE '2026-04-02',DATE '2026-03-28');

-- P006 borrows a book that P010 checked out
INSERT INTO BorrowingRecord(BookID,BorrowerID,ReceptionistID,PaymentID,IssueDate,DueDate,ReturnDate)
  VALUES('B001','P006','P010','PAY024',DATE '2026-04-03',DATE '2026-04-17',DATE '2026-04-12');

-- BOOK COMMENTS
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B001','P001',TIMESTAMP '2026-01-25 10:00:00',5,'Brilliant dystopian novel.');
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B001','P002',TIMESTAMP '2026-02-01 09:00:00',5,'A must-read classic.');
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B003','P003',TIMESTAMP '2026-02-10 11:00:00',4,'Beautifully written.');
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B003','P004',TIMESTAMP '2026-03-05 14:00:00',5,'The American Dream captured perfectly.');
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B005','P001',TIMESTAMP '2026-03-20 10:30:00',5,'Short but powerful.');
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B005','P005',TIMESTAMP '2026-04-01 09:00:00',4,'Great political allegory.');
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B002','P002',TIMESTAMP '2026-01-15 10:00:00',4,'Timeless story.');
INSERT INTO BookComment(BookID,PersonID,CommentTime,Rating,Content)
  VALUES('B004','P003',TIMESTAMP '2026-02-20 11:00:00',3,'A little slow.');

-- MEMBER INQUIRIES
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C001','P009',SYSTIMESTAMP - INTERVAL '2' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C002','P009',SYSTIMESTAMP - INTERVAL '3' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C003','P009',SYSTIMESTAMP - INTERVAL '4' DAY,'Resolved',4);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C004','P009',SYSTIMESTAMP - INTERVAL '5' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C005','P009',SYSTIMESTAMP - INTERVAL '6' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C001','P009',SYSTIMESTAMP - INTERVAL '7' DAY,'Resolved',4);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C002','P009',SYSTIMESTAMP - INTERVAL '8' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C003','P009',SYSTIMESTAMP - INTERVAL '9' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C004','P009',SYSTIMESTAMP - INTERVAL '10' DAY,'Resolved',4);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C005','P009',SYSTIMESTAMP - INTERVAL '11' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C001','P009',SYSTIMESTAMP - INTERVAL '12' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C002','P009',SYSTIMESTAMP - INTERVAL '13' DAY,'Resolved',4);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C003','P010',SYSTIMESTAMP - INTERVAL '2' DAY,'Resolved',5);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C004','P010',SYSTIMESTAMP - INTERVAL '4' DAY,'Resolved',4);
INSERT INTO MemberInquiry(MemberCardID,ReceptionistID,InquiryTime,ResolutionStatus,MemberRating)
  VALUES('C005','P010',SYSTIMESTAMP - INTERVAL '6' DAY,'Resolved',5);

-- Moves the borrowing history up to last month, so the "past 6 months" and
-- "past year" queries return rows whenever this is run.
UPDATE BorrowingRecord
SET IssueDate  = ADD_MONTHS(IssueDate,  MONTHS_BETWEEN(TRUNC(SYSDATE,'MM'), DATE '2026-05-01')),
    DueDate    = ADD_MONTHS(DueDate,    MONTHS_BETWEEN(TRUNC(SYSDATE,'MM'), DATE '2026-05-01')),
    ReturnDate = ADD_MONTHS(ReturnDate, MONTHS_BETWEEN(TRUNC(SYSDATE,'MM'), DATE '2026-05-01'));

COMMIT;
