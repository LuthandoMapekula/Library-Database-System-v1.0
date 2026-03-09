-- schema.sql

-- Books table
CREATE TABLE Books (
    book_id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(255) NOT NULL,
    author NVARCHAR(255) NOT NULL,
    ISBN NVARCHAR(20) UNIQUE,
    published_date DATE,
    -- Options: 'Available', 'Checked Out', 'Reserved'
    Status TEXT DEFAULT 'Available' 
)

-- Members table
CREATE TABLE Members (
    member_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(255) NOT NULL,
    last_name NVARCHAR(255) NOT NULL,
    email NVARCHAR(255) UNIQUE,
    JoinDate DATE DEFAULT GETDATE()
)

-- Loans table
CREATE TABLE Loans (
    loan_id INT IDENTITY(1,1) PRIMARY KEY,
    book_id INT,
    member_id INT,
    Loan_date DATE DEFAULT GETDATE(),
    Due_date DATE NOT NULL,
    Return_date DATE NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
)