-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 07:23 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `regionalairline`
--

-- --------------------------------------------------------

--
-- Table structure for table `crewfamilymember`
--

CREATE TABLE `crewfamilymember` (
  `FamilyMemberID` int(11) NOT NULL,
  `EmpID` int(11) NOT NULL,
  `MemberName` varchar(120) NOT NULL,
  `Sex` char(1) NOT NULL,
  `BDate` date NOT NULL
) ;

--
-- Dumping data for table `crewfamilymember`
--

INSERT INTO `crewfamilymember` (`FamilyMemberID`, `EmpID`, `MemberName`, `Sex`, `BDate`) VALUES
(1, 100420, 'Nourhan Adel Younis', 'F', '1995-02-05'),
(4, 100633, 'Youssef Ramy Adel', 'M', '2015-01-26'),
(5, 100633, 'Ali Ramy Adel', 'M', '2018-03-30'),
(6, 100633, 'Salwa Adel Kamal', 'F', '1990-05-16'),
(7, 100714, 'Nada Sherif Naguib', 'F', '2010-09-15'),
(8, 100714, 'Kareem Sherif Naguib', 'M', '2012-06-22');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `DeptID` int(11) NOT NULL,
  `DeptName` varchar(100) NOT NULL,
  `MgrEmpID` int(11) DEFAULT NULL,
  `MgrStartDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`DeptID`, `DeptName`, `MgrEmpID`, `MgrStartDate`) VALUES
(10, 'Operations', 200100, '2026-12-15'),
(20, 'Customer Service', 100512, '2016-03-01'),
(30, 'Maintenance', 100714, '2016-06-01'),
(40, 'Ground Handling', 200100, '2026-11-01'),
(100, 'Billing', 200200, '2026-12-31');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `EmpID` int(11) NOT NULL,
  `FName` varchar(50) NOT NULL,
  `LName` varchar(50) NOT NULL,
  `BDate` date NOT NULL,
  `Address` varchar(200) NOT NULL,
  `Sex` char(1) NOT NULL,
  `Salary` decimal(10,2) NOT NULL,
  `SuperEmpID` int(11) DEFAULT NULL,
  `DeptID` int(11) DEFAULT NULL
) ;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`EmpID`, `FName`, `LName`, `BDate`, `Address`, `Sex`, `Salary`, `SuperEmpID`, `DeptID`) VALUES
(100201, 'Yasser', 'Adel', '1968-03-05', '12 Talaat Harb St, Cairo', 'M', 3200.00, NULL, NULL),
(100420, 'Heba', 'Younis', '1988-11-02', '27 Al-Nasr Rd, Cairo', 'F', 1500.00, 200100, 10),
(100512, 'Dalia', 'Kamal', '1980-09-20', '5 Corniche St, Alexandria', 'F', 2100.00, 100201, 20),
(100633, 'Ramy', 'Adel', '1992-04-08', '31 Abu Qir St, Alexandria', 'M', 1200.00, 100512, 20),
(100714, 'Sherif', 'Naguib', '1972-01-17', '44 El-Nasr St, Hurghada', 'M', 2600.00, 100201, 30),
(100825, 'Mona', 'Farouk', '1990-06-25', '3 Sheraton Rd, Hurghada', 'F', 1400.00, 100714, 30),
(100936, 'Tarek', 'Samir', '1985-12-12', '16 El-Salam St, Cairo', 'M', 1350.00, 100714, 30),
(200100, 'areej', 'mohamed', '2003-01-08', 'mallawi,minya', 'F', 3680.00, 100714, 10),
(200200, 'sara', 'fathy', '2003-12-08', 'assiut', 'F', 0.00, NULL, 30);

-- --------------------------------------------------------

--
-- Table structure for table `flight`
--

CREATE TABLE `flight` (
  `FlightNo` int(11) NOT NULL,
  `FlightName` varchar(100) NOT NULL,
  `Origin` varchar(100) NOT NULL,
  `Destination` varchar(100) NOT NULL,
  `DeptID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flight`
--

INSERT INTO `flight` (`FlightNo`, `FlightName`, `Origin`, `Destination`, `DeptID`) VALUES
(100, 'Nile Explorer', 'Cairo', 'Luxor', 10),
(200, 'Red Sea Link', 'Cairo', 'Hurghada', 10),
(300, 'Delta Connector', 'Alexandria', 'Cairo', 10),
(400, 'Oasis Route', 'Cairo', 'Aswan', 20),
(500, 'Coastal Hop', 'Alexandria', 'Marsa Matrouh', 30),
(600, 'Sinai Shuttle', 'Cairo', 'Sharm El Sheikh', 30),
(700, 'Southern Cross', 'Cairo', 'Aswan', 20);

-- --------------------------------------------------------

--
-- Table structure for table `flightassignment`
--

CREATE TABLE `flightassignment` (
  `EmpID` int(11) NOT NULL,
  `FlightNo` int(11) NOT NULL,
  `HoursPerWeek` int(11) NOT NULL
) ;

--
-- Dumping data for table `flightassignment`
--

INSERT INTO `flightassignment` (`EmpID`, `FlightNo`, `HoursPerWeek`) VALUES
(100420, 100, 40),
(100512, 300, 10),
(100512, 400, 15),
(100512, 700, 15),
(100714, 500, 10),
(100714, 600, 25),
(100825, 300, 10),
(100825, 400, 20),
(100825, 700, 7),
(100936, 300, 6),
(100936, 400, 4),
(100936, 500, 10),
(100936, 600, 20);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `crewfamilymember`
--
ALTER TABLE `crewfamilymember`
  ADD PRIMARY KEY (`FamilyMemberID`),
  ADD KEY `FK_CrewFamilyMember_Employee` (`EmpID`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`DeptID`),
  ADD UNIQUE KEY `UQ_Department_DeptName` (`DeptName`),
  ADD KEY `FK_Department_Manager` (`MgrEmpID`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`EmpID`),
  ADD KEY `FK_Employee_Supervisor` (`SuperEmpID`),
  ADD KEY `FK_Employee_Department` (`DeptID`);

--
-- Indexes for table `flight`
--
ALTER TABLE `flight`
  ADD PRIMARY KEY (`FlightNo`),
  ADD KEY `FK_Flight_Department` (`DeptID`);

--
-- Indexes for table `flightassignment`
--
ALTER TABLE `flightassignment`
  ADD PRIMARY KEY (`EmpID`,`FlightNo`),
  ADD KEY `FK_FlightAssignment_Flight` (`FlightNo`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `crewfamilymember`
--
ALTER TABLE `crewfamilymember`
  ADD CONSTRAINT `FK_CrewFamilyMember_Employee` FOREIGN KEY (`EmpID`) REFERENCES `employee` (`EmpID`);

--
-- Constraints for table `department`
--
ALTER TABLE `department`
  ADD CONSTRAINT `FK_Department_Manager` FOREIGN KEY (`MgrEmpID`) REFERENCES `employee` (`EmpID`);

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `FK_Employee_Department` FOREIGN KEY (`DeptID`) REFERENCES `department` (`DeptID`),
  ADD CONSTRAINT `FK_Employee_Supervisor` FOREIGN KEY (`SuperEmpID`) REFERENCES `employee` (`EmpID`);

--
-- Constraints for table `flight`
--
ALTER TABLE `flight`
  ADD CONSTRAINT `FK_Flight_Department` FOREIGN KEY (`DeptID`) REFERENCES `department` (`DeptID`);

--
-- Constraints for table `flightassignment`
--
ALTER TABLE `flightassignment`
  ADD CONSTRAINT `FK_FlightAssignment_Employee` FOREIGN KEY (`EmpID`) REFERENCES `employee` (`EmpID`),
  ADD CONSTRAINT `FK_FlightAssignment_Flight` FOREIGN KEY (`FlightNo`) REFERENCES `flight` (`FlightNo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
