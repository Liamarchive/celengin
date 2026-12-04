<?php
require __DIR__ . '/db.php';
require_method('POST');

$data = input();
$username = text_field($data, 'username', 50);
$password = $data['password'] ?? '';
if (!is_string($password) || mb_strlen($password) < 6 || mb_strlen($password) > 100) {
    respond(['message' => 'Password must be 6-100 characters'], 422);
}
if (strpos($username, ':') !== false) { // ':' dipakai pemisah di Basic Auth
    respond(['message' => 'Username cannot contain ":"'], 422);
}
$p = profile_fields($data);

try {
    $stmt = $pdo->prepare(
        'INSERT INTO users (username, password, full_name, email, date_of_birth, gender, phone)
         VALUES (?, ?, ?, ?, ?, ?, ?)'
    );
    $stmt->execute([
        $username,
        $password,
        $p['full_name'],
        $p['email'],
        $p['date_of_birth'],
        $p['gender'],
        $p['phone'],
    ]);
} catch (PDOException $e) {
    if (($e->errorInfo[1] ?? 0) === 1062) { // duplikat
        respond(['message' => 'Username already taken'], 409);
    }
    throw $e;
}

respond(['message' => 'Registered'], 201);
