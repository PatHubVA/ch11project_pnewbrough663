-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 17, 2025 at 11:10 PM
-- Server version: 8.0.44
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `taus_data`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_getStudentByEmail` (IN `userEmail` VARCHAR(100))   BEGIN
    SELECT * FROM tbl_student
    WHERE email = userEmail;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_getStudents` ()   BEGIN
    SELECT * FROM tbl_student;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertStudent` (IN `fn` VARCHAR(50), IN `ln` VARCHAR(50), IN `em` VARCHAR(100))   BEGIN
    INSERT INTO tbl_student(firstName, lastName, email)
    VALUES(fn, ln, em);
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_class`
--

CREATE TABLE `tbl_class` (
  `classID` int NOT NULL,
  `className` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `location` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_class`
--

INSERT INTO `tbl_class` (`classID`, `className`, `location`) VALUES
(1, 'Computer Science', '111'),
(2, 'Art', '205'),
(3, 'Networking', '303');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_student`
--

CREATE TABLE `tbl_student` (
  `studentID` int UNSIGNED NOT NULL,
  `firstName` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `lastName` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_student`
--

INSERT INTO `tbl_student` (`studentID`, `firstName`, `lastName`, `email`) VALUES
(3, 'Pat', 'Newbough', 'pat@gmail.com'),
(4, 'Crystal', 'Doe', 'Crys123@nomail.com'),
(5, 'Robert', 'Davis', 'robert@example.com'),
(15, 'Pat', 'Newbrough', 'pat@example.com');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_student_class`
--

CREATE TABLE `tbl_student_class` (
  `studentID` int UNSIGNED NOT NULL,
  `classID` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_student_class`
--

INSERT INTO `tbl_student_class` (`studentID`, `classID`) VALUES
(3, 2),
(4, 1),
(5, 3),
(3, 2);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_classes`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_classes` (
`className` varchar(100)
,`email` varchar(100)
,`firstName` varchar(50)
,`lastName` varchar(50)
,`location` varchar(100)
,`studentID` int unsigned
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_class`
--
ALTER TABLE `tbl_class`
  ADD PRIMARY KEY (`classID`);

--
-- Indexes for table `tbl_student`
--
ALTER TABLE `tbl_student`
  ADD PRIMARY KEY (`studentID`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `tbl_student_class`
--
ALTER TABLE `tbl_student_class`
  ADD KEY `studentID` (`studentID`),
  ADD KEY `classID` (`classID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_student`
--
ALTER TABLE `tbl_student`
  MODIFY `studentID` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_classes`
--
DROP TABLE IF EXISTS `vw_student_classes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_student_classes`  AS SELECT `s`.`studentID` AS `studentID`, `s`.`firstName` AS `firstName`, `s`.`lastName` AS `lastName`, `s`.`email` AS `email`, `c`.`className` AS `className`, `c`.`location` AS `location` FROM ((`tbl_student` `s` join `tbl_student_class` `sc` on((`s`.`studentID` = `sc`.`studentID`))) join `tbl_class` `c` on((`sc`.`classID` = `c`.`classID`))) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_student_class`
--
ALTER TABLE `tbl_student_class`
  ADD CONSTRAINT `tbl_student_class_ibfk_1` FOREIGN KEY (`classID`) REFERENCES `tbl_class` (`classID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `tbl_student_class_ibfk_2` FOREIGN KEY (`studentID`) REFERENCES `tbl_student` (`studentID`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
