-- phpMyAdmin SQL Dump
-- version 5.2.1-1.fc38
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 25, 2023 at 08:30 AM
-- Server version: 10.5.22-MariaDB
-- PHP Version: 8.2.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `maakonnad`
--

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
  `vanus` int(3) NOT NULL,
  `pikkus` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `inimesed`
--

INSERT INTO `inimesed` (`eesnimi`, `perenimi`, `synniaasta`, `synnilinn`, `sugu`, `vanus`, `pikkus`) VALUES
('Erik', 'Kask', 1998, 'Tartu', 'M', 25, 0),
('Liisa', 'Lepp', 2001, 'Pärnu', 'N', 22, 120),
('Andres', 'Karu', 1999, 'Narva', 'M', 24, 125),
('Kadri', 'Kukk', 2002, 'Tallinn', 'N', 21, 145),
('Jaan', 'Tamm', 1997, 'Viljandi', 'M', 26, 223),
('Kairi', 'Põder', 2003, 'Tartu', 'N', 20, 234),
('Mihkel', 'Pärn', 1995, 'Tallinn', 'M', 28, 126),
('Laura', 'Lille', 2004, 'Pärnu', 'N', 19, 234),
('Markus', 'Kuusk', 1996, 'Tartu', 'M', 27, 215),
('Erkki', 'Kask', 1998, 'Tartu', 'M', 25, 0),
('Maris', 'Lepp', 2001, 'Pärnu', 'N', 22, 120),
('Andres', 'Artur', 1999, 'Narva', 'M', 24, 125),
('Kadri', 'Kaupmees', 2002, 'Tallinn', 'N', 21, 145),
('Jaan', 'Klamber', 1997, 'Viljandi', 'M', 26, 223),
('Kairi', 'Siga', 2003, 'Tartu', 'N', 20, 234),
('Mihkel', 'Tamm', 1995, 'Tallinn', 'M', 28, 126);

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
-- Indexes for table `maakonnad`
--
ALTER TABLE `maakonnad`
  ADD PRIMARY KEY (`maakonna_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
