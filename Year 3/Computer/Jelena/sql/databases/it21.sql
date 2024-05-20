-- phpMyAdmin SQL Dump
-- version 5.2.1-2.fc39
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 09, 2023 at 11:43 AM
-- Server version: 10.5.22-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `IT21`
--

-- --------------------------------------------------------

--
-- Table structure for table `autod`
--

CREATE TABLE `autod` (
  `auto_ID` int(11) NOT NULL,
  `mark` varchar(50) DEFAULT NULL,
  `registrinumber` varchar(6) DEFAULT NULL,
  `tootmisaasta` int(11) DEFAULT NULL,
  `ostja_keskmine_vanus` int(11) DEFAULT NULL,
  `inimese_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `autod`
--

INSERT INTO `autod` (`auto_ID`, `mark`, `registrinumber`, `tootmisaasta`, `ostja_keskmine_vanus`, `inimese_ID`) VALUES
(1, 'Citroen', '568MSR', 2019, 32, 3),
(2, 'Toyota', '123MDS', 2020, 35, 3),
(3, 'Honda', '733SDA', 2018, 31, 4),
(5, 'Chevrolet', '942DGH', 2017, 35, 6),
(6, 'Volkswagen', '237WYR', 2019, 26, 7),
(7, 'BMW', '942HZL', 2022, 27, 8),
(8, 'Mercedes-Benz', '094JKM', 2016, 45, 9),
(9, 'Mercedes-Benz', '063JKR', 2017, 45, 10);

-- --------------------------------------------------------

--
-- Table structure for table `inimesed`
--

CREATE TABLE `inimesed` (
  `eesnimi` varchar(25) NOT NULL,
  `perenimi` varchar(25) NOT NULL,
  `synniaasta` smallint(6) NOT NULL,
  `synnilinn` varchar(25) NOT NULL,
  `sugu` char(1) NOT NULL,
  `pikkus` int(3) NOT NULL,
  `inimese_ID` int(11) NOT NULL,
  `vanus` int(11) GENERATED ALWAYS AS (year(curdate()) - `synniaasta`) VIRTUAL,
  `elukoht` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `inimesed`
--

INSERT INTO `inimesed` (`eesnimi`, `perenimi`, `synniaasta`, `synnilinn`, `sugu`, `pikkus`, `inimese_ID`, `elukoht`) VALUES
('Erik', 'Kask', 1998, 'Tartu', 'M', 0, 1, 7),
('Liisa', 'Lepp', 2001, 'Pärnu', 'N', 120, 2, 12),
('Andres', 'Karu', 1999, 'Narva', 'M', 125, 3, 14),
('Kadri', 'Kukk', 2002, 'Tallinn', 'N', 145, 4, 2),
('Kairi', 'Põder', 2003, 'Tartu', 'N', 234, 6, 7),
('Mihkel', 'Pärn', 1995, 'Tallinn', 'M', 126, 7, 2),
('Laura', 'Lille', 2004, 'Pärnu', 'N', 234, 8, 12),
('Markus', 'Kuusk', 1996, 'Tartu', 'M', 215, 9, 7),
('Erkki', 'Kask', 1998, 'Tartu', 'M', 0, 10, 7),
('Maris', 'Lepp', 2001, 'Pärnu', 'N', 120, 11, 12),
('Andres', 'Artur', 1999, 'Narva', 'M', 125, 12, 14),
('Kadri', 'Kaupmees', 2002, 'Tallinn', 'N', 145, 13, 2),
('Kairi', 'Siga', 2003, 'Tartu', 'N', 234, 15, 7),
('Mihkel', 'Tamm', 1995, 'Tallinn', 'M', 126, 16, 2),
('Rasmus', 'Lepp', 2004, 'Rakvere', 'M', 189, 17, 1),
('Anna', 'Kask', 1990, 'Tallinn', 'N', 165, 18, 2),
('Kalle', 'Võsa', 1985, 'Pärnu', 'M', 176, 19, 12),
('Liis', 'Tamm', 1999, 'Tartu', 'N', 162, 20, 7);

-- --------------------------------------------------------

--
-- Table structure for table `Linnad`
--

CREATE TABLE `Linnad` (
  `linna_ID` int(11) NOT NULL,
  `linn` varchar(50) NOT NULL,
  `rahvaarv` int(11) NOT NULL,
  `maakonna_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Linnad`
--

INSERT INTO `Linnad` (`linna_ID`, `linn`, `rahvaarv`, `maakonna_ID`) VALUES
(1, 'Rakvere', 15000, 3),
(2, 'Tallinn', 458398, 1),
(6, 'Maardu', 15445, 1),
(7, 'Tartu', 97524, 2),
(8, 'Elva', 5720, 2),
(9, 'Viru-Jaagupi', 373, 3),
(10, 'Kuressaare', 13197, 4),
(11, 'Aste alevik', 389, 4),
(12, 'Pärnu', 40000, 5),
(13, 'Kilingi-Nõmme', 1611, 5),
(14, 'Narva', 53875, 6),
(15, 'Püssi', 886, 6),
(16, 'Otepää', 2105, 7),
(17, 'Valga', 12261, 7),
(18, 'Rapla', 5353, 8),
(19, 'Kohila', 3295, 8),
(20, 'Jõgeva', 5224, 9),
(21, 'Mustvee', 1163, 9);

-- --------------------------------------------------------

--
-- Table structure for table `maakonnad`
--

CREATE TABLE `maakonnad` (
  `maakonna_id` int(11) NOT NULL,
  `maakonna_nimi` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `maakonnad`
--

INSERT INTO `maakonnad` (`maakonna_id`, `maakonna_nimi`) VALUES
(1, 'Harjumaa'),
(2, 'Tartumaa'),
(3, 'Lääne-Virumaa'),
(4, 'Saaremaa'),
(5, 'Pärnumaa'),
(6, 'I-Virumaa'),
(7, 'Valgamaa'),
(8, 'Raplamaa'),
(9, 'Jõgevamaa');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `autod`
--
ALTER TABLE `autod`
  ADD PRIMARY KEY (`auto_ID`),
  ADD KEY `FK_autode_omanikud` (`inimese_ID`);

--
-- Indexes for table `inimesed`
--
ALTER TABLE `inimesed`
  ADD PRIMARY KEY (`inimese_ID`),
  ADD KEY `FK_inimesed_elukoht` (`elukoht`);

--
-- Indexes for table `Linnad`
--
ALTER TABLE `Linnad`
  ADD PRIMARY KEY (`linna_ID`),
  ADD KEY `Maakonna arv` (`maakonna_ID`);

--
-- Indexes for table `maakonnad`
--
ALTER TABLE `maakonnad`
  ADD PRIMARY KEY (`maakonna_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `autod`
--
ALTER TABLE `autod`
  MODIFY `auto_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `inimesed`
--
ALTER TABLE `inimesed`
  MODIFY `inimese_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `Linnad`
--
ALTER TABLE `Linnad`
  MODIFY `linna_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `maakonnad`
--
ALTER TABLE `maakonnad`
  MODIFY `maakonna_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `autod`
--
ALTER TABLE `autod`
  ADD CONSTRAINT `FK_autode_omanikud` FOREIGN KEY (`inimese_ID`) REFERENCES `inimesed` (`inimese_ID`) ON DELETE CASCADE;

--
-- Constraints for table `inimesed`
--
ALTER TABLE `inimesed`
  ADD CONSTRAINT `FK_inimesed_elukoht` FOREIGN KEY (`elukoht`) REFERENCES `Linnad` (`linna_ID`);

--
-- Constraints for table `Linnad`
--
ALTER TABLE `Linnad`
  ADD CONSTRAINT `Maakonna arv` FOREIGN KEY (`maakonna_ID`) REFERENCES `maakonnad` (`maakonna_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
