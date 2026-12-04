<?php
require __DIR__ . '/db.php';
require_method('POST');

$data = input();
$username = is_string($data['username'] ?? null) ? trim($data['username']) : '';
$password = is_string($data['password'] ?? null) ? $data['password'] : '';

$stmt = $pdo->prepare('SELECT * FROM users WHERE username = ?');
$stmt->execute([$username]);
$user = $stmt->fetch();

if (!$user || $user['password'] !== $password) {
    respond(['message' => 'Wrong username or password'], 401);
}

unset($user['id'], $user['password']);
respond(['user' => $user]);
