-- Tạo database và sử dụng
CREATE DATABASE IF NOT EXISTS costume;
USE costume;

-- ==========================================
-- 1. TẠO CÁC BẢNG ĐỘC LẬP (KHÔNG CÓ FOREIGN KEY)
-- ==========================================

CREATE TABLE tblCostume (
                            ID INT PRIMARY KEY AUTO_INCREMENT,
                            name VARCHAR(50),
                            model VARCHAR(50),
                            category VARCHAR(50),
                            rentalPrice FLOAT
);

CREATE TABLE tblCustomer (
                             ID INT PRIMARY KEY AUTO_INCREMENT,
                             address VARCHAR(50),
                             fullName VARCHAR(50),
                             tel VARCHAR(20),
                             email VARCHAR(50),
                             idCard VARCHAR(20)
);

CREATE TABLE tblStaff (
                          ID INT PRIMARY KEY AUTO_INCREMENT,
                          name VARCHAR(50),
                          role VARCHAR(50),
                          username VARCHAR(50),
                          password VARCHAR(50)
);

CREATE TABLE tblError (
                          ID INT PRIMARY KEY AUTO_INCREMENT,
                          name VARCHAR(50),
                          defaultFine FLOAT
);

CREATE TABLE tblCollateral (
                               ID INT PRIMARY KEY AUTO_INCREMENT,
                               status VARCHAR(50),
                               type VARCHAR(50),
                               value FLOAT
);

-- ==========================================
-- 2. TẠO CÁC BẢNG CÓ KHÓA NGOẠI (FOREIGN KEY)
-- ==========================================

CREATE TABLE tblRentaling (
                              ID INT PRIMARY KEY AUTO_INCREMENT,
                              rentalDate DATE,
                              note VARCHAR(250),
                              tblStaffID INT,
                              tblCustomerID INT,
                              FOREIGN KEY (tblStaffID) REFERENCES tblStaff(ID),
                              FOREIGN KEY (tblCustomerID) REFERENCES tblCustomer(ID)
);

CREATE TABLE tblBill (
                         ID INT PRIMARY KEY AUTO_INCREMENT,
                         paymentDate DATE,
                         totalAmount FLOAT,
                         paymentType VARCHAR(50),
                         note VARCHAR(250),
                         tblStaffID INT,
                         FOREIGN KEY (tblStaffID) REFERENCES tblStaff(ID)
);

CREATE TABLE tblRentalCollateral (
                                     ID INT PRIMARY KEY AUTO_INCREMENT,
                                     amount FLOAT,
                                     quantity INT,
                                     note VARCHAR(250),
                                     tblRentalingID INT,
                                     tblCollateralID INT,
                                     FOREIGN KEY (tblRentalingID) REFERENCES tblRentaling(ID),
                                     FOREIGN KEY (tblCollateralID) REFERENCES tblCollateral(ID)
);

CREATE TABLE tblRentedCostume (
                                  ID INT PRIMARY KEY AUTO_INCREMENT,
                                  rentalDate DATE,
                                  expectedReturnDate DATE,
                                  pricePerDay FLOAT,
                                  quantity INT,
                                  note VARCHAR(250),
                                  tblCostumeID INT,
                                  tblRentalingID INT,
                                  FOREIGN KEY (tblCostumeID) REFERENCES tblCostume(ID),
                                  FOREIGN KEY (tblRentalingID) REFERENCES tblRentaling(ID)
);

CREATE TABLE tblRentalError (
                                ID INT PRIMARY KEY AUTO_INCREMENT,
                                note VARCHAR(250),
                                tblRentedCostumeID INT,
                                tblErrorID INT,
                                FOREIGN KEY (tblRentedCostumeID) REFERENCES tblRentedCostume(ID),
                                FOREIGN KEY (tblErrorID) REFERENCES tblError(ID)
);

CREATE TABLE tblReturnCostume (
                                  ID INT PRIMARY KEY AUTO_INCREMENT,
                                  quantity INT,
                                  returnDate DATE,
                                  note VARCHAR(250),
                                  tblRentedCostumeID INT,
                                  tblBillID INT,
                                  FOREIGN KEY (tblRentedCostumeID) REFERENCES tblRentedCostume(ID),
                                  FOREIGN KEY (tblBillID) REFERENCES tblBill(ID)
);

CREATE TABLE tblReturnError (
                                ID INT PRIMARY KEY AUTO_INCREMENT,
                                actualFine FLOAT,
                                note VARCHAR(250),
                                ReturnCostumeID INT,
                                tblErrorID INT,
                                FOREIGN KEY (ReturnCostumeID) REFERENCES tblReturnCostume(ID),
                                FOREIGN KEY (tblErrorID) REFERENCES tblError(ID)
);

CREATE TABLE tblReturnCollateral (
                                     ID INT PRIMARY KEY AUTO_INCREMENT,
                                     returnedAmount FLOAT,
                                     remainingAmount FLOAT,
                                     note VARCHAR(250),
                                     status VARCHAR(50),
                                     returnDate DATE,
                                     tblRentalCollateralID INT,
                                     tblBillID INT,
                                     FOREIGN KEY (tblRentalCollateralID) REFERENCES tblRentalCollateral(ID),
                                     FOREIGN KEY (tblBillID) REFERENCES tblBill(ID)
);