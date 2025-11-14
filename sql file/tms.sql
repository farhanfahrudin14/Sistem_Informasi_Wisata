-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Jun 2023 pada 23.12
-- Versi server: 10.4.24-MariaDB
-- Versi PHP: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tms`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `updationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'admin', 'f925916e2754e5e03f75dd58a5733251', '2017-05-13 11:18:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tblbooking`
--

CREATE TABLE `tblbooking` (
  `BookingId` int(11) NOT NULL,
  `PackageId` int(11) DEFAULT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `FromDate` varchar(100) DEFAULT NULL,
  `ToDate` varchar(100) DEFAULT NULL,
  `Comment` mediumtext DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL,
  `CancelledBy` varchar(5) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tblbooking`
--

INSERT INTO `tblbooking` (`BookingId`, `PackageId`, `UserEmail`, `FromDate`, `ToDate`, `Comment`, `RegDate`, `status`, `CancelledBy`, `UpdationDate`) VALUES
(2, 1, 'anuj@gmail.com', '05/18/2017', '05/31/2017', '\"Lorem ipsum dolor sit amet, cpariatur. Excepteur sint ', '2017-05-13 19:01:10', 2, 'u', '2017-05-13 21:30:23'),
(3, 2, 'anuj@gmail.com', '05/16/2017', '05/31/2017', 'casf esd sg gd gdfh df', '2017-05-13 20:20:01', 2, 'a', '2017-05-13 23:04:40'),
(4, 1, 'anuj@gmail.com', '05/16/2017', '05/31/2017', 'dwef  fwe', '2017-05-13 20:32:54', 2, 'a', '2017-05-13 21:36:39'),
(5, 1, 'anuj@gmail.com', '05/16/2017', '05/31/2017', 'dwef  fwe', '2017-05-13 20:33:17', 2, 'a', '2019-07-20 20:02:42'),
(6, 2, 'anuj@gmail.com', '05/14/2017', '05/24/2017', 'test demo', '2017-05-13 21:18:37', 2, 'a', '2017-05-14 07:58:28'),
(7, 4, 'sarita@gmail.com', '05/26/2017', '05/30/2017', 'est laborum.\" velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.\" velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.', '2017-05-14 05:09:11', 2, 'a', '2017-05-14 07:47:39'),
(8, 2, 'sarita@gmail.com', '05/27/2017', '05/28/2017', 'ubub5u6', '2017-05-14 05:10:24', 2, 'a', '2017-05-14 05:13:03'),
(9, 1, 'demo@test.com', '05/19/2017', '05/21/2017', 'demo test demo test', '2017-05-14 07:45:11', 1, NULL, '2017-05-14 07:47:45'),
(10, 5, 'abc@g.com', '05/22/2017', '05/24/2017', 'test test t test test ttest test ttest test ttest test ttest test ttest test ttest test ttest test ttest test ttest test ttest test ttest test ttest test t', '2017-05-14 07:56:26', 1, NULL, '2017-05-14 07:58:19'),
(11, 4, 'anuj@gmail.com', '2019-07-31', '2019-08-02', 'This is sample text for testing,', '2019-07-20 20:15:35', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tblenquiry`
--

CREATE TABLE `tblenquiry` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `MobileNumber` char(10) DEFAULT NULL,
  `Subject` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `Status` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tblenquiry`
--

INSERT INTO `tblenquiry` (`id`, `FullName`, `EmailId`, `MobileNumber`, `Subject`, `Description`, `PostingDate`, `Status`) VALUES
(1, 'anuj', 'anuj.lpu1@gmail.com', '2354235235', 'The standard Lorem Ipsum passage, used since the 1500s', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum', '2017-05-13 22:23:53', 1),
(2, 'efgegter', 'terterte@gmail.com', '3454353453', 'The standard Lorem Ipsum passage', 'nventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat volup', '2017-05-13 22:27:00', 1),
(3, 'fwerwetrwet', 'fwsfhrtre@hdhdhqw.com', '8888888888', 'erwt wet', 'nventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat volup', '2017-05-13 22:28:11', 1),
(4, 'Test', 'test@gm.com', '4747474747', 'Test', 'iidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiidiid', '2017-05-14 07:54:07', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tblissues`
--

CREATE TABLE `tblissues` (
  `id` int(11) NOT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `Issue` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `AdminRemark` mediumtext DEFAULT NULL,
  `AdminremarkDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tblissues`
--

INSERT INTO `tblissues` (`id`, `UserEmail`, `Issue`, `Description`, `PostingDate`, `AdminRemark`, `AdminremarkDate`) VALUES
(4, 'anuj@gmail.com', 'Cancellation', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco ', '2017-05-13 22:03:33', 'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem. Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam, nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur', '2017-05-13 23:50:40'),
(5, 'sarita@gmail.com', 'Cancellation', 'tbt 3y 34y4 3y3hgg34t', '2017-05-14 05:12:14', 'sg sd gs g sdgfs ', '2017-05-14 07:52:07'),
(6, 'demo@test.com', 'Refund', 'demo test.com demo test.comdemo test.comdemo test.comdemo test.com', '2017-05-14 07:45:37', NULL, '0000-00-00 00:00:00'),
(7, 'abc@g.com', 'Refund', 'test test ttest test ttest test ttest test ttest test ttest test t', '2017-05-14 07:56:46', 'vetet ert erteryre', '2017-05-14 07:58:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `type` varchar(255) DEFAULT '',
  `detail` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tblpages`
--

INSERT INTO `tblpages` (`id`, `type`, `detail`) VALUES
(1, 'terms', '										<p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Penggunaan Informasi:<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">a. Pengguna sistem\r\ninformasi pariwisata di Provinsi Jawa Tengah diwajibkan menggunakan informasi\r\nyang diperoleh secara jujur dan bertanggung jawab.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">b. Informasi yang\r\ndisediakan dalam sistem informasi pariwisata hanya boleh digunakan untuk tujuan\r\nperencanaan dan pengorganisasian perjalanan wisata pribadi.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">c. Informasi yang\r\ndiberikan tidak boleh digunakan untuk tujuan komersial, reproduksi, distribusi,\r\natau penggunaan yang melanggar hukum.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">&nbsp;</span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Ketersediaan Informasi:<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">a. Meskipun kami berusaha\r\nmenyediakan informasi yang akurat dan terkini, kami tidak bertanggung jawab\r\natas ketidakakuratan, kelalaian, atau kesalahan dalam informasi yang disediakan\r\ndalam sistem informasi pariwisata.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">b. Kami berhak untuk\r\nmengubah, memperbarui, atau menghapus informasi tanpa pemberitahuan sebelumnya.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">c. Kami tidak bertanggung\r\njawab atas segala kerugian atau kerusakan yang timbul akibat ketergantungan\r\npada informasi yang disediakan dalam sistem informasi pariwisata.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">&nbsp;</span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Privasi Pengguna:<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">a. Kami menjaga\r\nkerahasiaan dan privasi informasi pribadi pengguna sesuai dengan kebijakan\r\nprivasi yang telah ditetapkan.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">b. Kami tidak bertanggung\r\njawab atas tindakan pengguna yang mengungkapkan informasi pribadi mereka kepada\r\npihak ketiga dalam penggunaan sistem informasi pariwisata.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">c. Pengguna bertanggung\r\njawab untuk melindungi kerahasiaan informasi login dan password mereka, serta\r\nuntuk menghindari penggunaan yang tidak sah atau penyalahgunaan akun mereka.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">&nbsp;</span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Kekuatan Hukum:<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">a. Penggunaan sistem\r\ninformasi pariwisata di Provinsi Jawa Tengah tunduk pada hukum dan peraturan\r\nyang berlaku di Indonesia.<o:p></o:p></span></p><p align=\"justify\">\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n</p><p class=\"MsoNormal\" style=\"text-align:justify\"><span style=\"font-size:12.0pt;\r\nline-height:107%;font-family:&quot;Times New Roman&quot;,serif\">b. Setiap perselisihan\r\natau klaim yang timbul dalam penggunaan sistem informasi pariwisata akan\r\ndiselesaikan secara damai dan jika diperlukan, melalui proses hukum yang\r\nberlaku di Indonesia.<o:p></o:p></span></p>\r\n										'),
(2, 'privacy', '<p class=\"MsoNormal\" style=\"text-align:justify;text-indent:36.0pt\"><span style=\"font-size:12.0pt;line-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Kami\r\nsangat menjaga privasi pengguna dalam penggunaan sistem informasi pariwisata di\r\nProvinsi Jawa Tengah. Kami berkomitmen untuk melindungi data pribadi pengguna\r\nyang mungkin dikumpulkan selama penggunaan sistem informasi kami. Kami hanya\r\nakan mengumpulkan informasi yang relevan dan diperlukan untuk memberikan\r\nlayanan yang sesuai dan meningkatkan pengalaman pengguna. Informasi pribadi\r\nyang dikumpulkan, seperti nama, alamat email, atau nomor telepon, akan disimpan\r\ndengan aman dan tidak akan dibagikan kepada pihak ketiga tanpa persetujuan\r\npengguna, kecuali jika diwajibkan oleh hukum.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"text-align:justify;text-indent:36.0pt\"><span style=\"font-size:12.0pt;line-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Selain\r\nitu, kami juga menggunakan teknologi keamanan yang tepat untuk melindungi data\r\npengguna dari akses yang tidak sah atau penyalahgunaan. Kami terus memantau dan\r\nmemperbarui sistem keamanan kami agar sesuai dengan perkembangan teknologi\r\nterkini. Kami juga menyediakan opsi bagi pengguna untuk mengatur preferensi\r\nprivasi mereka, seperti memilih untuk tidak menerima email promosi atau\r\nmemutuskan bagaimana data mereka digunakan dalam konteks tertentu. Kami\r\nberkomitmen untuk menjaga privasi pengguna sebagai prioritas utama dan berusaha\r\nuntuk memberikan pengalaman pengguna yang aman dan terpercaya dalam menggunakan\r\nsistem informasi pariwisata kami di Provinsi Jawa Tengah.<o:p></o:p></span></p>'),
(3, 'aboutus', '<p class=\"MsoNormal\" style=\"text-align:justify;text-indent:36.0pt\"><span style=\"font-size:12.0pt;line-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Kami\r\nadalah tim yang berdedikasi untuk mengembangkan sistem informasi pariwisata di\r\nProvinsi Jawa Tengah. Dengan pengetahuan mendalam tentang destinasi wisata\r\nterbaik dan kekayaan budaya provinsi ini, kami memiliki tujuan untuk\r\nmempromosikan pariwisata di Jawa Tengah kepada wisatawan lokal maupun\r\ninternasional. Melalui sistem informasi yang kami kembangkan, kami berusaha\r\nmenyajikan informasi yang lengkap dan terkini mengenai tempat-tempat wisata\r\nutama, acara budaya, kegiatan khusus, dan akomodasi di provinsi ini. Dengan\r\ndemikian, kami berharap dapat membantu wisatawan dalam merencanakan perjalanan\r\nyang berkesan dan memberikan kontribusi dalam pengembangan pariwisata yang\r\nberkelanjutan di Jawa Tengah.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"text-align:justify;text-indent:36.0pt\"><span style=\"font-size:12.0pt;line-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Dalam\r\npengembangan sistem informasi pariwisata kami, kami mengutamakan akurasi dan\r\nkualitas informasi. Tim kami secara rutin memperbarui dan memverifikasi data\r\nyang ada untuk memastikan bahwa wisatawan mendapatkan informasi yang tepat dan\r\nterpercaya. Kami juga berusaha untuk melibatkan pihak terkait, seperti\r\npemerintah daerah, komunitas lokal, dan pelaku pariwisata, dalam pengembangan\r\nsistem ini. Hal ini dilakukan untuk memastikan bahwa informasi yang disajikan\r\nmencakup seluruh aspek yang relevan dan mewakili kekayaan budaya, alam, dan\r\nsejarah yang ada di Jawa Tengah.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"text-align:justify;text-indent:36.0pt\"><span style=\"font-size:12.0pt;line-height:107%;font-family:&quot;Times New Roman&quot;,serif\">Kami\r\npercaya bahwa sistem informasi pariwisata yang kami kembangkan akan menjadi\r\nsumber daya yang berharga bagi para wisatawan yang tertarik mengunjungi Jawa\r\nTengah. Kami berharap sistem ini dapat memperluas pemahaman mereka tentang\r\ndestinasi wisata yang tersedia, menginspirasi mereka untuk menjelajahi\r\nkeindahan alam, merasakan kekayaan budaya, dan merasakan keramahan masyarakat\r\nsetempat. Dengan menyediakan informasi yang lengkap dan mudah diakses, kami\r\nberharap dapat meningkatkan jumlah kunjungan pariwisata ke Jawa Tengah,\r\nmendukung pertumbuhan ekonomi lokal, dan mempromosikan pelestarian warisan\r\nbudaya dan alam provinsi ini.<o:p></o:p></span></p>'),
(11, 'contact', '<p class=\"MsoNormal\">Jika Anda memiliki pertanyaan, masukan, atau saran terkait\r\nsistem informasi pariwisata di Provinsi Jawa Tengah, kami akan senang\r\nmendengarnya. Silakan hubungi kami melalui kontak di bawah ini:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Alamat Kantor:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Jl. dukuwaluh No.80<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Kota Purwokerto, Provinsi Jawa Tengah<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Kode Pos: 454647<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Nomor Telepon:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">+62 747484949<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Email:<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">info@pariwisatajawatengah.com<o:p></o:p></p>\r\n\r\n<p class=\"MsoNormal\">Tim kami akan berusaha untuk merespons pertanyaan dan\r\npermintaan Anda secepat mungkin. Kami siap membantu Anda dalam memperoleh\r\ninformasi yang diperlukan untuk merencanakan perjalanan wisata Anda di Jawa\r\nTengah. Terima kasih atas minat dan dukungan Anda terhadap sistem informasi\r\npariwisata di Provinsi Jawa Tengah!<o:p></o:p></p>');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbltourpackages`
--

CREATE TABLE `tbltourpackages` (
  `PackageId` int(11) NOT NULL,
  `PackageName` varchar(200) DEFAULT NULL,
  `PackageType` varchar(150) DEFAULT NULL,
  `PackageLocation` varchar(100) DEFAULT NULL,
  `PackagePrice` int(11) DEFAULT NULL,
  `PackageFetures` varchar(255) DEFAULT NULL,
  `PackageDetails` mediumtext DEFAULT NULL,
  `PackageImage` varchar(100) DEFAULT NULL,
  `Creationdate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tbltourpackages`
--

INSERT INTO `tbltourpackages` (`PackageId`, `PackageName`, `PackageType`, `PackageLocation`, `PackagePrice`, `PackageFetures`, `PackageDetails`, `PackageImage`, `Creationdate`, `UpdationDate`) VALUES
(1, 'Candi Borobudur', 'General', 'Borobudur, Magelang, Jawa Tengah, Indonesia', 200000, 'Struktur dan Arsitektur, Relief-Rilief Terukir, Stupa-Stupa, Gallery, Sentra Meditasi, Keindahan Panorama, Festival Waisak', 'Candi Borobudur adalah salah satu keajaiban arsitektur dan warisan budaya Indonesia yang menakjubkan. Terletak di provinsi Jawa Tengah, candi ini adalah salah satu kompleks kuil Buddha terbesar di dunia. Dibangun pada abad ke-8 oleh dinasti Syailendra, Borobudur merupakan bukti gemilang peradaban dan pencapaian seni yang mengagumkan pada masa itu.\r\nCandi Borobudur memiliki struktur yang sangat mengesankan. Terdiri dari sembilan tingkat, candi ini memiliki lebih dari 2.000 panel relief dan 504 arca Buddha yang tersebar di seluruh kompleks. Relief-relief ini menceritakan kisah kehidupan Buddha dan ajaran-ajarannya, dan merupakan karya seni yang sangat detail dan indah. Selain itu, puncak candi terdiri dari tiga platform melingkar dengan stupa utama di tengahnya, yang melambangkan pencapaian spiritual yang tinggi.\r\nSelain keindahannya, Borobudur juga memiliki makna spiritual yang mendalam. Dalam filosofi Buddha, candi ini merepresentasikan alam semesta yang ideal, yang dapat dicapai melalui proses pemurnian diri dan penghapusan hawa nafsu. Pengunjung candi dapat merasakan atmosfir yang hening dan tenang, serta memanjakan mata dengan keindahan arsitektur dan seni yang tak tergantikan. Tidak heran jika Candi Borobudur telah diakui sebagai Situs Warisan Dunia oleh UNESCO, dan menjadi tujuan wisata yang populer bagi wisatawan lokal maupun mancanegara.', '5-misteri-candi-borobudur-yang-belum-terungkap-hingga-kini-vzq.jpg', '2017-05-13 14:23:44', '2023-06-18 20:31:15'),
(2, 'Candi Prambanan', 'General', 'Jl. Raya Solo - Yogyakarta, Prambanan, Sleman, Yogyakarta, Indonesia. ', 100000, 'Tiga Candi Utama, Relief Epik Ramayana, Perwara dan Candi Pendamping,  Pura Loka Moksa', 'Deskripsi tentang Candi Prambanan dapat dimulai dengan keindahan dan keagungan arsitekturnya. Kompleks candi ini menampilkan bangunan-bangunan yang tinggi dan megah, dengan ornamen-ornamen yang sangat halus dan indah. Candi-candi utama memiliki tumpukan batu-batu yang saling bersambung secara presisi, menunjukkan keahlian tinggi para pengrajin pada masa itu. Selain itu, kompleks candi ini juga dikelilingi oleh taman yang luas, menciptakan suasana yang damai dan menawan.\r\nSelain keindahannya, Candi Prambanan juga memiliki nilai sejarah dan keagamaan yang sangat penting. Candi ini dibangun pada abad ke-9 oleh kerajaan Hindu Mataram Kuno, dan menjadi pusat keagamaan bagi umat Hindu pada masa itu. Candi Prambanan diakui sebagai Situs Warisan Dunia oleh UNESCO dan menjadi salah satu destinasi wisata yang sangat populer di Indonesia. Mengunjungi Candi Prambanan adalah pengalaman yang mengesankan, yang memungkinkan kita untuk menyaksikan keindahan seni, menghargai sejarah yang kaya, dan memahami nilai-nilai spiritual yang terkandung dalam kompleks candi ini.', 'candi-prambanan_169 (1).jpeg', '2017-05-13 15:24:26', '2023-06-18 20:36:59'),
(3, 'Kawah Dieng', 'General', 'Dieng, Kejajar, Wonosobo, Jawa Tengah, Indonesia. ', 50000, 'Kawah-kawah Aktif, Danau Telaga Warna, Sumber Air Panas, Lanskap Pegunungan yang Menakjubkan', 'Kawah Dieng, terletak di Dieng Plateau, Jawa Tengah, adalah salah satu tujuan wisata yang menakjubkan di Indonesia. Dikenal karena keindahan alamnya yang unik, kawah-kawah aktif di Dieng Plateau memberikan pengalaman yang menarik bagi pengunjung. Dengan fumarola, mata air panas, dan tanah berwarna-warni, kawah-kawah seperti Kawah Sikidang dan Kawah Sileri menawarkan pemandangan yang spektakuler dan menakjubkan. Udara segar dan suasana sejuk yang menyelimuti kawasan ini semakin menambah daya tariknya.\r\n\r\nSalah satu fitur menarik di Kawah Dieng adalah Danau Telaga Warna. Danau ini mempesona dengan airnya yang berwarna-warni. Terbentuk dari kawah bekas letusan vulkanik yang kemudian terisi air hujan, danau ini menampilkan beragam warna, mulai dari hijau, biru, hingga merah. Pemandangan yang memukau ini menciptakan suasana yang magis dan menarik bagi pengunjung. Menikmati keindahan dan ketenangan Danau Telaga Warna adalah pengalaman yang tak terlupakan.\r\n\r\nSelain itu, Kawah Dieng juga dikenal dengan sumber air panasnya yang alami. Wisatawan dapat menemukan beberapa sumber air panas di sekitar kawasan ini, seperti Sumber Bismo dan Sumber Sirawah. Berendam di air panas yang kaya mineral adalah kegiatan yang populer di Kawah Dieng, karena diyakini memiliki manfaat kesehatan. Pengunjung dapat bersantai, meremajakan tubuh, dan merasakan kesegaran yang diberikan oleh sumber air panas ini, menambah keistimewaan kunjungan ke Kawah Dieng.\r\n\r\nKawah Dieng adalah destinasi wisata yang menawarkan keindahan alam yang spektakuler. Dengan kawah-kawah aktif, Danau Telaga Warna yang berwarna-warni, dan sumber air panas alami, kawasan ini menghadirkan pengalaman yang tak terlupakan bagi para pengunjung. Keindahan alamnya yang memikat, lingkungan yang sejuk, dan atmosfer yang tenang menjadikan Kawah Dieng sebagai tempat yang ideal untuk melarikan diri dari kehidupan kota dan menikmati pesona alam yang luar biasa.', '614eb9878b48a.jpg', '2017-05-13 16:00:58', '2023-06-18 20:40:27'),
(4, 'Pantai Parangtritis', 'General', 'Parangtritis, Kecamatan Kretek, Kabupaten Bantul, Indonesia. ', 70000, 'Pasir Hitam, Ombak Besar,  Sunset Spektakuler, Keberagaman Budaya', 'Pantai Parangtritis, terletak di Kabupaten Bantul, Daerah Istimewa Yogyakarta, adalah salah satu pantai yang menakjubkan dan populer di wilayah tersebut. Pantai ini menawarkan pesona alam yang menakjubkan dengan paduan pasir hitam yang kontras, ombak besar yang memukau, dan panorama matahari terbenam yang indah. Pasir hitam yang mencolok memberikan ciri khas tersendiri bagi Pantai Parangtritis, menciptakan pemandangan yang unik dan menarik. Wisatawan dapat berjalan-jalan di sepanjang garis pantai yang luas dan menikmati kesegaran angin laut sambil menikmati pemandangan laut yang menakjubkan.\r\n\r\nPantai Parangtritis terkenal dengan ombaknya yang kuat dan tinggi, menjadikannya tempat yang ideal bagi para peselancar yang mencari tantangan. Para penggemar olahraga air dapat mencoba keseruan surfing atau bodyboarding di sini. Namun, perlu diingat bahwa ombaknya bisa cukup berbahaya, jadi perlu berhati-hati dan mengikuti petunjuk keamanan yang ada. Keindahan alami dan energi yang menggulung dari ombak Pantai Parangtritis menciptakan suasana yang menarik bagi pengunjung yang mencari petualangan dan sensasi.\r\n\r\nSalah satu momen yang paling diunggulkan di Pantai Parangtritis adalah matahari terbenam yang memukau. Setiap hari, pantai ini menyuguhkan panorama matahari terbenam yang spektakuler. Langit yang berwarna-warni, refleksi cahaya di permukaan air, dan ombak yang memecah di sepanjang garis pantai menciptakan pemandangan yang menawan dan romantis. Pengunjung sering berkumpul di tepi pantai untuk menikmati keindahan alam ini, mengambil foto, atau sekadar bersantai menikmati momen yang tenang dan memikat.\r\n\r\nPantai Parangtritis adalah tempat yang mempesona dengan kombinasi keindahan alamnya yang luar biasa. Pasir hitam, ombak besar, dan matahari terbenam yang memukau menciptakan pengalaman yang tak terlupakan bagi para pengunjung. Pantai ini tidak hanya menawarkan pesona alam yang menakjubkan, tetapi juga kekayaan budaya dan tradisi yang menambah nilai dan keunikan tempat ini. Pantai Parangtritis menjadi destinasi yang menarik bagi wisatawan yang mencari keindahan, petualangan, dan kekayaan budaya di wilayah Yogyakarta.', 'download (1).jpg', '2017-05-13 22:39:37', '2023-06-18 20:44:47'),
(5, 'Pantai Karimunjawa', 'General', 'Karimunjawa, Kecamatan Karimunjawa, Kabupaten Jepara, Provinsi Jawa Tengah, Indonesia.', 300000, 'Pasir Putih yang Indah, Air Laut yang Jernih, Pulau-pulau Seramai, Keberagaman Hayati', 'Pantai Karimunjawa adalah surganya pesona alam tropis yang menawan. Dengan pasir putih yang halus dan lembut, air laut yang jernih berkilauan, dan pepohonan hijau yang menyejukkan, pantai-pantai di Karimunjawa menciptakan suasana yang memukau. Setiap langkah di pantai ini menghadirkan keindahan alami yang memanjakan mata dan memberikan ketenangan bagi jiwa yang lelah. Pesona alamnya yang eksotis menjadikan Karimunjawa sebagai destinasi yang populer bagi pecinta pantai dan penggemar keindahan laut.\r\n\r\nKarimunjawa juga memiliki kekayaan bawah laut yang menakjubkan. Dengan terumbu karang yang indah dan warna-warni, serta keberagaman hayati yang melimpah, pantai-pantai di Karimunjawa adalah surga bagi para penyelam dan snorkeler. Menyelam di perairan Karimunjawa memungkinkan pengunjung untuk menjelajahi kehidupan bawah laut yang luar biasa, dengan ikan-ikan berwarna, terumbu karang yang megah, dan mungkin saja bertemu dengan penyu yang sedang berenang. Sensasi menyelam atau snorkeling di Karimunjawa adalah pengalaman yang tak terlupakan.\r\n\r\nSelain keindahan alamnya, pantai-pantai di Karimunjawa juga menawarkan ketenangan dan ketentraman. Jauh dari keramaian kota, pantai-pantai di sini masih terjaga keasriannya. Pengunjung dapat menemukan spot-spot terpencil di pantai yang tenang, tempat di mana mereka dapat bersantai, meresapi keindahan alam, dan menikmati keheningan yang hanya terdengar suara ombak yang menghampiri pantai. Karimunjawa adalah tempat yang sempurna untuk melarikan diri dari hiruk-pikuk kehidupan sehari-hari dan menemukan kedamaian di tepi pantai yang indah.\r\n\r\nPantai Karimunjawa adalah destinasi yang menakjubkan yang menggabungkan keindahan alam tropis, kekayaan bawah laut yang menawan, dan ketenangan yang menenangkan. Pesona alamnya yang eksotis, terumbu karang yang indah, dan suasana yang tenang menjadikannya tempat yang ideal untuk bersantai, menjelajahi keindahan laut, dan menikmati kedamaian yang diberikan oleh pantai yang spektakuler. Pantai Karimunjawa adalah surga tersembunyi yang mengundang pengunjung untuk merasakan keajaiban alam yang memikat dan mengisi jiwa dengan keindahan yang tiada tara.', 'Pantai Kartini.jpg', '2017-05-13 22:42:10', '2023-06-18 20:47:41'),
(6, 'Museum Kereta Api Ambarawa', 'General', 'Jl. Stasiun, Ambarawa, Kec. Ambarawa, Kabupaten Semarang, Jawa Tengah 50614, Indonesia.', 25000, 'Koleksi Kereta Api Bersejarah, Lokomotif Uap Beroperasi, Pameran Interaktif, Miniatur Stasiun dan Perangkat Kereta Api, Pemandangan Indah, Toko Souvenir', 'Museum Kereta Api Ambarawa merupakan sebuah museum yang berlokasi di kota Ambarawa, Kabupaten Semarang, Jawa Tengah. Museum ini menjadi salah satu destinasi wisata yang populer di Jawa Tengah, terutama bagi pecinta sejarah dan penggemar kereta api.\r\n\r\nMuseum Kereta Api Ambarawa menawarkan pengalaman yang menarik dalam menjelajahi dunia kereta api. Di dalam museum, pengunjung dapat melihat dan mempelajari berbagai jenis kereta api bersejarah, termasuk kereta penumpang, kereta barang, dan lokomotif uap yang digunakan di Indonesia pada masa lalu. Koleksi kereta api yang dipamerkan mencakup berbagai model dan jenis yang menarik minat pengunjung dari segala usia.\r\n\r\nSalah satu daya tarik utama museum ini adalah adanya lokomotif uap yang masih beroperasi. Pengunjung dapat merasakan sensasi naik kereta api uap yang berjalan di sekitar museum. Perjalanan dengan kereta api uap memberikan pengalaman unik dan mengingatkan pada masa lalu ketika kereta api uap masih menjadi moda transportasi utama di Indonesia.\r\n\r\nSelain itu, museum ini juga menyajikan pameran interaktif yang memberikan informasi dan pengetahuan yang mendalam tentang sejarah kereta api dan sistem transportasi. Dengan menggunakan teknologi multimedia, pengunjung dapat belajar tentang perkembangan kereta api, infrastruktur, peralatan, dan berbagai aspek terkait lainnya.\r\n\r\nMuseum Kereta Api Ambarawa juga menawarkan pemandangan alam yang indah, karena terletak di wilayah pegunungan. Pengunjung dapat menikmati udara segar dan pemandangan hijau sekitar saat menjelajahi area museum.\r\n\r\nDengan koleksi yang kaya, lokomotif uap yang beroperasi, pameran interaktif, dan suasana alam yang menenangkan, Museum Kereta Api Ambarawa menjadi tempat yang menarik dan edukatif bagi pengunjung dari berbagai kalangan. Museum ini berhasil mengabadikan sejarah dan nilai-nilai budaya terkait kereta api, sambil memberikan pengalaman yang tak terlupakan kepada setiap pengunjungnya.', '63b9780495991 (1).jpg', '2017-05-14 08:01:08', '2023-06-18 20:50:28');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tblusers`
--

CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `MobileNumber` char(10) DEFAULT NULL,
  `EmailId` varchar(70) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tblusers`
--

INSERT INTO `tblusers` (`id`, `FullName`, `MobileNumber`, `EmailId`, `Password`, `RegDate`, `UpdationDate`) VALUES
(1, 'Anuj kumar', '1111111111', 'anuj@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2017-05-10 10:38:17', '2019-07-20 20:18:18'),
(3, 'sarita', '9999999999', 'sarita@gmail.com', '5c428d8875d2948607f3e3fe134d71b4', '2017-05-10 10:50:48', '2017-05-14 07:40:19'),
(7, 'test', '7676767676', 'test@gm.com', 'f925916e2754e5e03f75dd58a5733251', '2017-05-10 10:54:56', '0000-00-00 00:00:00'),
(8, 'Anuj kumar', '9999999999', 'demo@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2017-05-14 07:17:44', '0000-00-00 00:00:00'),
(9, 'XYZabc', '3333333333', 'xyz@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2017-05-14 07:25:13', '2017-05-14 07:25:42'),
(10, 'Anuj Kumar', '4543534534', 'demo@test.com', 'f925916e2754e5e03f75dd58a5733251', '2017-05-14 07:43:23', '2017-05-14 07:46:57'),
(11, 'XYZ', '8888888888', 'abc@g.com', 'f925916e2754e5e03f75dd58a5733251', '2017-05-14 07:54:32', '2017-05-14 07:55:17');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`BookingId`);

--
-- Indeks untuk tabel `tblenquiry`
--
ALTER TABLE `tblenquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tblissues`
--
ALTER TABLE `tblissues`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  ADD PRIMARY KEY (`PackageId`);

--
-- Indeks untuk tabel `tblusers`
--
ALTER TABLE `tblusers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `EmailId` (`EmailId`),
  ADD KEY `EmailId_2` (`EmailId`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `BookingId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `tblenquiry`
--
ALTER TABLE `tblenquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tblissues`
--
ALTER TABLE `tblissues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  MODIFY `PackageId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tblusers`
--
ALTER TABLE `tblusers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
