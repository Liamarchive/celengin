<?php
require 'config.php';
$in = input();

foreach (['username','password','full_name','email','date_of_birth','gender','phone'] as $f) {
  if (empty($in[$f])) respond(['error' => "Field $f wajib diisi"], 400);
}

try {
  $stmt = $pdo->prepare(
    'INSERT INTO users (username, password, full_name, email, date_of_birth, gender, phone)
     VALUES (?, ?, ?, ?, ?, ?, ?)'
  );
  $stmt->execute([
    $in['username'],
    $in['password'], // disimpan apa adanya (teks biasa), sesuai permintaan
    $in['full_name'], $in['email'], $in['date_of_birth'], $in['gender'], $in['phone'],
  ]);
} catch (PDOException $e) {
  respond(['error' => 'Username sudah dipakai atau data tidak valid'], 409);
}
respond(['id' => (int)$pdo->lastInsertId()], 201);
