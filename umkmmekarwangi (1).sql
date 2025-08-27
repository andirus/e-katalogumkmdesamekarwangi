-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 26, 2025 at 06:42 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `umkmmekarwangi`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Makanan', '2024-12-08 03:49:18', '2025-08-09 01:04:18'),
(8, 'Pertanian', '2025-08-16 02:47:19', '2025-08-16 02:47:19'),
(9, 'Peternakan', '2025-08-16 02:47:47', '2025-08-16 02:47:47'),
(10, 'Kerajinan', '2025-08-16 02:48:05', '2025-08-16 02:48:05'),
(11, 'Minyak', '2025-08-16 02:48:53', '2025-08-16 02:48:53'),
(12, 'Bumbu', '2025-08-21 02:50:56', '2025-08-21 02:50:56'),
(13, 'Sayuran', '2025-08-21 02:56:31', '2025-08-21 02:56:31');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_11_05_052950_add_type_to_users_table', 1),
(5, '2024_11_16_162748_create_products_table', 1),
(6, '2024_11_16_162850_create_categories_table', 1),
(7, '2024_11_24_071338_create_carts_table', 1),
(8, '2024_11_24_083922_create_shippings_table', 1),
(9, '2024_11_24_100028_create_wishlists_table', 1),
(10, '2024_11_27_064249_create_orders_table', 1),
(11, '2024_11_27_065019_create_order_items_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `shipping_type` varchar(255) NOT NULL,
  `shipping_price` double NOT NULL,
  `sub_total` double NOT NULL,
  `grand_total` double NOT NULL,
  `payment` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `shipping_type`, `shipping_price`, `sub_total`, `grand_total`, `payment`, `address`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'Regular', 12000, 1000, 13000, 'Bank Transfer', 'cikijing majalengka', 'Pending', '2025-08-09 02:58:39', '2025-08-09 02:58:39'),
(2, 2, 'Regular', 12000, 1000, 13000, 'Bank Transfer', 'maja', 'Pending', '2025-08-09 19:30:24', '2025-08-09 19:30:24'),
(3, 2, 'Regular', 12000, 1000, 13000, 'Cash on Delivery', 'mekarwangi', 'Processing', '2025-08-23 00:21:30', '2025-08-24 20:50:43'),
(4, 2, 'Regular', 12000, 10000, 22000, 'Bank Transfer', 'Cirebon', 'Pending', '2025-08-24 21:11:51', '2025-08-24 21:11:51'),
(5, 3, 'Regular', 12000, 10000, 22000, 'Bank Transfer', 'Mekarwangi', 'Pending', '2025-08-24 21:53:55', '2025-08-24 21:53:55');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_title` varchar(255) NOT NULL,
  `product_category` varchar(255) NOT NULL,
  `product_description` text NOT NULL,
  `product_image` varchar(255) NOT NULL,
  `product_price` double NOT NULL,
  `quantity` int(11) NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_title`, `product_category`, `product_description`, `product_image`, `product_price`, `quantity`, `total`, `created_at`, `updated_at`) VALUES
