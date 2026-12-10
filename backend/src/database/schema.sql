-- ============================================================
-- HostelHub - Complete Database Schema
-- Run this file in MySQL to set up the entire database
-- ============================================================

CREATE DATABASE IF NOT EXISTS hostelhub CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hostelhub;

-- ============================================================
-- 1. USERS (Base auth table for all roles)
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin', 'warden', 'student', 'security', 'parent') NOT NULL DEFAULT 'student',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================================
-- 2. ROOMS
-- ============================================================
CREATE TABLE IF NOT EXISTS rooms (
  room_id INT AUTO_INCREMENT PRIMARY KEY,
  room_number VARCHAR(20) NOT NULL UNIQUE,
  block VARCHAR(10) NOT NULL,
  floor INT NOT NULL DEFAULT 1,
  capacity INT NOT NULL DEFAULT 4,
  occupied INT NOT NULL DEFAULT 0,
  status ENUM('available', 'full', 'maintenance') DEFAULT 'available',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 3. STUDENTS
-- ============================================================
CREATE TABLE IF NOT EXISTS students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  room_id INT DEFAULT NULL,
  student_number VARCHAR(20),
  usn VARCHAR(20),
  course VARCHAR(100),
  branch VARCHAR(100),
  year INT,
  semester INT,
  phone VARCHAR(15),
  blood_group VARCHAR(10),
  address TEXT,
  permanent_address TEXT,
  parent_name VARCHAR(100),
  parent_phone VARCHAR(15),
  aadhar_number VARCHAR(20),
  age INT,
  status ENUM('active', 'left') DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE SET NULL
);

