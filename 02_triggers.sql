-- Employees must be at least 18 on their start date.
CREATE OR REPLACE TRIGGER trg_EmpAge
BEFORE INSERT OR UPDATE ON Employee
FOR EACH ROW
DECLARE v_dob DATE;
BEGIN
    SELECT DateOfBirth INTO v_dob FROM Person WHERE PersonID = :NEW.PersonID;
    IF MONTHS_BETWEEN(:NEW.StartDate, v_dob) / 12 < 18 THEN
        RAISE_APPLICATION_ERROR(-20001,'Employee must be at least 18 years old.');
    END IF;
END;
/

-- Only a library supervisor can train a receptionist.
CREATE OR REPLACE TRIGGER trg_TrainerRole
BEFORE INSERT OR UPDATE ON ReceptionistTraining
FOR EACH ROW
DECLARE v_type VARCHAR2(25);
BEGIN
    SELECT EmployeeType INTO v_type FROM Employee WHERE PersonID = :NEW.TrainerID;
    IF v_type != 'LibrarySupervisor' THEN
        RAISE_APPLICATION_ERROR(-20002,'Trainer must be a Library Supervisor.');
    END IF;
END;
/

-- Only gold members can bring guests.
CREATE OR REPLACE TRIGGER trg_GoldGuest
BEFORE INSERT OR UPDATE ON GuestLog
FOR EACH ROW
DECLARE v_level VARCHAR2(6);
BEGIN
    SELECT MembershipLevel INTO v_level FROM LibraryCard WHERE CardID = :NEW.CardID;
    IF v_level != 'Gold' THEN
        RAISE_APPLICATION_ERROR(-20003,'GuestLog only allowed for Gold members.');
    END IF;
END;
/
