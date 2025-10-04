-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 03, 2025 at 11:57 PM
-- Server version: 12.0.2-MariaDB
-- PHP Version: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id_order` int(4) NOT NULL,
  `id_user` int(4) DEFAULT NULL,
  `id_product` int(11) NOT NULL,
  `order_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_order`, `id_user`, `id_product`, `order_date`, `status`) VALUES
(2, 3, 6, '2025-10-03', 'pending'),
(3, 3, 5, '2025-10-01', 'pending'),
(4, 3, 8, '2025-10-03', 'pending'),
(5, 3, 1, '2025-10-03', 'pending'),
(6, 2, 3, '2025-10-03', 'pending'),
(7, 4, 4, '2025-10-03', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id_product` int(4) NOT NULL,
  `name_product` varchar(50) DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `price` varchar(50) DEFAULT NULL,
  `stock` varchar(10) DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id_product`, `name_product`, `description`, `price`, `stock`, `img`) VALUES
(1, 'Laptop ROG Strix Scar 18', 'Processor Intel Core Ultra 9 Processor 275HX 2.7 GHz (36MB Cache, up to 5.4 GHz, 24 cores, 24 Threads)Operating System Windows 11 Home Microsoft Office VersionMicrosoft Office Home 2024 + Microsoft 365 BasicDisplay 18-inch 2.5K (2560 x 1600, WQXGA) 16:10 aspect ratio 1200nits anti-glare Pantone validated panelGraphics Card NVIDIA GeForce RTX 5090 Laptop GPUMemory DDR5 64GBStorage 2TB + 2TB PCIe 4.0 NVMe M.2 Performance SSD (RAID 0)', '85899000', '21', 'img/rog.png'),
(2, 'Mouse Furycube G9', 'Wireless Mouse\r\nMouse gaming dengan teknologi PAW3311, memberikan pengalaman bermain yang luar biasa. Dengan resolusi 10000 DPI, mouse ini sangat responsif untuk setiap gerakan Anda. Baterai yang dapat diisi ulang memungkinkan Anda bermain tanpa henti. Fitur 3 mode menambah fleksibilitas penggunaan.', '10000', '100', 'img/mouse.png'),
(3, 'AULA F75 Pro Wireless Mechanical Keyboard,75%', 'AULA F75 Pro merupakan keyboard mekanis nirkabel yang bekerja dengan koneksi Bluetooth 5.0, 2.4GHz nirkabel, dan USB kabel. Dapat terhubung ke hingga lima perangkat secara bersamaan, serta mudah di-switch melalui shortcut keys atau tombol sisi. Keyboard komputer F75 Pro cocok untuk PC, laptop, tablet, ponsel, PS, XBOX, dll. Keyboard Kustom Hot-swap: Keyboard mekanis kustom ini dengan basis hot-swappable mendukung penggantian switch 3-pin atau 5-pin', '799999', '34', 'img/aula.png'),
(4, 'Dakimura Guling Nahida Genshin Impact', 'Dakimakura guling genshin impact\r\nbahan printing sublim hight quality\r\nsize 60cm x 20cm\r\nsudah ada isinya(silicon empuk)\r\ngambar 1 sisi', '130000', '5', 'img/bantal.png'),
(5, 'Figure Nahida Genshin Impact', 'Genshin Impact Naxida Handheld Office Office Office Office name: Genshin Impact Naxida Handheld Bahan produk: PVC Ukuran produk tinggi 21cm: tinggi 21cm Warna produk: hijau Metode pengemasan: Kotak warna: Kotak warna, kotak warna, kemasan Usia yang Berlaku: Anak-anak (4-6 Tahun) Fungsi produk: koleksi artikel, ornamen kehidupan, hadiah kecil, hadiah kecil Daftar Kemasan: Daftar Kemasan: Daftar Kemasan:: 1 Pc Genshin Dampak Kantor Naxida Genggam Kantor', '1700000', '3', 'img/nahida.png'),
(6, 'Macbook Pro M4', 'M4 Max 36/1TB 14-Core CPU 32-Core GPU 36GB Unified Memory 1TB SSD Storage¹ 16-core Neural Engine 14-inch Liquid Retina XDR display² Three Thunderbolt 5 ports, HDMI port, SDXC card slot, headphone jack, MagSafe 3 port Magic Keyboard with Touch ID Force Touch trackpad 96W USB-C Power Adapter', '24736000', '5', 'img/macbook.png'),
(8, 'Meiko Premium Uji Matcha Powder - 50 gram', 'MEIKO IS OUR MOST VERSATILE AND BEST SELLER PREMIUM GRADE MATCHA. THIS MATCHA IS RICH IN MATCHA FLAVOR AND AROMA, SUITABLE FOR HIGH-END CAFE, RESTAURANTS AND BAKERY, OR INDIVIDUAL WHO WANTS TO MAKE FOOD WITH BETTER MATCHA POWDER.', '255000', '23', 'img/matcha.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(4) NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(500) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `name`, `email`, `password`, `phone`, `address`) VALUES
(2, 'pian', 'pian@example.com', '$2y$12$QK8CaOgtoyPO1jkkYZv9He0HrY.DkhQRnP.A9dw0VRaBeAsyRM5QG', '081218808024 d', 'Kalibata, Jakarta Selatan 9'),
(3, 'jihan', 'jihan@example.com', '$2y$12$nLejajY7XV0IQ63OR..86eRuI32aVcKqTOIhjC1aPmZQcLqltFUSu', '08113251778', 'Kramat Jati, Jakarta Timur'),
(4, 'satria', 'satria@example.com', '$2y$12$InD/jbhBb1Sb7OP4viDZTOD7KReDasnxnIaIks1Dyak2axeGlCBR2', '087237462374', 'Kp Melayu, Jakarta Timur');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`),
  ADD KEY `fk_product` (`id_product`),
  ADD KEY `fk_user` (`id_user`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id_product`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id_product` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_product` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
