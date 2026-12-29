-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 29, 2026 at 11:22 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `students_league_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `echipe`
--

CREATE TABLE `echipe` (
  `EchipaID` int(11) NOT NULL,
  `CapitanID` int(11) DEFAULT NULL,
  `NumeEchipa` varchar(120) NOT NULL,
  `PuncteFotbal` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `echipe`
--

INSERT INTO `echipe` (`EchipaID`, `CapitanID`, `NumeEchipa`, `PuncteFotbal`) VALUES
(1, 4, 'ACS Titans', 12),
(2, 4, 'FMI Eagles', 9),
(3, 6, 'CSIE Sharks', 7),
(4, 8, 'IE Sparks', 6),
(5, 10, 'UNEFS Lions', 10),
(6, 12, 'Drept Falcons', 4),
(7, 14, 'UPB Wolves', 3),
(8, 15, 'Unibuc Owls', 1),
(9, 4, 'Universitatea', 0);

-- --------------------------------------------------------

--
-- Table structure for table `echipe_sporturi`
--

CREATE TABLE `echipe_sporturi` (
  `EchipaID` int(11) NOT NULL,
  `SportID` int(11) NOT NULL,
  `TipFaza` enum('Preliminarii','Eliminatorii') NOT NULL,
  `Puncte` int(11) NOT NULL DEFAULT 0,
  `MeciuriJucate` int(11) NOT NULL DEFAULT 0,
  `Victorii` int(11) NOT NULL DEFAULT 0,
  `Egaluri` int(11) NOT NULL DEFAULT 0,
  `Infrangeri` int(11) NOT NULL DEFAULT 0,
  `DataActualizare` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `echipe_sporturi`
--

INSERT INTO `echipe_sporturi` (`EchipaID`, `SportID`, `TipFaza`, `Puncte`, `MeciuriJucate`, `Victorii`, `Egaluri`, `Infrangeri`, `DataActualizare`) VALUES
(1, 1, 'Preliminarii', 3, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(1, 1, 'Eliminatorii', 3, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(1, 2, 'Preliminarii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(1, 2, 'Eliminatorii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(1, 4, 'Preliminarii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(1, 4, 'Eliminatorii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(1, 5, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(1, 6, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(2, 1, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(2, 2, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(2, 3, 'Preliminarii', 3, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(2, 3, 'Eliminatorii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(2, 6, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(3, 1, 'Preliminarii', 1, 1, 0, 1, 0, '2026-12-29 09:10:59'),
(3, 2, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(3, 4, 'Preliminarii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(3, 4, 'Eliminatorii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(3, 6, 'Preliminarii', 5, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(4, 1, 'Preliminarii', 1, 1, 0, 1, 0, '2026-12-29 09:10:59'),
(4, 2, 'Preliminarii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(4, 3, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(4, 5, 'Preliminarii', 1, 1, 0, 1, 0, '2026-12-29 09:10:59'),
(5, 1, 'Preliminarii', 3, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(5, 1, 'Eliminatorii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(5, 2, 'Preliminarii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(5, 2, 'Eliminatorii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(5, 3, 'Preliminarii', 3, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(5, 3, 'Eliminatorii', 3, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(5, 5, 'Preliminarii', 2, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(5, 6, 'Preliminarii', 5, 1, 1, 0, 0, '2026-12-29 09:10:59'),
(6, 1, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(6, 2, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(6, 4, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(7, 1, 'Preliminarii', 1, 1, 0, 1, 0, '2026-12-29 09:10:59'),
(7, 3, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59'),
(7, 5, 'Preliminarii', 1, 1, 0, 1, 0, '2026-12-29 09:10:59'),
(8, 1, 'Preliminarii', 1, 1, 0, 1, 0, '2026-12-29 09:10:59'),
(8, 4, 'Preliminarii', 0, 1, 0, 0, 1, '2026-12-29 09:10:59');

-- --------------------------------------------------------

--
-- Table structure for table `facultati`
--

CREATE TABLE `facultati` (
  `FacultateID` int(11) NOT NULL,
  `NumeFacultate` varchar(150) NOT NULL,
  `Universitate` varchar(150) NOT NULL,
  `StradaFacultate` varchar(120) DEFAULT NULL,
  `NumarFacultate` varchar(20) DEFAULT NULL,
  `TelefonFacultate` varchar(25) DEFAULT NULL,
  `EmailFacultate` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `facultati`
--

INSERT INTO `facultati` (`FacultateID`, `NumeFacultate`, `Universitate`, `StradaFacultate`, `NumarFacultate`, `TelefonFacultate`, `EmailFacultate`) VALUES
(1, 'Automatica si Calculatoare', 'Universitatea Politehnica din Bucuresti', 'Splaiul Independentei', '313', '0214029100', 'secretariat@acs.upb.ro'),
(2, 'Matematica si Informatica', 'Universitatea din Bucuresti', 'Strada Academiei', '14', '0213143508', 'contact@fmi.unibuc.ro'),
(3, ' Cibernetica, Statistica si Informatica Economica', 'ASE Bucuresti', 'Calea Dorobanti', '15-17', '0213191900', 'csie@ase.ro'),
(4, 'Inginerie Electrica', 'Universitatea Politehnica din Bucuresti', 'Splaiul Independentei', '313', '0214029111', 'ie@upb.ro'),
(5, 'Educatie Fizica si Sport', 'UNEFS Bucuresti', 'Strada Constantin Noica', '140', '0213164107', 'secretariat@unefs.ro'),
(6, 'Drept', 'Universitatea din Bucuresti', 'Bulevardul Mihail Kogalniceanu', '36-46', '0213159195', 'drept@unibuc.ro');

-- --------------------------------------------------------

--
-- Table structure for table `faze`
--

CREATE TABLE `faze` (
  `FazaID` int(11) NOT NULL,
  `Nume` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faze`
