<?php
require 'config.php';
$method = $_SERVER['REQUEST_METHOD'];

// GET  ?user_id=1            -> daftar transaksi user
if ($method === 'GET') {
  $stmt = $pdo->prepare(
    'SELECT id, category, amount, is_income, date, description
     FROM transactions WHERE user_id = ? ORDER BY date DESC, id DESC'
  );
  $stmt->execute([(int)($_GET['user_id'] ?? 0)]);
  // TransactionModel.fromJson butuh: id int, amount int, is_income bool
  $rows = array_map(function ($r) {
    $r['id'] = (int)$r['id'];
    $r['amount'] = (int)$r['amount'];
    $r['is_income'] = (bool)$r['is_income'];
    return $r;
  }, $stmt->fetchAll());
  respond($rows);
}

// POST body JSON             -> tambah transaksi
if ($method === 'POST') {
  $in = input();
  try {
    $stmt = $pdo->prepare(
      'INSERT INTO transactions (user_id, category, amount, is_income, date, description)
       VALUES (?, ?, ?, ?, ?, ?)'
    );
    $stmt->execute([
      (int)($in['user_id'] ?? 0),
      $in['category'] ?? '',
      (int)($in['amount'] ?? 0),
      !empty($in['is_income']) ? 1 : 0,
      $in['date'] ?? date('Y-m-d'),
      $in['description'] ?? null,
    ]);
  } catch (PDOException $e) {
    respond(['error' => 'Data transaksi tidak valid'], 400);
  }
  respond(['id' => (int)$pdo->lastInsertId()], 201);
}

// PUT body JSON              -> ubah transaksi (wajib ada id)
if ($method === 'PUT') {
  $in = input();
  try {
    $stmt = $pdo->prepare(
      'UPDATE transactions
       SET category = ?, amount = ?, is_income = ?, date = ?, description = ?
       WHERE id = ? AND user_id = ?'
    );
    $stmt->execute([
      $in['category'] ?? '',
      (int)($in['amount'] ?? 0),
      !empty($in['is_income']) ? 1 : 0,
      $in['date'] ?? date('Y-m-d'),
      $in['description'] ?? null,
      (int)($in['id'] ?? 0),
      (int)($in['user_id'] ?? 0),
    ]);
  } catch (PDOException $e) {
    respond(['error' => 'Data transaksi tidak valid'], 400);
  }
  respond(['updated' => $stmt->rowCount()]);
}

// DELETE ?id=5&user_id=1     -> hapus transaksi
if ($method === 'DELETE') {
  $stmt = $pdo->prepare('DELETE FROM transactions WHERE id = ? AND user_id = ?');
  $stmt->execute([(int)($_GET['id'] ?? 0), (int)($_GET['user_id'] ?? 0)]);
  respond(['deleted' => $stmt->rowCount()]);
}

respond(['error' => 'Method tidak didukung'], 405);
