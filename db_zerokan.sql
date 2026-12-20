CREATE DATABASE IF NOT EXISTS db_zerokan CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE db_zerokan;

CREATE TABLE IF NOT EXISTS tb_game (
  id_game INT(12) NOT NULL AUTO_INCREMENT,
  judul_game VARCHAR(50) NOT NULL,
  developer VARCHAR(50) NOT NULL,
  genre VARCHAR(20) NOT NULL,
  harga_game INT(15) NOT NULL DEFAULT 0,
  deskripsi TEXT NOT NULL,
  rating DECIMAL(2,1) NOT NULL DEFAULT 0.0,
  PRIMARY KEY (id_game)
);

INSERT INTO tb_game (judul_game, developer, genre, harga_game, deskripsi, rating) VALUES
('Lorong Senyap', 'Studio Garuda Kecil', 'Horor', 15000, 'Jelajahi sekolah tua di tengah malam. Tidak ada senjata, hanya senter dan keberanianmu.', 4.6),
('Kucing Pelompat', 'Dapur Piksel', 'Platformer', 0, 'Bantu si kucing oren melompati atap-atap kota untuk mengejar ikan terakhir.', 4.3),
('Teka-Teki Kopi', 'Warung Kode', 'Puzzle', 12000, 'Susun biji kopi, gula, dan susu menjadi pesanan yang tepat sebelum pelanggan pergi.', 4.1),
('Legenda Nusa', 'Studio Garuda Kecil', 'RPG', 40000, 'RPG petualangan bertema cerita rakyat Nusantara dengan pertarungan giliran.', 4.8);

CREATE TABLE IF NOT EXISTS tb_users (
  id_user INT(12) NOT NULL AUTO_INCREMENT,
  nama VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_user),
  UNIQUE KEY uk_email (email)
);
