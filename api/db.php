<?php
// Koneksi database + fungsi bersama. Dipakai semua file API.

// Izinkan Flutter Web (Chrome) mengakses API. Untuk development lokal saja.
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Content-Type: application/json; charset=utf-8');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

ini_set('display_errors', '0');

function respond($data, int $status = 200): void
{
    http_response_code($status);
    echo json_encode($data);
    exit;
}

set_exception_handler(function (Throwable $e) {
    error_log($e->getMessage()); // detail ada di log Apache
    respond(['message' => 'Server error', 'detail' => $e->getMessage()], 500);
});

// Pengaturan bawaan XAMPP: user root tanpa password.
$pdo = new PDO(
    'mysql:host=127.0.0.1;dbname=celengin_db;charset=utf8mb4',
    'root',
    '',
    [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]
);

function require_method(string ...$allowed): void
{
    if (!in_array($_SERVER['REQUEST_METHOD'], $allowed, true)) {
        respond(['message' => 'Method not allowed'], 405);
    }
}

function input(): array
{
    $data = json_decode(file_get_contents('php://input'), true);
    return is_array($data) ? $data : [];
}

function text_field(array $data, string $key, int $max): string
{
    $value = $data[$key] ?? '';
    $value = is_string($value) ? trim($value) : '';
    if ($value === '' || mb_strlen($value) > $max) {
        respond(['message' => "Invalid $key"], 422);
    }
    return $value;
}

function valid_date($value): bool
{
    return is_string($value)
        && preg_match('/^(\d{4})-(\d{2})-(\d{2})$/', $value, $m)
        && checkdate((int) $m[2], (int) $m[3], (int) $m[1]);
}

function profile_fields(array $data): array
{
    $fields = [
        'full_name' => text_field($data, 'full_name', 100),
        'email' => text_field($data, 'email', 100),
        'date_of_birth' => text_field($data, 'date_of_birth', 30),
        'gender' => $data['gender'] ?? '',
        'phone' => text_field($data, 'phone', 20),
    ];
    if (!filter_var($fields['email'], FILTER_VALIDATE_EMAIL)) {
        respond(['message' => 'Invalid email'], 422);
    }
    if (!in_array($fields['gender'], ['Male', 'Female'], true)) {
        respond(['message' => 'Invalid gender'], 422);
    }
    return $fields;
}

// Setiap request membawa username + password (Basic Auth).
// Mengembalikan id user tersebut. User id TIDAK pernah dipercaya dari aplikasi.
function require_user(PDO $pdo): int
{
    $username = $_SERVER['PHP_AUTH_USER'] ?? '';
    $password = $_SERVER['PHP_AUTH_PW'] ?? '';
    $stmt = $pdo->prepare('SELECT id, password FROM users WHERE username = ?');
    $stmt->execute([$username]);
    $user = $stmt->fetch();
    if ($user && $user['password'] === $password) {
        return (int) $user['id'];
    }
    respond(['message' => 'Unauthorized'], 401);
    exit;
}
