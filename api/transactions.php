<?php
require __DIR__ . '/db.php';
require_method('GET', 'POST', 'PUT', 'DELETE');

$userId = require_user($pdo);
$method = $_SERVER['REQUEST_METHOD'];

function transaction_fields(array $data): array
{
    $isIncome = $data['is_income'] ?? null;
    $category = $data['category'] ?? '';
    $amount = $data['amount'] ?? null;
    $date = $data['date'] ?? '';
    $description = $data['description'] ?? '';

    $allowed = $isIncome === true
        ? ['Salary', 'Investment', 'Others']
        : ['Housing & Utilities', 'Food & Dining', 'Transport', 'Entertainment', 'Others'];

    if (!is_bool($isIncome)
        || !in_array($category, $allowed, true)
        || !is_int($amount) || $amount <= 0 || $amount > 2147483647
        || !valid_date($date)
        || !is_string($description) || mb_strlen($description) > 255) {
        respond(['message' => 'Invalid transaction'], 422);
    }

    return [$category, $amount, (int) $isIncome, $date, trim($description)];
}

if ($method === 'GET') {
    $stmt = $pdo->prepare(
        'SELECT id, category, amount, is_income, `date`, description
         FROM transactions WHERE user_id = ? ORDER BY `date` DESC, id DESC'
    );
    $stmt->execute([$userId]);
    $rows = array_map(function (array $row) {
        $row['id'] = (int) $row['id'];
        $row['amount'] = (int) $row['amount'];
        $row['is_income'] = (bool) $row['is_income'];
        return $row;
    }, $stmt->fetchAll());
    respond($rows);
}

if ($method === 'POST') {
    $stmt = $pdo->prepare(
        'INSERT INTO transactions (category, amount, is_income, `date`, description, user_id)
         VALUES (?, ?, ?, ?, ?, ?)'
    );
    $stmt->execute(array_merge(transaction_fields(input()), [$userId]));
    respond(['id' => (int) $pdo->lastInsertId()], 201);
}

// PUT dan DELETE: transactions.php?id=123 (hanya milik user yang login)
$id = (int) ($_GET['id'] ?? 0);
$stmt = $pdo->prepare('SELECT 1 FROM transactions WHERE id = ? AND user_id = ?');
$stmt->execute([$id, $userId]);
if (!$stmt->fetchColumn()) {
    respond(['message' => 'Transaction not found'], 404);
}

if ($method === 'PUT') {
    $stmt = $pdo->prepare(
        'UPDATE transactions SET category = ?, amount = ?, is_income = ?, `date` = ?, description = ?
         WHERE id = ? AND user_id = ?'
    );
    $stmt->execute(array_merge(transaction_fields(input()), [$id, $userId]));
    respond(['message' => 'Transaction updated']);
}

$pdo->prepare('DELETE FROM transactions WHERE id = ? AND user_id = ?')->execute([$id, $userId]);
respond(['message' => 'Transaction deleted']);
