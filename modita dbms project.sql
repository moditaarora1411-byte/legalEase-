USE legal_ease;

SELECT DATABASE();

SHOW TABLES;
USE legal_ease;

CREATE TABLE UserAccount (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Phone VARCHAR(15),
    AccountStatus ENUM('Active','Inactive','Blocked')
        NOT NULL DEFAULT 'Active',
    CreatedDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    LastLoginDate DATETIME NULL
);

CREATE TABLE Role (
    RoleID INT AUTO_INCREMENT PRIMARY KEY,
    RoleName VARCHAR(50) NOT NULL UNIQUE,
    Description VARCHAR(255)
);

CREATE TABLE AccountRole (
    AccountRoleID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    RoleID INT NOT NULL,
    AssignedDate DATE NOT NULL,
    UNIQUE (UserID, RoleID),
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID),
    FOREIGN KEY (RoleID) REFERENCES Role(RoleID)
);

CREATE TABLE LoginCredential (
    CredentialID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    CreatedDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ChangedDate DATETIME NULL,
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID)
);

CREATE TABLE ClientProfile (
    ClientProfileID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL UNIQUE,
    Address VARCHAR(255),
    City VARCHAR(100),
    State VARCHAR(100),
    DateOfBirth DATE,
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID)
);

CREATE TABLE LawyerProfile (
    LawyerProfileID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL UNIQUE,
    BarRegistrationNo VARCHAR(100) NOT NULL UNIQUE,
    ExperienceYears INT NOT NULL DEFAULT 0
        CHECK (ExperienceYears >= 0),
    Bio TEXT,
    Address VARCHAR(255),
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID)
);

CREATE TABLE LoginSession (
    SessionID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    LoginTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    LogoutTime DATETIME NULL,
    SessionStatus ENUM('Active','Ended','Expired')
        NOT NULL DEFAULT 'Active',
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID)
);

CREATE TABLE LoginAttempt (
    AttemptID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NULL,
    AttemptTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    AttemptStatus ENUM('Successful','Failed') NOT NULL,
    IPAddress VARCHAR(45),
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID)
        ON DELETE SET NULL
);

CREATE TABLE PasswordResetRequest (
    ResetRequestID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    RequestTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Token VARCHAR(255) NOT NULL UNIQUE,
    ExpiryTime DATETIME NOT NULL,
    RequestStatus ENUM('Pending','Used','Expired')
        NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID),
    CHECK (ExpiryTime > RequestTime)
);

CREATE TABLE EmailVerification (
    VerificationID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    VerificationToken VARCHAR(255) NOT NULL UNIQUE,
    SentTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    VerifiedTime DATETIME NULL,
    VerificationStatus ENUM('Pending','Verified','Expired')
        NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID)
);

SHOW TABLES;

USE legal_ease;

-- 1. UserAccount
INSERT INTO UserAccount (FullName, Email, Phone)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210'),
('Priya Verma', 'priya@gmail.com', '9876543211');

-- 2. Role
INSERT INTO Role (RoleName, Description)
VALUES
('Client', 'User who seeks legal assistance'),
('Lawyer', 'Legal professional providing services');

-- 3. AccountRole
INSERT INTO AccountRole (UserID, RoleID, AssignedDate)
VALUES
(1, 1, '2026-11-13'),
(2, 2, '2026-11-13');

-- 4. LoginCredential
INSERT INTO LoginCredential (UserID, PasswordHash)
VALUES
(1, 'sample_hash_rahul_123'),
(2, 'sample_hash_priya_456');

-- 5. ClientProfile
INSERT INTO ClientProfile
(UserID, Address, City, State, DateOfBirth)
VALUES
(1, 'Sector 15', 'Chandigarh', 'Punjab', '2004-05-12');

-- 6. LawyerProfile
INSERT INTO LawyerProfile
(UserID, BarRegistrationNo, ExperienceYears, Bio, Address)
VALUES
(2, 'PUN-2024-12345', 3,
 'Specializes in civil and family law.',
 'Sector 22, Chandigarh');

-- 7. LoginSession
INSERT INTO LoginSession
(UserID, LoginTime, LogoutTime, SessionStatus)
VALUES
(1, '2026-11-13 09:00:00', '2026-11-13 10:00:00', 'Ended'),
(2, '2026-11-13 10:30:00', NULL, 'Active');

-- 8. LoginAttempt
INSERT INTO LoginAttempt
(UserID, AttemptTime, AttemptStatus, IPAddress)
VALUES
(1, '2026-11-13 09:00:00', 'Successful', '192.168.1.10'),
(2, '2026-11-13 10:00:00', 'Failed', '192.168.1.11'),
(NULL, '2026-11-13 10:15:00', 'Failed', '192.168.1.12');

-- 9. PasswordResetRequest
INSERT INTO PasswordResetRequest
(UserID, RequestTime, Token, ExpiryTime, RequestStatus)
VALUES
(1, '2026-11-13 11:00:00', 'RESET_RAHUL_123',
 '2026-11-13 12:00:00', 'Pending');

