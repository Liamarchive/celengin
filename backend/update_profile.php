<?php
require 'config.php';
$in = input();

try {
  $stmt = $pdo->prepare(
    'UPDATE users SET full_name = ?, email = ?, date_of_birth = ?, gender = ?, phone = ?
     WHERE id = ?'
  );
  $stmt->execute([
    $in['full_name'] ?? '', $in['email'] ?? '', $in['date_of_birth'] ?? '',
    $in['gender'] ?? '', $in['phone'] ?? '', (int)($in['id'] ?? 0),
  ]);
} catch (PDOException $e) {
  respond(['error' => 'Data profil tidak valid'], 400);
}
respond(['updated' => true]);
