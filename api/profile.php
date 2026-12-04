<?php
require __DIR__ . '/db.php';
require_method('PUT');

$userId = require_user($pdo);
$p = profile_fields(input());

$stmt = $pdo->prepare(
    'UPDATE users SET full_name = ?, email = ?, date_of_birth = ?, gender = ?, phone = ?
     WHERE id = ?'
);
$stmt->execute([
    $p['full_name'],
    $p['email'],
    $p['date_of_birth'],
    $p['gender'],
    $p['phone'],
    $userId,
]);

respond(['message' => 'Profile updated']);