--

INSERT INTO `faze` (`FazaID`, `Nume`) VALUES
(5, 'Finala'),
(2, 'Optimi'),
(1, 'Preliminarii'),
(4, 'Semifinale'),
(3, 'Sferturi');

-- --------------------------------------------------------

--
-- Table structure for table `meciuri`
--

CREATE TABLE `meciuri` (
  `MeciID` int(11) NOT NULL,
  `SportID` int(11) NOT NULL,
  `FazaID` int(11) NOT NULL,
  `Echipa1ID` int(11) DEFAULT NULL,
  `Echipa2ID` int(11) DEFAULT NULL,
  `ScorEchipa1` int(11) DEFAULT NULL,
  `ScorEchipa2` int(11) DEFAULT NULL,
  `OraIncepere` time DEFAULT NULL,
  `OraSfarsit` time DEFAULT NULL,
  `Locatie` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meciuri`
--

INSERT INTO `meciuri` (`MeciID`, `SportID`, `FazaID`, `Echipa1ID`, `Echipa2ID`, `ScorEchipa1`, `ScorEchipa2`, `OraIncepere`, `OraSfarsit`, `Locatie`) VALUES
(1, 1, 1, 1, 2, 3, 1, '09:00:00', '10:15:00', 'Terenul Sintetic UPB'),
(2, 1, 1, 3, 4, 2, 2, '10:30:00', '11:45:00', 'Terenul Sintetic UPB'),
(3, 1, 1, 5, 6, 4, 0, '12:00:00', '13:15:00', 'Terenul Sintetic UPB'),
(4, 1, 1, 7, 8, 1, 1, '13:30:00', '14:45:00', 'Terenul Sintetic UPB'),
(7, 2, 1, 1, 3, 68, 61, '09:30:00', '10:45:00', 'Sala Polivalenta UPB'),
(8, 2, 1, 2, 5, 54, 60, '11:00:00', '12:15:00', 'Sala Polivalenta UPB'),
(9, 2, 1, 4, 6, 72, 50, '12:30:00', '13:45:00', 'Sala Polivalenta UPB'),
(11, 3, 1, 2, 4, 2, 1, '10:00:00', '11:30:00', 'Sala Sporturilor UNEFS'),
(12, 3, 1, 5, 7, 2, 0, '11:45:00', '13:00:00', 'Sala Sporturilor UNEFS'),
(14, 4, 1, 1, 6, 3, 0, '09:00:00', '09:45:00', 'Sala Tenis de Masa CSIE'),
(15, 4, 1, 3, 8, 3, 1, '10:00:00', '10:45:00', 'Sala Tenis de Masa CSIE'),
(17, 5, 1, 5, 1, 24, 22, '10:15:00', '11:30:00', 'Sala Rapid'),
(18, 5, 1, 4, 7, 19, 19, '12:00:00', '13:15:00', 'Sala Rapid'),
(20, 6, 1, 1, 5, 1, 2, '08:00:00', '09:15:00', 'Parcul Herastrau - Start Nord'),
(21, 6, 1, 2, 3, 3, 4, '08:00:00', '09:15:00', 'Parcul Herastrau - Start Nord'),
(22, 1, 3, 1, 2, 3, 1, '09:00:00', '10:00:00', 'Terenul Sintetic UPB'),
(23, 1, 3, 5, 6, 4, 0, '10:15:00', '11:15:00', 'Terenul Sintetic UPB'),
(24, 1, 3, 3, 4, 2, 1, '11:30:00', '12:30:00', 'Terenul Sintetic UPB'),
(25, 1, 3, 7, 8, 2, 2, '12:45:00', '13:45:00', 'Terenul Sintetic UPB'),
(26, 1, 4, 1, 5, 2, 1, '15:00:00', '16:15:00', 'Stadionul Regie'),
(27, 1, 4, 3, 7, NULL, NULL, '16:30:00', '17:45:00', 'Stadionul Regie'),
(28, 1, 5, 1, NULL, NULL, NULL, '19:00:00', '20:30:00', 'Stadionul Regie'),
(29, 2, 3, 1, 3, 68, 61, '09:00:00', '10:15:00', 'Sala Polivalenta UPB'),
(30, 2, 3, 2, 5, 54, 60, '10:30:00', '11:45:00', 'Sala Polivalenta UPB'),
(31, 2, 3, 4, 6, 72, 50, '12:00:00', '13:15:00', 'Sala Polivalenta UPB'),
(32, 2, 3, 7, 8, 63, 58, '13:30:00', '14:45:00', 'Sala Polivalenta UPB'),
(33, 2, 4, 1, 5, 64, 59, '15:30:00', '16:45:00', 'Sala Polivalenta UPB'),
(34, 2, 4, 4, 7, 70, 66, '17:00:00', '18:15:00', 'Sala Polivalenta UPB'),
(35, 2, 5, 1, 4, NULL, NULL, '19:15:00', '20:45:00', 'Sala Polivalenta UPB'),
(36, 3, 3, 1, 6, 2, 0, '09:30:00', '10:45:00', 'Sala Sporturilor UNEFS'),
(37, 3, 3, 2, 4, 2, 1, '11:00:00', '12:15:00', 'Sala Sporturilor UNEFS'),
(38, 3, 3, 5, 7, 2, 0, '12:30:00', '13:45:00', 'Sala Sporturilor UNEFS'),
(39, 3, 3, 3, 8, 2, 1, '14:00:00', '15:15:00', 'Sala Sporturilor UNEFS'),
(40, 3, 4, 1, 2, 2, 0, '16:00:00', '17:15:00', 'Sala Sporturilor UNEFS'),
(41, 3, 4, 5, 3, 1, 2, '17:30:00', '18:45:00', 'Sala Sporturilor UNEFS'),
(42, 3, 5, 1, 3, NULL, NULL, '19:30:00', '21:00:00', 'Sala Sporturilor UNEFS'),
(43, 4, 3, 1, 6, 3, 0, '09:00:00', '09:45:00', 'Sala Tenis de Masa CSIE'),
(44, 4, 3, 2, 7, 3, 1, '09:50:00', '10:35:00', 'Sala Tenis de Masa CSIE'),
(45, 4, 3, 3, 8, 3, 1, '10:40:00', '11:25:00', 'Sala Tenis de Masa CSIE'),
(46, 4, 3, 4, 5, 1, 3, '11:30:00', '12:15:00', 'Sala Tenis de Masa CSIE'),
(47, 4, 4, 1, 2, 3, 1, '13:00:00', '13:45:00', 'Sala Tenis de Masa CSIE'),
(48, 4, 4, 3, 5, 3, 2, '13:50:00', '14:35:00', 'Sala Tenis de Masa CSIE'),
(49, 4, 5, 1, 3, 3, 2, '15:15:00', '16:15:00', 'Sala Tenis de Masa CSIE'),
(50, 5, 3, 1, 2, 26, 21, '09:30:00', '10:45:00', 'Sala Rapid'),
(51, 5, 3, 5, 6, 28, 19, '11:00:00', '12:15:00', 'Sala Rapid'),
(52, 5, 3, 4, 7, 19, 19, '12:30:00', '13:45:00', 'Sala Rapid'),
(53, 5, 3, 3, 8, 25, 20, '14:00:00', '15:15:00', 'Sala Rapid'),
(54, 5, 4, 1, 5, 24, 22, '16:00:00', '17:15:00', 'Sala Rapid'),
(55, 5, 4, 4, 3, NULL, NULL, '17:30:00', '18:45:00', 'Sala Rapid'),
(56, 5, 5, 1, 4, NULL, NULL, '19:30:00', '20:45:00', 'Sala Rapid'),
(57, 6, 3, 1, 6, 1, 6, '08:00:00', '08:45:00', 'Parcul Herastrau - Start Nord'),
(58, 6, 3, 2, 5, 3, 2, '08:50:00', '09:35:00', 'Parcul Herastrau - Start Nord'),
(59, 6, 3, 3, 8, 4, 8, '09:40:00', '10:25:00', 'Parcul Herastrau - Start Nord'),
(60, 6, 3, 4, 7, 5, 7, '10:30:00', '11:15:00', 'Parcul Herastrau - Start Nord'),
(61, 6, 4, 1, 2, 1, 3, '12:00:00', '12:45:00', 'Parcul Herastrau - Start Nord'),
(62, 6, 4, 3, 4, 2, 4, '12:50:00', '13:35:00', 'Parcul Herastrau - Start Nord'),
(63, 6, 5, 1, 3, NULL, NULL, '14:30:00', '15:30:00', 'Parcul Herastrau - Start Nord');

-- --------------------------------------------------------

--
-- Table structure for table `sporturi`
--

CREATE TABLE `sporturi` (
  `SportID` int(11) NOT NULL,
  `NumeCompetitie` varchar(120) NOT NULL,
  `ImagineUrl` varchar(255) DEFAULT NULL,
  `DataDesfasurare` date NOT NULL,
  `Reguli` text DEFAULT NULL,
  `PuncteCastig` int(11) NOT NULL DEFAULT 3,
  `PuncteEgal` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sporturi`
--

INSERT INTO `sporturi` (`SportID`, `NumeCompetitie`, `ImagineUrl`, `DataDesfasurare`, `Reguli`, `PuncteCastig`, `PuncteEgal`) VALUES
(1, 'Fotbal', './images/sports/football.webp', '2026-05-10', '2 reprize a cate 30 de minute, 7 jucatori pe teren, fara ofsaid.', 3, 1),
(2, 'Baschet', './images/sports/basketball.jpg', '2026-05-11', '4 sferturi a cate 10 minute, reguli FIBA 3x3 / 5x5.', 2, 1),
(3, 'Volei', './images/sports/volleyball.jpg', '2026-05-12', 'Se joaca cel mai bun din 3 seturi pana la 25 de puncte.', 3, 0),
(4, 'Ping-Pong', './images/sports/table-tennis.jpg', '2026-05-13', 'Meciuri de simplu si dublu, seturi pana la 11 puncte.', 2, 0),
(5, 'Handbal', './images/sports/handball.jpg', '2026-05-14', '2 reprize a cate 20 de minute, reguli standard.', 2, 1),
(6, 'Cross', './images/sports/cross-country.jpeg', '2026-05-15', 'Traseu de 5 km in parc, punctaj pe locul obtinut.', 5, 0);

-- --------------------------------------------------------

--
-- Table structure for table `studenti`
--

CREATE TABLE `studenti` (
  `StudentID` int(11) NOT NULL,
  `EchipaID` int(11) DEFAULT NULL,
  `FacultateID` int(11) DEFAULT NULL,
  `Nume` varchar(80) NOT NULL,
  `Prenume` varchar(80) NOT NULL,
  `CNP` varchar(13) NOT NULL,
  `Sex` enum('M','F') NOT NULL,
  `DataNasterii` date DEFAULT NULL,
  `Telefon` varchar(25) DEFAULT NULL,
  `Email` varchar(120) NOT NULL,
  `Parola` varchar(255) NOT NULL,
  `Strada` varchar(120) DEFAULT NULL,
  `Numar` varchar(20) DEFAULT NULL,
  `Judet` varchar(80) DEFAULT NULL,
  `Oras` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `studenti`
--

INSERT INTO `studenti` (`StudentID`, `EchipaID`, `FacultateID`, `Nume`, `Prenume`, `CNP`, `Sex`, `DataNasterii`, `Telefon`, `Email`, `Parola`, `Strada`, `Numar`, `Judet`, `Oras`) VALUES
(1, 1, 1, 'Popescu', 'Sorin', '5030412400112', 'F', '2003-04-12', '0721111001', 'andrei.popescu@stud.ro', 'parola123', 'Splaiul Independentei', '290', 'Bucuresti', 'Sector 6'),
(2, 1, 1, 'Ionescu', 'Mihai', '5040219400123', 'M', '2004-02-19', '0721111002', 'mihai.ionescu@stud.ro', 'parola123', 'Iuliu Maniu', '65', 'Bucuresti', 'Sector 6'),
(3, 1, 1, 'Dumitru', 'Elena', '6030905400134', 'F', '2003-09-05', '0721111003', 'elena.dumitru@stud.ro', 'parola123', 'Virtutii', '18', 'Bucuresti', 'Sector 6'),
(4, 2, 2, 'Stan', 'Radu', '5021123400145', 'M', '2002-11-23', '0721111004', 'radu.stan@stud.ro', 'parola123', 'Bulevardul Regina Elisabeta', '4', 'Bucuresti', 'Sector 1'),
(5, 2, 2, 'Georgescu', 'Ioana', '6040614400156', 'F', '2004-06-14', '0721111005', 'ioana.georgescu@stud.ro', 'parola123', 'Calea Victoriei', '112', 'Bucuresti', 'Sector 1'),
(6, 3, 3, 'Marin', 'Cristian', '5030108400167', 'M', '2003-01-08', '0721111006', 'cristian.marin@stud.ro', 'parola123', 'Calea Dorobanti', '24', 'Bucuresti', 'Sector 1'),
(7, 3, 3, 'Tudor', 'Ana', '6021230400178', 'F', '2002-12-30', '0721111007', 'ana.tudor@stud.ro', 'parola123', 'Stefan cel Mare', '52', 'Bucuresti', 'Sector 2'),
(8, 4, 4, 'Stoica', 'Vlad', '5040817400189', 'M', '2004-08-17', '0721111008', 'vlad.stoica@stud.ro', 'parola123', 'Uverturii', '91', 'Bucuresti', 'Sector 6'),
(9, 4, 4, 'Dobre', 'Maria', '6030327400190', 'F', '2003-03-27', '0721111009', 'maria.dobre@stud.ro', 'parola123', 'Gorjului', '12', 'Bucuresti', 'Sector 6'),
(10, 5, 5, 'Nistor', 'Alexandru', '5010515400201', 'M', '2001-05-15', '0721111010', 'alex.nistor@stud.ro', 'parola123', 'Constantin Noica', '140', 'Bucuresti', 'Sector 6'),
(11, 5, 5, 'Lazar', 'Bianca', '6041002400212', 'F', '2004-10-02', '0721111011', 'bianca.lazar@stud.ro', 'parola123', 'Plevnei', '88', 'Bucuresti', 'Sector 1'),
(12, 6, 6, 'Matei', 'Stefan', '5020721400223', 'M', '2002-07-21', '0721111012', 'stefan.matei@stud.ro', 'parola123', 'Eroilor', '15', 'Bucuresti', 'Sector 5'),
(13, 6, 6, 'Rusu', 'Larisa', '6031211400234', 'F', '2003-12-11', '0721111013', 'larisa.rusu@stud.ro', 'parola123', 'Tineretului', '7', 'Bucuresti', 'Sector 4'),
(14, 7, 1, 'Moldovan', 'Darius', '5040129400245', 'M', '2004-01-29', '0721111014', 'darius.moldovan@stud.ro', 'parola123', 'Lujerului', '33', 'Bucuresti', 'Sector 6'),
(15, 8, 2, 'Barbu', 'Teodora', '6020504400256', 'F', '2002-05-04', '0721111015', 'teodora.barbu@stud.ro', 'parola123', 'Universitatii', '3', 'Bucuresti', 'Sector 1'),
(16, NULL, 3, 'Enache', 'Paul', '5030618400267', 'M', '2003-06-18', '0721111016', 'paul.enache@stud.ro', 'parola123', 'Colentina', '49', 'Bucuresti', 'Sector 2');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `echipe`
--
ALTER TABLE `echipe`
  ADD PRIMARY KEY (`EchipaID`),
  ADD UNIQUE KEY `uq_echipe_nume` (`NumeEchipa`),
  ADD KEY `fk_echipe_capitan` (`CapitanID`);

--
-- Indexes for table `echipe_sporturi`
--
ALTER TABLE `echipe_sporturi`
  ADD PRIMARY KEY (`EchipaID`,`SportID`,`TipFaza`),
  ADD KEY `idx_es_sport_tip` (`SportID`,`TipFaza`);

--
-- Indexes for table `facultati`
--
ALTER TABLE `facultati`
  ADD PRIMARY KEY (`FacultateID`);

--
-- Indexes for table `faze`
--
ALTER TABLE `faze`
  ADD PRIMARY KEY (`FazaID`),
  ADD UNIQUE KEY `uq_faze_nume` (`Nume`);

--
-- Indexes for table `meciuri`
--
ALTER TABLE `meciuri`
  ADD PRIMARY KEY (`MeciID`),
  ADD KEY `idx_meciuri_sport` (`SportID`),
  ADD KEY `idx_meciuri_faza` (`FazaID`),
  ADD KEY `idx_meciuri_echipa1` (`Echipa1ID`),
  ADD KEY `idx_meciuri_echipa2` (`Echipa2ID`);

--
-- Indexes for table `sporturi`
--
ALTER TABLE `sporturi`
  ADD PRIMARY KEY (`SportID`),
  ADD UNIQUE KEY `uq_sporturi_nume` (`NumeCompetitie`);

--
-- Indexes for table `studenti`
--
ALTER TABLE `studenti`
  ADD PRIMARY KEY (`StudentID`),
  ADD UNIQUE KEY `uq_studenti_email` (`Email`),
  ADD UNIQUE KEY `uq_studenti_cnp` (`CNP`),
  ADD KEY `idx_studenti_echipa` (`EchipaID`),
  ADD KEY `idx_studenti_facultate` (`FacultateID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `echipe`
--
ALTER TABLE `echipe`
  MODIFY `EchipaID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `facultati`
--
ALTER TABLE `facultati`
  MODIFY `FacultateID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `faze`
--
ALTER TABLE `faze`
  MODIFY `FazaID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `meciuri`
--
ALTER TABLE `meciuri`
  MODIFY `MeciID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `sporturi`
--
ALTER TABLE `sporturi`
  MODIFY `SportID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `studenti`
--
ALTER TABLE `studenti`
  MODIFY `StudentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `echipe`
--
ALTER TABLE `echipe`
  ADD CONSTRAINT `fk_echipe_capitan` FOREIGN KEY (`CapitanID`) REFERENCES `studenti` (`StudentID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `echipe_sporturi`
--
ALTER TABLE `echipe_sporturi`
  ADD CONSTRAINT `fk_es_echipa` FOREIGN KEY (`EchipaID`) REFERENCES `echipe` (`EchipaID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_es_sport` FOREIGN KEY (`SportID`) REFERENCES `sporturi` (`SportID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `meciuri`
--
ALTER TABLE `meciuri`
  ADD CONSTRAINT `fk_meciuri_echipa1` FOREIGN KEY (`Echipa1ID`) REFERENCES `echipe` (`EchipaID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_meciuri_echipa2` FOREIGN KEY (`Echipa2ID`) REFERENCES `echipe` (`EchipaID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_meciuri_faza` FOREIGN KEY (`FazaID`) REFERENCES `faze` (`FazaID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_meciuri_sport` FOREIGN KEY (`SportID`) REFERENCES `sporturi` (`SportID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `studenti`
--
ALTER TABLE `studenti`
  ADD CONSTRAINT `fk_studenti_echipa` FOREIGN KEY (`EchipaID`) REFERENCES `echipe` (`EchipaID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_studenti_facultate` FOREIGN KEY (`FacultateID`) REFERENCES `facultati` (`FacultateID`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
