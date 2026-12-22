-- Drops any existing copy so the script can be run again.
BEGIN
  FOR t IN (
    SELECT table_name FROM user_tables
    WHERE table_name IN (
      'MEMBERINQUIRY','BOOKCOMMENT','BORROWINGRECORD','PAYMENT',
      'CARDPROMOTION','PROMOTION','GUESTLOG','LIBRARYCARD',
      'CATALOGINGWORK','RECEPTIONISTTRAINING','EMPLOYEE',
      'BOOKAUTHOR','BOOK','AUTHOR','PUBLISHER',
      'PERSONPHONE','PERSON'
    )
  ) LOOP
    EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS';
  END LOOP;
END;
/

CREATE TABLE Person (
    PersonID    VARCHAR2(4)   NOT NULL,
    FirstName   VARCHAR2(50)  NOT NULL,
    MiddleName  VARCHAR2(50),
    LastName    VARCHAR2(50)  NOT NULL,
    Gender      CHAR(1)       CHECK (Gender IN ('M','F','O')),
    DateOfBirth DATE          NOT NULL,
    Street      VARCHAR2(100),
    City        VARCHAR2(50),
    State       VARCHAR2(50),
    ZipCode     VARCHAR2(10),
    CONSTRAINT pk_Person    PRIMARY KEY (PersonID),
    CONSTRAINT chk_PersonID CHECK (REGEXP_LIKE(PersonID,'^P[0-9]{3}$'))
);

CREATE TABLE PersonPhone (
    PersonID    VARCHAR2(4)  NOT NULL,
    PhoneNumber VARCHAR2(20) NOT NULL,
    CONSTRAINT pk_PersonPhone PRIMARY KEY (PersonID, PhoneNumber),
    CONSTRAINT fk_PPh_Person  FOREIGN KEY (PersonID) REFERENCES Person(PersonID) ON DELETE CASCADE
);

CREATE TABLE Publisher (
    PublisherID   VARCHAR2(10)  NOT NULL,
    PublisherName VARCHAR2(100) NOT NULL,
    Country       VARCHAR2(50),
    Email         VARCHAR2(100),
    CONSTRAINT pk_Publisher PRIMARY KEY (PublisherID)
);

CREATE TABLE Author (
    AuthorID    VARCHAR2(10) NOT NULL,
    FirstName   VARCHAR2(50) NOT NULL,
    LastName    VARCHAR2(50) NOT NULL,
    Nationality VARCHAR2(50),
    CONSTRAINT pk_Author PRIMARY KEY (AuthorID)
);

CREATE TABLE Book (
    BookID      VARCHAR2(10)  NOT NULL,
    Title       VARCHAR2(200) NOT NULL,
    Category    VARCHAR2(10)  NOT NULL,
    PublisherID VARCHAR2(10)  NOT NULL,
    PublishYear NUMBER(4),
    ISBN        VARCHAR2(20),
    CONSTRAINT pk_Book   PRIMARY KEY (BookID),
    CONSTRAINT fk_Bk_Pub FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID),
    CONSTRAINT chk_BkCat CHECK (Category IN ('Cate.1','Cate.2','Cate.3'))
);

CREATE TABLE BookAuthor (
    BookID   VARCHAR2(10) NOT NULL,
    AuthorID VARCHAR2(10) NOT NULL,
    CONSTRAINT pk_BookAuthor PRIMARY KEY (BookID, AuthorID),
    CONSTRAINT fk_BA_Book    FOREIGN KEY (BookID)   REFERENCES Book(BookID)   ON DELETE CASCADE,
    CONSTRAINT fk_BA_Author  FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID) ON DELETE CASCADE
);

CREATE TABLE Employee (
    PersonID     VARCHAR2(4)  NOT NULL,
    EmployeeType VARCHAR2(25) NOT NULL,
    StartDate    DATE         NOT NULL,
    CONSTRAINT pk_Employee PRIMARY KEY (PersonID),
    CONSTRAINT fk_Emp_Per  FOREIGN KEY (PersonID) REFERENCES Person(PersonID),
    CONSTRAINT chk_EmpType CHECK (EmployeeType IN ('LibrarySupervisor','CatalogingManager','Receptionist'))
);

CREATE TABLE ReceptionistTraining (
    ReceptionistID VARCHAR2(4) NOT NULL,
    TrainerID      VARCHAR2(4) NOT NULL,
    TrainingDate   DATE,
    CONSTRAINT pk_Training PRIMARY KEY (ReceptionistID),
    CONSTRAINT fk_Tr_Rec   FOREIGN KEY (ReceptionistID) REFERENCES Employee(PersonID),
    CONSTRAINT fk_Tr_Sup   FOREIGN KEY (TrainerID)      REFERENCES Employee(PersonID)
);

CREATE TABLE CatalogingWork (
    PersonID VARCHAR2(4)  NOT NULL,
    WorkDate DATE         NOT NULL,
    Category VARCHAR2(10) NOT NULL,
    CONSTRAINT pk_CatWork PRIMARY KEY (PersonID, WorkDate),
    CONSTRAINT fk_CW_Emp  FOREIGN KEY (PersonID) REFERENCES Employee(PersonID),
    CONSTRAINT chk_CWCat  CHECK (Category IN ('Cate.1','Cate.2','Cate.3'))
);