-- ============================================================
-- 4. COMPLAINTS
-- ============================================================
CREATE TABLE IF NOT EXISTS complaints (
  complaint_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  title VARCHAR(200) NOT NULL,
  description TEXT,
  category ENUM('electrical', 'plumbing', 'cleaning', 'internet', 'other') DEFAULT 'other',
  priority ENUM('low', 'medium', 'high', 'critical') DEFAULT 'medium',
  status ENUM('pending', 'in-progress', 'resolved', 'rejected') DEFAULT 'pending',
  remarks TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- ============================================================
-- 5. FEES
-- ============================================================
CREATE TABLE IF NOT EXISTS fees (
  fee_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  paid_amount DECIMAL(10,2) DEFAULT 0.00,
  due_date DATE,
  payment_date DATE DEFAULT NULL,
  status ENUM('unpaid', 'partial', 'paid') DEFAULT 'unpaid',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- ============================================================
-- 6. FEE PAYMENT REQUESTS
-- ============================================================
CREATE TABLE IF NOT EXISTS fee_payment_requests (
  request_id INT AUTO_INCREMENT PRIMARY KEY,
  fee_id INT NOT NULL,
  student_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  transaction_id VARCHAR(100),
  status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
  remarks TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (fee_id) REFERENCES fees(fee_id) ON DELETE CASCADE,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- ============================================================
-- 7. LEAVE REQUESTS
-- ============================================================
CREATE TABLE IF NOT EXISTS leave_requests (
  leave_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  reason TEXT NOT NULL,
  destination VARCHAR(200) DEFAULT 'N/A',
  from_date DATE NOT NULL,
  to_date DATE NOT NULL,
  status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
  approved_by INT DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  FOREIGN KEY (approved_by) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================================
-- 8. NOTICES
-- ============================================================
CREATE TABLE IF NOT EXISTS notices (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  content TEXT,
  attachment_url VARCHAR(500),
  file_name VARCHAR(200),
  created_by INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- 9. INVENTORY
-- ============================================================
CREATE TABLE IF NOT EXISTS inventory (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200) NOT NULL UNIQUE,
  quantity INT NOT NULL DEFAULT 0,
  description TEXT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================================
-- 10. MESS MENU
-- ============================================================
CREATE TABLE IF NOT EXISTS mess_menu (
  id INT AUTO_INCREMENT PRIMARY KEY,
  day_name ENUM('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL UNIQUE,
  tiffin TEXT,
  lunch TEXT,
  snacks TEXT,
  dinner TEXT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================================
-- 11. BROADCASTS
-- ============================================================
CREATE TABLE IF NOT EXISTS broadcasts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  message TEXT NOT NULL,
  type ENUM('alert', 'info', 'emergency') DEFAULT 'alert',
  is_active BOOLEAN DEFAULT TRUE,
  created_by INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- 12. SECURITY ASSIGNMENTS
-- ============================================================
CREATE TABLE IF NOT EXISTS security_assignments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  security_id INT NOT NULL,
  location VARCHAR(200) NOT NULL,
  shift ENUM('morning', 'afternoon', 'night') DEFAULT 'morning',
  assigned_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (security_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- 13. SECURITY ALERTS
-- ============================================================
CREATE TABLE IF NOT EXISTS security_alerts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  security_id INT NOT NULL,
  title VARCHAR(200) NOT NULL,
  description TEXT,
  type ENUM('fire', 'suspicious', 'emergency', 'other') DEFAULT 'other',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (security_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- 14. STAFF PROFILES
-- ============================================================
CREATE TABLE IF NOT EXISTS staff_profiles (
  profile_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL UNIQUE,
  phone VARCHAR(15),
  address TEXT,
  experience VARCHAR(100),
  blood_group VARCHAR(10),
  emergency_contact VARCHAR(15),
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- 15. GATE LOGS
-- ============================================================
CREATE TABLE IF NOT EXISTS gate_logs (
  log_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  security_id INT,
  type ENUM('entry', 'exit') NOT NULL,
  destination VARCHAR(200) DEFAULT 'N/A',
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  FOREIGN KEY (security_id) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================================
-- 16. ATTENDANCE LOGS (Staff check-in/out)
-- ============================================================
CREATE TABLE IF NOT EXISTS attendance_logs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  type ENUM('check-in', 'check-out') NOT NULL,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- 17. STUDENT ATTENDANCE (Daily Roll Call)
-- ============================================================
CREATE TABLE IF NOT EXISTS student_attendance (
  attendance_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  status ENUM('present', 'absent', 'on_leave') NOT NULL DEFAULT 'present',
  date DATE NOT NULL,
  marked_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY unique_student_date (student_id, date),
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  FOREIGN KEY (marked_by) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================================
-- 18. PRIVATE MESSAGES
-- ============================================================
CREATE TABLE IF NOT EXISTS private_messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sender_id INT NOT NULL,
  recipient_id INT DEFAULT NULL,
  recipient_role ENUM('admin', 'warden', 'student', 'security') DEFAULT NULL,
  content TEXT,
  attachment_url VARCHAR(500),
  file_name VARCHAR(200),
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (recipient_id) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================================
-- 19. SETTINGS (for global config like fee deadline)
-- ============================================================
CREATE TABLE IF NOT EXISTS settings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  setting_key VARCHAR(100) NOT NULL UNIQUE,
  setting_value TEXT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================================
-- 20. QR ATTENDANCE SESSIONS
-- ============================================================
CREATE TABLE IF NOT EXISTS qr_attendance_sessions (
  session_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  session_token VARCHAR(100) NOT NULL UNIQUE,
  created_by INT NOT NULL,
  expires_at DATETIME NOT NULL,
  status ENUM('active', 'expired', 'closed') DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- 21. QR ATTENDANCE RECORDS
-- ============================================================
CREATE TABLE IF NOT EXISTS qr_attendance_records (
  record_id INT AUTO_INCREMENT PRIMARY KEY,
  session_id INT NOT NULL,
  student_id INT NOT NULL,
  marked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY unique_session_student (session_id, student_id),
  FOREIGN KEY (session_id) REFERENCES qr_attendance_sessions(session_id) ON DELETE CASCADE,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- ============================================================
-- SEED DATA
-- ============================================================

-- Default mess menu for all 7 days
INSERT IGNORE INTO mess_menu (day_name, tiffin, lunch, snacks, dinner) VALUES
('Monday',    'Idli Sambar', 'Rice, Dal, Sabzi, Roti', 'Tea & Biscuits', 'Chapati, Paneer Curry, Rice'),
('Tuesday',   'Poha', 'Rice, Rajma, Roti, Salad', 'Bread Pakoda', 'Roti, Dal Tadka, Rice'),
('Wednesday', 'Upma', 'Rice, Chole, Roti, Raita', 'Samosa', 'Chapati, Mix Veg, Rice'),
('Thursday',  'Dosa Chutney', 'Rice, Dal Fry, Roti, Sabzi', 'Tea & Namkeen', 'Roti, Kadhi, Rice'),
('Friday',    'Puri Sabzi', 'Rice, Dal Makhani, Roti, Salad', 'Vada', 'Chapati, Palak Paneer, Rice'),
('Saturday',  'Paratha Curd', 'Pulao, Raita, Salad', 'Pakoda', 'Rice, Dal, Roti, Aloo Sabzi'),
('Sunday',    'Chole Bhature', 'Special Biryani, Raita, Sweet', 'Tea & Cake', 'Roti, Butter Dal, Rice, Kheer');

-- Default settings
INSERT IGNORE INTO settings (setting_key, setting_value) VALUES
('fee_deadline', 'Not Announced Yet'),
('hostel_name', 'HostelHub'),
('academic_year', '2025-2026');

-- Default Admin Account (password: admin123)
INSERT IGNORE INTO users (name, email, password, role) VALUES 
('Admin', 'admin@hostelhub.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'admin');

-- Default Warden Account (password: warden123)
INSERT IGNORE INTO users (name, email, password, role) VALUES 
('Warden Singh', 'warden@hostelhub.com', '$2a$10$TKh8H1.PfPiVUt5AagJsNO/Td9OWMkQRXUuRVEiFMRNbRxgRUkyOm', 'warden');

-- Default Security Account (password: security123)
INSERT IGNORE INTO users (name, email, password, role) VALUES 
('Security Guard', 'security@hostelhub.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.L5R4Rc6Iu', 'security');

-- Sample Rooms (Block A, B, C)
INSERT IGNORE INTO rooms (room_number, block, floor, capacity, occupied, status) VALUES
('A101', 'A', 1, 4, 0, 'available'),
('A102', 'A', 1, 4, 0, 'available'),
('A103', 'A', 1, 4, 0, 'available'),
('A201', 'A', 2, 4, 0, 'available'),
('A202', 'A', 2, 4, 0, 'available'),
('B101', 'B', 1, 4, 0, 'available'),
('B102', 'B', 1, 4, 0, 'available'),
('B201', 'B', 2, 4, 0, 'available'),
('B202', 'B', 2, 4, 0, 'available'),
('C101', 'C', 1, 2, 0, 'available'),
('C102', 'C', 1, 2, 0, 'available'),
('C201', 'C', 2, 2, 0, 'available');
