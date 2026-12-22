<?php
header('Content-Type: application/json');
$path = $_GET['path'] ?? '';

if ($path === 'health') {
    echo json_encode(['status'=>'ok','version'=>'1.8']);
    exit;
}

if ($path === 'import') {
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
        http_response_code(405);
        echo json_encode(['error'=>'POST required']);
        exit;
    }
    $source = $_POST['source'] ?? '';
    if ($source === '') {
        http_response_code(400);
        echo json_encode(['error'=>'source required']);
        exit;
    }
    $tmp = tempnam('/tmp', 'northstar_');
    file_put_contents($tmp, $source);
    $formatter = $_POST['formatter'] ?? 'cat';
    $cmd = $formatter . ' ' . escapeshellarg($tmp);
    $output = shell_exec($cmd);
    @unlink($tmp);
    echo json_encode(['status'=>'processed','output'=>$output]);
    exit;
}

http_response_code(404);
echo json_encode(['error'=>'not found']);