CREATE TABLE LibraryCard (
    CardID          VARCHAR2(10) NOT NULL,
    IssueDate       DATE         NOT NULL,
    MembershipLevel VARCHAR2(6)  NOT NULL,
    PersonID        VARCHAR2(4)  NOT NULL,
    CONSTRAINT pk_LibCard   PRIMARY KEY (CardID),
    CONSTRAINT fk_LC_Per    FOREIGN KEY (PersonID) REFERENCES Person(PersonID),
    CONSTRAINT uq_LC_Per    UNIQUE (PersonID),
    CONSTRAINT chk_MemLevel CHECK (MembershipLevel IN ('Silver','Gold'))
);

CREATE TABLE GuestLog (
    CardID       VARCHAR2(10)  NOT NULL,
    GuestID      VARCHAR2(10)  NOT NULL,
    GuestName    VARCHAR2(100) NOT NULL,
    GuestAddress VARCHAR2(200),
    GuestContact VARCHAR2(100),
    CONSTRAINT pk_GuestLog PRIMARY KEY (CardID, GuestID),
    CONSTRAINT fk_GL_Card  FOREIGN KEY (CardID) REFERENCES LibraryCard(CardID)
);

CREATE TABLE Promotion (
    PromoCode   VARCHAR2(20)  NOT NULL,
    Description VARCHAR2(200),
    CONSTRAINT pk_Promotion PRIMARY KEY (PromoCode)
);

CREATE TABLE CardPromotion (
    CardID    VARCHAR2(10) NOT NULL,
    PromoCode VARCHAR2(20) NOT NULL,
    CONSTRAINT pk_CardPromo PRIMARY KEY (CardID, PromoCode),
    CONSTRAINT fk_CP_Card   FOREIGN KEY (CardID)    REFERENCES LibraryCard(CardID),
    CONSTRAINT fk_CP_Promo  FOREIGN KEY (PromoCode) REFERENCES Promotion(PromoCode)
);

CREATE TABLE Payment (
    PaymentID     VARCHAR2(10) NOT NULL,
    PaymentMethod VARCHAR2(10) NOT NULL,
    PaymentTime   TIMESTAMP    DEFAULT SYSTIMESTAMP NOT NULL,
    AmountPaid    NUMBER(10,2) NOT NULL,
    CONSTRAINT pk_Payment  PRIMARY KEY (PaymentID),
    CONSTRAINT chk_PayMeth CHECK (PaymentMethod IN ('Cash','Debit','Credit','Card')),
    CONSTRAINT chk_PayAmt  CHECK (AmountPaid >= 0)
);

CREATE TABLE BorrowingRecord (
    BorrowID       NUMBER       GENERATED ALWAYS AS IDENTITY,
    BookID         VARCHAR2(10) NOT NULL,
    BorrowerID     VARCHAR2(4)  NOT NULL,
    ReceptionistID VARCHAR2(4)  NOT NULL,
    PaymentID      VARCHAR2(10),
    IssueDate      DATE         NOT NULL,
    DueDate        DATE         NOT NULL,
    ReturnDate     DATE,
    CONSTRAINT pk_BorrowRec PRIMARY KEY (BorrowID),
    CONSTRAINT fk_BR_Book   FOREIGN KEY (BookID)         REFERENCES Book(BookID),
    CONSTRAINT fk_BR_Borr   FOREIGN KEY (BorrowerID)     REFERENCES Person(PersonID),
    CONSTRAINT fk_BR_Rec    FOREIGN KEY (ReceptionistID) REFERENCES Employee(PersonID),
    CONSTRAINT fk_BR_Pay    FOREIGN KEY (PaymentID)      REFERENCES Payment(PaymentID),
    CONSTRAINT chk_DueDate  CHECK (DueDate >= IssueDate)
);

CREATE TABLE BookComment (
    CommentID   NUMBER       GENERATED ALWAYS AS IDENTITY,
    BookID      VARCHAR2(10) NOT NULL,
    PersonID    VARCHAR2(4)  NOT NULL,
    CommentTime TIMESTAMP    DEFAULT SYSTIMESTAMP NOT NULL,
    Rating      NUMBER(1)    NOT NULL,
    Content     VARCHAR2(2000),
    CONSTRAINT pk_Comment   PRIMARY KEY (CommentID),
    CONSTRAINT fk_Cm_Book   FOREIGN KEY (BookID)   REFERENCES Book(BookID),
    CONSTRAINT fk_Cm_Per    FOREIGN KEY (PersonID) REFERENCES Person(PersonID),
    CONSTRAINT chk_CmRating CHECK (Rating BETWEEN 1 AND 5)
);

CREATE TABLE MemberInquiry (
    InquiryID        NUMBER       GENERATED ALWAYS AS IDENTITY,
    MemberCardID     VARCHAR2(10) NOT NULL,
    ReceptionistID   VARCHAR2(4)  NOT NULL,
    InquiryTime      TIMESTAMP    DEFAULT SYSTIMESTAMP NOT NULL,
    ResolutionStatus VARCHAR2(10) DEFAULT 'Open',
    MemberRating     NUMBER(1),
    CONSTRAINT pk_Inquiry    PRIMARY KEY (InquiryID),
    CONSTRAINT fk_Inq_Card   FOREIGN KEY (MemberCardID)   REFERENCES LibraryCard(CardID),
    CONSTRAINT fk_Inq_Rec    FOREIGN KEY (ReceptionistID) REFERENCES Employee(PersonID),
    CONSTRAINT chk_ResStat   CHECK (ResolutionStatus IN ('Open','Resolved','Pending')),
    CONSTRAINT chk_InqRating CHECK (MemberRating BETWEEN 1 AND 5)
);
