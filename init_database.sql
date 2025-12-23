-- ClinicAppointmentSystem データベース初期化スクリプト
-- 使用方法: mysql -u root -p < init_database.sql

-- データベースの作成
CREATE DATABASE IF NOT EXISTS clinic_booking_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE clinic_booking_db;

-- 既存のテーブルを削除（注意: データがすべて削除されます）
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS business_days;
DROP TABLE IF EXISTS time_slots;
DROP TABLE IF EXISTS admins;

-- 管理者テーブル
CREATE TABLE admins (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    login_id VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 患者テーブル
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    card_number VARCHAR(20) NOT NULL UNIQUE,
    birthday DATE NOT NULL,
    name VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 営業日テーブル
CREATE TABLE business_days (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    business_date DATE NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    business_type VARCHAR(20) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 時間枠テーブル
CREATE TABLE time_slots (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 予約テーブル
CREATE TABLE bookings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    business_date DATE NOT NULL,
    time_slot_id BIGINT NOT NULL,
    status ENUM('reserved', 'cancelled', 'completed') NOT NULL DEFAULT 'reserved',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (time_slot_id) REFERENCES time_slots(id),
    UNIQUE KEY unique_booking (user_id, business_date, time_slot_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 時間枠データの投入
INSERT INTO time_slots (start_time, end_time, is_active) VALUES
('09:00:00', '09:30:00', TRUE),
('09:30:00', '10:00:00', TRUE),
('10:00:00', '10:30:00', TRUE),
('10:30:00', '11:00:00', TRUE),
('11:00:00', '11:30:00', TRUE),
('11:30:00', '12:00:00', TRUE),
('13:00:00', '13:30:00', TRUE),
('13:30:00', '14:00:00', TRUE),
('14:00:00', '14:30:00', TRUE),
('14:30:00', '15:00:00', TRUE),
('15:00:00', '15:30:00', TRUE),
('15:30:00', '16:00:00', TRUE),
('16:00:00', '16:30:00', TRUE),
('16:30:00', '17:00:00', TRUE);

-- 管理者アカウントの作成（パスワード: admin）
-- 注意: このパスワードハッシュは 'admin' をBCryptでハッシュ化したものです
-- 実際の環境では、より強力なパスワードを使用してください
INSERT INTO admins (login_id, password) VALUES
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy');

-- テスト用営業日データの追加（今日から7日間）
-- 注意: 実際の運用では、管理者画面から営業日を設定してください
INSERT INTO business_days (business_date, is_active, business_type) VALUES
(CURDATE(), TRUE, 'allday'),
(DATE_ADD(CURDATE(), INTERVAL 1 DAY), TRUE, 'allday'),
(DATE_ADD(CURDATE(), INTERVAL 2 DAY), TRUE, 'allday'),
(DATE_ADD(CURDATE(), INTERVAL 3 DAY), TRUE, 'allday'),
(DATE_ADD(CURDATE(), INTERVAL 4 DAY), TRUE, 'allday'),
(DATE_ADD(CURDATE(), INTERVAL 5 DAY), TRUE, 'allday'),
(DATE_ADD(CURDATE(), INTERVAL 6 DAY), TRUE, 'allday');

-- 確認用クエリ
SELECT 'Database initialized successfully!' AS message;
SELECT COUNT(*) AS time_slots_count FROM time_slots;
SELECT COUNT(*) AS admins_count FROM admins;
SELECT COUNT(*) AS business_days_count FROM business_days;