-- 10. EmailVerification
INSERT INTO EmailVerification
(UserID, VerificationToken, SentTime, VerifiedTime, VerificationStatus)
VALUES
(1, 'VERIFY_RAHUL_123', '2026-11-13 08:00:00',
 '2026-11-13 08:10:00', 'Verified'),
(2, 'VERIFY_PRIYA_456', '2026-11-13 08:30:00',
 NULL, 'Pending');
 USE legal_ease;

SELECT * FROM UserAccount;
SELECT * FROM Role;
SELECT * FROM AccountRole;
SELECT * FROM LoginCredential;
SELECT * FROM ClientProfile;
SELECT * FROM LawyerProfile;
SELECT * FROM LoginSession;
SELECT * FROM LoginAttempt;
SELECT * FROM PasswordResetRequest;
SELECT * FROM EmailVerification;
 SELECT
    UserAccount.UserID,
    UserAccount.FullName,
    UserAccount.Email,
    Role.RoleName,
    AccountRole.AssignedDate
FROM UserAccount
INNER JOIN AccountRole
    ON UserAccount.UserID = AccountRole.UserID
INNER JOIN Role
    ON AccountRole.RoleID = Role.RoleID;
    
    
    SELECT
    UserAccount.UserID,
    UserAccount.FullName,
    UserAccount.Email,
    LoginSession.SessionID,
    LoginSession.LoginTime,
    LoginSession.LogoutTime,
    LoginSession.SessionStatus
FROM UserAccount
INNER JOIN LoginSession
    ON UserAccount.UserID = LoginSession.UserID
    
    
SELECT 'UserAccount' AS TableName, COUNT(*) AS TotalRecords FROM UserAccount
UNION ALL
SELECT 'Role', COUNT(*) FROM Role
UNION ALL
SELECT 'AccountRole', COUNT(*) FROM AccountRole
UNION ALL
SELECT 'LoginCredential', COUNT(*) FROM LoginCredential
UNION ALL
SELECT 'ClientProfile', COUNT(*) FROM ClientProfile
UNION ALL
SELECT 'LawyerProfile', COUNT(*) FROM LawyerProfile
UNION ALL
SELECT 'LoginSession', COUNT(*) FROM LoginSession
UNION ALL
SELECT 'LoginAttempt', COUNT(*) FROM LoginAttempt
UNION ALL
SELECT 'PasswordResetRequest', COUNT(*) FROM PasswordResetRequest
UNION ALL
SELECT 'EmailVerification', COUNT(*) FROM EmailVerification;


USE legal_ease;

CREATE TABLE IF NOT EXISTS SessionAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    SessionID INT NOT NULL,
    UserID INT NOT NULL,
    EventType VARCHAR(30) NOT NULL,
    EventTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (SessionID) REFERENCES LoginSession(SessionID),
    FOREIGN KEY (UserID) REFERENCES UserAccount(UserID)
);

DESCRIBE SessionAudit;



DROP FUNCTION IF EXISTS fn_role_count;

DELIMITER $$

