<?php
header('Content-Type: application/json');
$path = trim($_GET['path'] ?? '', '/');
$routes = [
 'health'=>['status'=>'ok','version'=>'2.4'],
 'projects'=>[
   ['id'=>1001,'name'=>'Atlas Migration','status'=>'active'],
   ['id'=>1002,'name'=>'Northstar Billing','status'=>'active']
 ],
 'documents'=>[
   ['id'=>501,'name'=>'migration-guide.pdf'],
   ['id'=>502,'name'=>'reporting-policy.pdf']
 ]
];
if(isset($routes[$path])){echo json_encode($routes[$path]);exit;}
http_response_code(404); echo json_encode(['error'=>'not found']);
