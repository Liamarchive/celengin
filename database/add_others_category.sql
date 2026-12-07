-- Menambahkan kategori 'Others' (income & expense).
-- Jalankan SEKALI di database yang sudah ada (phpMyAdmin > SQL).
-- Database baru dari celengin_db.sql sudah otomatis mengandung 'Others'.
ALTER TABLE `transactions`
  MODIFY `category` ENUM(
    'Housing & Utilities','Food & Dining','Transport','Entertainment',
    'Salary','Investment','Others'
  ) NOT NULL;
