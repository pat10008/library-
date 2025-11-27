CREATE DATABASE IF NOT EXISTS Library_DB;
USE Library_DB;

-- Table: Authors (One-to-Many side)
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    UNIQUE KEY UQ_AuthorName (FirstName, LastName)
);

-- Table: Books (One-to-Many side and Many-to-Many link)
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    ISBN VARCHAR(13) UNIQUE NOT NULL,
    PublicationYear YEAR,
    Publisher VARCHAR(150),
    TotalCopies INT DEFAULT 1 CHECK (TotalCopies >= 0),
    AvailableCopies INT DEFAULT 1 CHECK (AvailableCopies <= TotalCopies AND AvailableCopies >= 0),
    AuthorID INT NOT NULL,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Table: Members (Many-to-Many side)
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    JoinDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    Phone VARCHAR(20) UNIQUE
);

-- Table: Loans (Many-to-Many Linking Table)
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    LoanDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    DueDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CHECK (DueDate >= LoanDate)
);

-- Data Insertion
INSERT INTO Authors (FirstName, LastName) VALUES
('Harper', 'Lee'),
('George', 'Orwell'),
('Jane', 'Austen');

INSERT INTO Books (Title, ISBN, PublicationYear, Publisher, TotalCopies, AvailableCopies, AuthorID) VALUES
('To Kill a Mockingbird', '9780061120084', 1960, 'J.B. Lippincott & Co.', 5, 5, 1),
('1984', '9780451524935', 1949, 'Secker & Warburg', 3, 2, 2),
('Pride and Prejudice', '9780141439518', 1813, 'T. Egerton, Whitehall', 2, 2, 3),
('Animal Farm', '9780451526342', 1945, 'Secker & Warburg', 4, 3, 2);

INSERT INTO Members (FirstName, LastName, Email, Phone) VALUES
('Alice', 'Johnson', 'alice.j@example.com', '555-1234'),
('Bob', 'Smith', 'bob.s@example.com', '555-5678');

INSERT INTO Loans (MemberID, BookID, LoanDate, DueDate) VALUES
(1, 2, '2025-11-20', '2025-12-04'),
(2, 4, '2025-11-22', '2025-12-06');

UPDATE Books SET AvailableCopies = AvailableCopies - 1 WHERE BookID IN (2, 4);