(1, 1, 'Opak Beuleum', 'Makanan', '🔥 Opak Beuleum 🔥\r\nGurihnya ketan, wangi asap tradisional!\r\nRenyahnya bikin nagih, sekali gigit langsung nostalgia. 😋\r\n\r\n💛 Asli Sunda – 100% Bahan Alami\r\n📦 Fresh & Higienis – Siap Kirim!\r\n\r\n#OpakBeuleum #CamilanTradisional #AsliSunda', 'uploads/products/HFRgYh7vTPLtHQbh18LDWZe0SHGEV0dnEikWSRkU.jpg', 1000, 1, 1000, '2025-08-09 02:58:39', '2025-08-09 02:58:39'),
(2, 2, 'Opak Beuleum', 'Makanan', '🔥 Opak Beuleum 🔥\r\nGurihnya ketan, wangi asap tradisional!\r\nRenyahnya bikin nagih, sekali gigit langsung nostalgia. 😋\r\n\r\n💛 Asli Sunda – 100% Bahan Alami\r\n📦 Fresh & Higienis – Siap Kirim!\r\n\r\n#OpakBeuleum #CamilanTradisional #AsliSunda', 'uploads/products/HFRgYh7vTPLtHQbh18LDWZe0SHGEV0dnEikWSRkU.jpg', 1000, 1, 1000, '2025-08-09 19:30:24', '2025-08-09 19:30:24'),
(3, 3, 'Opak Beuleum', 'Makanan', '🔥 Opak Beuleum 🔥\r\nGurihnya ketan, wangi asap tradisional!\r\nRenyahnya bikin nagih, sekali gigit langsung nostalgia. 😋\r\n\r\n💛 Asli Sunda – 100% Bahan Alami\r\n📦 Fresh & Higienis – Siap Kirim!\r\n\r\n#OpakBeuleum #CamilanTradisional #AsliSunda', 'uploads/products/HFRgYh7vTPLtHQbh18LDWZe0SHGEV0dnEikWSRkU.jpg', 1000, 1, 1000, '2025-08-23 00:21:30', '2025-08-23 00:21:30'),
(4, 4, 'Ranggining', 'Makanan', '🍯 Ranggining – Manis Gurih Bikin Nagih!\r\nRenyahnya ketan, legitnya gula merah, rasa tradisional yang tak tergantikan.\r\n✅ 100% bahan alami\r\n✅ Camilan khas Sunda\r\n✅ Cocok untuk semua momen\r\n\r\nSekali coba, langsung jatuh cinta! 💛', 'uploads/products/YR4VYIcFCwk3FbabRkYk96BRn7P4kLHGdT3U0fUX.jpg', 10000, 1, 10000, '2025-08-24 21:11:51', '2025-08-24 21:11:51'),
(5, 5, 'Ranggining', 'Makanan', '🍯 Ranggining – Manis Gurih Bikin Nagih!\r\nRenyahnya ketan, legitnya gula merah, rasa tradisional yang tak tergantikan.\r\n✅ 100% bahan alami\r\n✅ Camilan khas Sunda\r\n✅ Cocok untuk semua momen\r\n\r\nSekali coba, langsung jatuh cinta! 💛', 'uploads/products/YR4VYIcFCwk3FbabRkYk96BRn7P4kLHGdT3U0fUX.jpg', 10000, 1, 10000, '2025-08-24 21:53:55', '2025-08-24 21:53:55');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `product_image` varchar(255) NOT NULL,
  `price` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `title`, `description`, `product_image`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 'Opak Beuleum', '🔥 Opak Beuleum 🔥\r\nGurihnya ketan, wangi asap tradisional!\r\nRenyahnya bikin nagih, sekali gigit langsung nostalgia. 😋\r\n\r\n💛 Asli Sunda – 100% Bahan Alami\r\n📦 Fresh & Higienis – Siap Kirim!\r\n\r\n#OpakBeuleum #CamilanTradisional #AsliSunda', 'uploads/products/HFRgYh7vTPLtHQbh18LDWZe0SHGEV0dnEikWSRkU.jpg', 1000, '2024-12-08 03:49:18', '2025-08-09 01:00:17'),
