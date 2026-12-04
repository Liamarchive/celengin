<?php
require 'config.php';
$in = input();
$pw = $in['password'] ?? '';

$stmt = $pdo->prepare('SELECT * FROM users WHERE username = ?');
$stmt->execute([$in['username'] ?? '']);
$u = $stmt->fetch();

// Password disimpan sebagai teks biasa, jadi dibandingkan langsung.
// password_verify hanya supaya akun lama yang sempat ter-hash tetap bisa login.
$ok = $u && (hash_equals($u['password'], $pw) || password_verify($pw, $u['password']));
if (!$ok) respond(['error' => 'Username atau password salah'], 401);

unset($u['password']);
respond($u);