CREATE FUNCTION fn_role_count(p_UserID INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO v_count
    FROM AccountRole
    WHERE UserID = p_UserID;

    RETURN v_count;
END $$

DELIMITER ;

SELECT fn_role_count(1) AS RolesAssigned;


DROP FUNCTION IF EXISTS fn_active_session_count;

DELIMITER $$

CREATE FUNCTION fn_active_session_count(p_UserID INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO v_count
    FROM LoginSession
    WHERE UserID = p_UserID
      AND SessionStatus = 'Active';

    RETURN v_count;
END $$

DELIMITER ;
SELECT fn_active_session_count(1) AS ActiveSessions;

SELECT fn_active_session_count(2) AS ActiveSessions;
SHOW FUNCTION STATUS
WHERE Db = 'legal_ease';



USE legal_ease;

DROP PROCEDURE IF EXISTS sp_cursor_user_session_report;

DELIMITER $$

CREATE PROCEDURE sp_cursor_user_session_report()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_UserID INT;
    DECLARE v_FullName VARCHAR(255);
    DECLARE v_SessionCount INT DEFAULT 0;

    DECLARE user_cursor CURSOR FOR
        SELECT UserID, FullName
        FROM UserAccount;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    DROP TEMPORARY TABLE IF EXISTS UserSessionReport;

    CREATE TEMPORARY TABLE UserSessionReport (
        UserID INT,
        FullName VARCHAR(255),
        ActiveSessions INT
    );

    OPEN user_cursor;

    read_loop: LOOP

        FETCH user_cursor INTO v_UserID, v_FullName;

        IF done THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*)
        INTO v_SessionCount
        FROM LoginSession
        WHERE UserID = v_UserID
        AND SessionStatus = 'Active';

        INSERT INTO UserSessionReport
        VALUES (v_UserID, v_FullName, v_SessionCount);

    END LOOP;

    CLOSE user_cursor;

    SELECT * FROM UserSessionReport;

END $$

DELIMITER ;

CALL sp_cursor_user_session_report();

DROP PROCEDURE IF EXISTS sp_cursor_pending_reset_report;

DELIMITER $$

CREATE PROCEDURE sp_cursor_pending_reset_report()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_UserID INT;
    DECLARE v_Email VARCHAR(255);
    DECLARE v_ExpiryTime DATETIME;

    DECLARE reset_cursor CURSOR FOR
        SELECT p.UserID, u.Email, p.ExpiryTime
        FROM PasswordResetRequest p
        JOIN UserAccount u
        ON p.UserID = u.UserID
        WHERE p.RequestStatus = 'Pending';

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    DROP TEMPORARY TABLE IF EXISTS PendingResetReport;

    CREATE TEMPORARY TABLE PendingResetReport (
        UserID INT,
        Email VARCHAR(255),
        ExpiryTime DATETIME
    );

    OPEN reset_cursor;

    read_loop: LOOP

        FETCH reset_cursor
        INTO v_UserID, v_Email, v_ExpiryTime;

        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO PendingResetReport
        VALUES (v_UserID, v_Email, v_ExpiryTime);

    END LOOP;

    CLOSE reset_cursor;

    SELECT * FROM PendingResetReport;

END $$

DELIMITER ;

CALL sp_cursor_pending_reset_report();

SHOW PROCEDURE STATUS
WHERE Db = 'legal_ease';


USE legal_ease;

DROP TRIGGER IF EXISTS trg_validate_session_account;

DELIMITER $$

CREATE TRIGGER trg_validate_session_account
BEFORE INSERT ON LoginSession
FOR EACH ROW
BEGIN
    DECLARE v_status VARCHAR(20);

    SELECT AccountStatus
    INTO v_status
    FROM UserAccount
    WHERE UserID = NEW.UserID;

    IF v_status IS NULL OR v_status <> 'Active' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Cannot create session for inactive or invalid account';

    END IF;

END $$

DELIMITER ;

DROP TRIGGER IF EXISTS trg_validate_reset_expiry;

DELIMITER $$

CREATE TRIGGER trg_validate_reset_expiry
BEFORE INSERT ON PasswordResetRequest
FOR EACH ROW
BEGIN

    IF NEW.ExpiryTime <= NEW.RequestTime THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Expiry time must be later than request time';

    END IF;

END $$

DELIMITER ;

SHOW TRIGGERS;
INSERT INTO LoginSession (UserID, SessionStatus)
VALUES (1, 'Active');

INSERT INTO LoginSession (UserID, SessionStatus)
VALUES (999, 'Active');

INSERT INTO PasswordResetRequest
(UserID, RequestTime, Token, ExpiryTime)
VALUES
(1, NOW(), 'TEST_INVALID_001',
 DATE_SUB(NOW(), INTERVAL 1 HOUR));
 
 
 
 USE legal_ease;

DROP PROCEDURE IF EXISTS sp_end_active_sessions;

DELIMITER $$

CREATE PROCEDURE sp_end_active_sessions(IN p_UserID INT)
BEGIN
    DECLARE v_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*)
    INTO v_count
    FROM UserAccount
    WHERE UserID = p_UserID;

    IF v_count = 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User does not exist';

    END IF;

    UPDATE LoginSession
    SET SessionStatus = 'Ended'
    WHERE UserID = p_UserID
      AND SessionStatus = 'Active';

    COMMIT;

END $$

DELIMITER ;

SELECT * FROM LoginSession;

CALL sp_end_active_sessions(1);

SELECT * FROM LoginSession;

DROP PROCEDURE IF EXISTS sp_create_reset_request;

DELIMITER $$

CREATE PROCEDURE sp_create_reset_request(
    IN p_UserID INT,
    IN p_Token VARCHAR(255),
    IN p_ExpiryTime DATETIME
)
BEGIN
    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT AccountStatus
    INTO v_status
    FROM UserAccount
    WHERE UserID = p_UserID;

    IF v_status IS NULL OR v_status <> 'Active' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User account is invalid or inactive';

    END IF;

    IF p_ExpiryTime <= NOW() THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Expiry time must be in the future';

    END IF;

    INSERT INTO PasswordResetRequest
    (UserID, Token, ExpiryTime)
    VALUES
    (p_UserID, p_Token, p_ExpiryTime);

    COMMIT;

END $$

DELIMITER ;


CALL sp_create_reset_request(
    1,
    'RESET_TEST_2026_002',
    DATE_ADD(NOW(), INTERVAL 30 MINUTE)
);

SELECT *
FROM PasswordResetRequest
ORDER BY ResetRequestID DESC;

SHOW PROCEDURE STATUS
WHERE Db = 'legal_ease';

SHOW TABLES;

SHOW FUNCTION STATUS
WHERE Db = 'legal_ease';

SHOW PROCEDURE STATUS
WHERE Db = 'legal_ease';

SHOW TRIGGERS;

USE legal_ease;

-- 1. Check all tables
SHOW TABLES;

-- 2. Check functions
SHOW FUNCTION STATUS
WHERE Db = 'legal_ease';

-- 3. Check procedures
SHOW PROCEDURE STATUS
WHERE Db = 'legal_ease';

-- 4. Check triggers
SHOW TRIGGERS;

-- 5. Test functions
SELECT fn_role_count(1) AS RolesAssigned;

SELECT fn_active_session_count(1) AS ActiveSessions;