(2, 1, 'Ranggining', '🍯 Ranggining – Manis Gurih Bikin Nagih!\r\nRenyahnya ketan, legitnya gula merah, rasa tradisional yang tak tergantikan.\r\n✅ 100% bahan alami\r\n✅ Camilan khas Sunda\r\n✅ Cocok untuk semua momen\r\n\r\nSekali coba, langsung jatuh cinta! 💛', 'uploads/products/YR4VYIcFCwk3FbabRkYk96BRn7P4kLHGdT3U0fUX.jpg', 10000, '2024-12-08 03:49:18', '2025-08-15 23:15:00'),
(3, 1, 'Rengginang', '🍘 Rengginang – Renyah Gurih yang Bikin Ketagihan!\r\nRenyahnya bikin puas, gurihnya bikin nambah.\r\n✅ 100% ketan pilihan\r\n✅ Dibuat dengan resep tradisional\r\n✅ Cocok untuk semua momen\r\n\r\nSekali gigit, langsung pengen lagi! 😋', 'uploads/products/s2nb3wxt7FMniVFSctfsxpjCqOe3KnH7BfyjL9x3.jpg', 12000, '2024-12-08 03:49:18', '2025-08-15 02:27:32'),
(4, 1, 'Kue Tambang', '🥨 Kue Tambang – Manis Gurih, Renyahnya Bikin Nagih!\r\nBentuk unik, rasa klasik.\r\n✅ 100% bahan berkualitas\r\n✅ Renyah di luar, lembut di dalam\r\n✅ Teman setia minum teh & kopi\r\n\r\nSekali coba, susah berhenti ngemil! 😋', 'uploads/products/fwQkKoRx2LRWB0CB6QWhPejGEJdsLlDJQ1GlclZy.jpg', 1000, '2024-12-08 03:49:18', '2025-08-15 02:29:17'),
(5, 1, 'Parered', 'Cumque molestias laudantium rem fugit laudantium quia voluptatibus ad cum laboriosam debitis suscipit libero commodi voluptatibus omnis impedit natus id cupiditate distinctio sed et nihil mollitia possimus voluptatem.', 'uploads/products/m1IMjdJ2rd1FZwYAVMFCqjlJljmtlu2eWqVqlkPu.jpg', 5000, '2024-12-08 03:49:18', '2025-08-15 07:13:27'),
(6, 1, 'Kripik Pisang', '🍌 Keripik Pisang – Kriuknya Bikin Happy!\r\nRenyah, gurih, dan manis pas di lidah.\r\n✅ Pisang segar pilihan\r\n✅ Varian rasa kekinian\r\n✅ Camilan enak untuk semua momen\r\n\r\nKriuk… sekali coba, susah berhenti! 😋', 'uploads/products/NowfvbEbcb6hkqwXWv0BJkIBHNtVivXgmMJgsrit.jpg', 10000, '2024-12-08 03:49:18', '2025-08-16 02:16:10'),
(7, 1, 'Sale Pisang', '🍌 Sale Pisang – Manis Legit Khas Nusantara!\r\nAroma pisangnya harum, rasanya bikin kangen kampung halaman.\r\n✅ Manis alami tanpa pemanis buatan\r\n✅ Tahan lama & praktis dibawa\r\n✅ Cocok untuk camilan & oleh-oleh\r\n\r\nSekali gigit, langsung jatuh cinta! 💛', 'uploads/products/6h8XHRWxZubL3hysJzQsuoV8I1vm5D1ohtmERVTe.jpg', 5000, '2024-12-08 03:49:18', '2025-08-16 02:18:00'),
(8, 1, 'Rempeyek Kacang', '🥜 Rempeyek Kacang – Gurih Kriuk Bikin Ketagihan!\r\nKacangnya melimpah, renyahnya bikin puas.\r\n✅ 100% bahan alami\r\n✅ Cocok jadi camilan & lauk nasi\r\n✅ Gurih asin pas di lidah\r\n\r\nKriuk… sekali gigit langsung nagih! 😋', 'uploads/products/JM4jAC6HwMgnhHOHBGPgakaxLZFEWgV2xHtd1Vqr.jpg', 25000, '2024-12-08 03:49:18', '2025-08-16 02:24:40'),
(9, 1, 'Seblak Kering', '🌶🔥 Seblak Kering – Pedasnya Bikin Nagih!\r\nKriuk renyah, gurih pedas nampol.\r\n✅ Resep asli Sunda\r\n✅ Praktis & tahan lama\r\n✅ Teman santai paling pas\r\n\r\nPedas gurih yang bikin susah berhenti! 😋', 'uploads/products/LmOUFwk0JCLiCXUmZVdHAYgJl27PCDSNx0iqgZhJ.jpg', 5000, '2024-12-08 03:49:18', '2025-08-16 02:28:03'),
(10, 11, 'Minyak Cengkeh', '🌿 Minyak Cengkeh – Hangat Alami, Banyak Manfaat!\r\nAroma khas, khasiat nyata.\r\n✅ Redakan sakit gigi & pegal\r\n✅ Hangatkan tubuh & relaksasi\r\n✅ 100% alami tanpa campuran\r\n\r\nSetetes kecil, manfaat besar! ✨', 'uploads/products/C7OHsEIzJ38xuxaqWwvYpmeLCkNswvPCu9FSKSs1.jpg', 50000, '2024-12-08 03:49:18', '2025-08-16 02:49:22'),
(11, 8, 'Pupuk Kandang', '🌱 Pupuk Kandang Alami – Solusi Tanaman Lebih Subur! 🌱\r\nDibuat dari kotoran hewan ternak pilihan yang telah difermentasi, pupuk kandang kami kaya akan nutrisi alami untuk mendukung pertumbuhan tanaman.\r\n✅ Menyuburkan tanah & memperbaiki strukturnya\r\n✅ Membuat tanaman lebih sehat dan produktif\r\n✅ 100% organik, ramah lingkungan\r\n\r\n👉 Pilihan tepat untuk petani sayur, buah, maupun tanaman hias!', 'uploads/products/6Q2eSFryxMG2e0jFpogzSpt9KeiqnSP9RLBLGtsJ.jpg', 100000, '2024-12-08 03:49:18', '2025-08-21 02:43:09'),
(12, 12, 'Kapol/Kapulaga', '🌿 Kapulaga Asli Pilihan – Rempah Harum Kaya Manfaat! 🌿\r\nAroma khas, rasa istimewa, dan segudang khasiat alami. Cocok untuk bumbu dapur, minuman herbal, maupun bahan obat tradisional.', 'uploads/products/oNkT7jSp1mb1aiDhUqlarNZbm1XOvKASWAAweAl3.jpg', 15000, '2024-12-08 03:49:18', '2025-08-21 02:51:31'),
(13, 8, 'Cengkeh', '🌿 Cengkeh Pilihan – Rempah Harum Kaya Khasiat! 🌿\r\nAroma kuat, rasa khas, dan manfaat alami untuk kesehatan maupun kuliner. Cocok untuk dapur, herbal, hingga industri.', 'uploads/products/WTdZawwsxm6hJXVjgKJRmVXVZGtfuKZUrjuXuasq.jpg', 60000, '2024-12-08 03:49:18', '2025-08-21 02:54:11'),
(14, 13, 'Leunca', '🥗 Leunca Segar – Lalapan Khas Nusantara! 🥗\r\nRasa khas sedikit pahit, segar, dan kaya manfaat. Cocok untuk lalapan, sayur, hingga masakan tradisional.', 'uploads/products/Y6nx1Q0MBvehafM16wTyqjpJ2RCB7MBSmsAOeWLN.jpg', 15000, '2024-12-08 03:49:18', '2025-08-21 02:56:51'),
(15, 12, 'Sereh', '🍵 Sereh Segar – Aroma Alami untuk Masakan & Herbal! 🍵\r\nWangi khas, rasa segar, dan segudang manfaat kesehatan. Cocok untuk bumbu dapur, minuman herbal, maupun bahan alami kesehatan.', 'uploads/products/tN08Gs6Cw834961FckWC4IJyuYkROaxa7ouAvue5.jpg', 2000, '2024-12-08 03:49:18', '2025-08-21 03:00:26'),
(16, 8, 'Biji Kopi', '☕ Biji Kopi Pilihan – Aroma Harum, Rasa Istimewa! ☕\r\nDipetik dari perkebunan terbaik, diolah dengan penuh ketelitian untuk menghadirkan cita rasa kopi yang nikmat dan berkualitas.', 'uploads/products/DdiEeXE7WdrmWoyW8oTdFt8AiYkHjoakijEjcpGa.jpg', 50000, '2024-12-08 03:49:18', '2025-08-21 03:06:20'),
(17, 2, 'Nihil non doloremque.', 'Accusamus dolorem sit asperiores molestiae dolore corrupti dolorem error ut ut iusto ut nostrum qui eum minima nisi quis quasi rem quidem nostrum voluptatibus.', 'https://via.placeholder.com/150x150.png/0033bb?text=product+Faker+ut', 19515216.52, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(18, 2, 'Soluta aut qui.', 'Architecto corporis sed neque commodi in ea est qui eveniet quis adipisci qui non placeat non enim ut voluptatem aut.', 'https://via.placeholder.com/150x150.png/0000bb?text=product+Faker+error', 451003.99, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(19, 2, 'Est omnis quo.', 'Qui quisquam id voluptatem numquam ipsum nam aut non perspiciatis animi omnis at dolores earum animi cumque iusto harum eos quo quod dolorum optio.', 'https://via.placeholder.com/150x150.png/0088cc?text=product+Faker+consequuntur', 479.81, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(20, 2, 'Asperiores blanditiis harum.', 'Tempore enim sint amet laudantium nihil velit at consectetur incidunt enim ratione et.', 'https://via.placeholder.com/150x150.png/002299?text=product+Faker+consequuntur', 621210.13, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(21, 2, 'Corrupti corporis eos.', 'Sint alias omnis at qui molestias voluptates dolor quo sapiente ducimus illum est voluptas id est dolores numquam maiores quas atque.', 'https://via.placeholder.com/150x150.png/0011cc?text=product+Faker+in', 616.52, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(22, 2, 'Molestiae maxime in.', 'Provident molestiae et laudantium at iure amet dolor id vel voluptate architecto ut quibusdam corporis vitae perspiciatis.', 'https://via.placeholder.com/150x150.png/009966?text=product+Faker+neque', 2527.3, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(23, 2, 'Nihil suscipit id.', 'Porro veniam qui sed repellat porro autem saepe aut commodi a autem accusantium ullam rerum dolorem atque dolorem temporibus illum optio.', 'https://via.placeholder.com/150x150.png/00bb22?text=product+Faker+inventore', 184951.53, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(24, 2, 'Dicta sit.', 'Quo inventore a ipsa ut voluptas quibusdam perspiciatis veniam aut amet aut voluptatem rerum voluptatum quae quaerat nihil.', 'https://via.placeholder.com/150x150.png/0000ff?text=product+Faker+non', 2545.79, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(25, 2, 'Dolores qui voluptatibus.', 'Nesciunt accusamus velit possimus sequi omnis qui facilis sit temporibus reiciendis ipsa maiores quaerat ducimus minus praesentium in corporis iusto.', 'https://via.placeholder.com/150x150.png/0033ee?text=product+Faker+sit', 774.31, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(26, 2, 'Velit nesciunt sequi.', 'Sit recusandae sint ut aut culpa alias illo laboriosam corporis cum repudiandae tenetur ratione possimus.', 'https://via.placeholder.com/150x150.png/000033?text=product+Faker+repellendus', 3352466.02, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(27, 2, 'Ad vitae recusandae.', 'Natus laudantium qui enim cum qui commodi ea ut nisi quis magnam quis est sit.', 'https://via.placeholder.com/150x150.png/0088dd?text=product+Faker+veniam', 4089.26, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(28, 2, 'Architecto enim.', 'Voluptatum voluptates aperiam ut quam quidem enim vitae est omnis qui sunt qui quidem aliquam consequatur maxime est debitis neque deserunt fuga delectus totam veritatis rem at qui.', 'https://via.placeholder.com/150x150.png/00ffff?text=product+Faker+debitis', 449867.92, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(29, 2, 'Quasi asperiores.', 'Qui autem corrupti dolorem dolores sed dolores sequi consectetur labore excepturi quia blanditiis officia non et eaque id dolor qui ut beatae ut vitae id at.', 'https://via.placeholder.com/150x150.png/00bb99?text=product+Faker+suscipit', 6597.35, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(30, 2, 'Quo earum sit.', 'Ut fuga facere iusto dignissimos aliquam qui assumenda iste consequatur voluptatibus dolor sint vero.', 'https://via.placeholder.com/150x150.png/00aa11?text=product+Faker+dolorem', 26083780.74, '2024-12-08 03:49:18', '2024-12-08 03:49:18');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('HlO9zfSTe6JKCSM08VSWSBbnmMWpgIR0vNcDjtnO', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibEh0M2hYa0xlUjdHWUxBTHdFamx6dEpyV25iN0kzZ1RzSGhsbHlvdSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9hZG1pbi9zaGlwcGluZ3MiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1756177316),
('InZyc9j1RzTBrmMqYwLSxyIicyWMZPFvD4wOGk35', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3VDdDZBVWhuN0wxd0RjUXA2Zko5d1FBdG81UWJURURkTnl0VkR3ZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7fX0=', 1756106224),
('Ji7KluLEIL7y0cI0zsWX5YYWDwkj7Yhi7U9nzpvx', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1NGT2RvZTdZU01WcU1zaEdpeXhUQld4Y3FmbUg5eUhSaHdHY24yYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1756102766);

-- --------------------------------------------------------

--
-- Table structure for table `shippings`
--

CREATE TABLE `shippings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `price` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shippings`
--

INSERT INTO `shippings` (`id`, `type`, `price`, `created_at`, `updated_at`) VALUES
(1, 'Regular', 12000, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(2, 'Same Day', 30000, '2024-12-08 03:49:18', '2024-12-08 03:49:18'),
(3, 'Economy', 7500, '2024-12-08 03:49:18', '2024-12-08 03:49:18');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `type` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `type`) VALUES
(1, 'Admin User', 'admin@example.com', NULL, '$2y$12$dQx56H7VVRhLSSnw8x5eV.jiLzheIpCxRgtkoG6cAH6asyIC4.XfC', NULL, '2024-12-08 03:49:18', '2024-12-08 03:49:18', 1),
(2, 'User', 'user@example.com', NULL, '$2y$12$c3DokaV4Uq2Yk/YVWnVMxuqvl.bUH6y4FxunSBMCBjqRXo7OVil0u', NULL, '2024-12-08 03:49:18', '2024-12-08 03:49:18', 0),
(3, 'AndiRus', 'andi.rusnandy@gmail.com', NULL, '$2y$12$v1Wja3ijB6wEcSCwVm4CaObnKtft3fNHcBmpB3Ni7OV4xbDxMucty', NULL, '2025-08-23 00:23:38', '2025-08-23 00:23:38', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`),
  ADD KEY `carts_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `shippings`
--
ALTER TABLE `shippings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlists_user_id_foreign` (`user_id`),
  ADD KEY `wishlists_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
