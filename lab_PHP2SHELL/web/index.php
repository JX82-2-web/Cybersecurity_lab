<?php
$projects = [
    ['code'=>'ATL-1001','name'=>'Atlas Migration','status'=>'ACTIVE','metric'=>'87%'],
    ['code'=>'NSB-1002','name'=>'Northstar Billing','status'=>'ACTIVE','metric'=>'64%'],
    ['code'=>'RPT-2004','name'=>'Reporting Pipeline','status'=>'MONITORED','metric'=>'92%'],
];
?>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Northstar Operations Portal</title>
<link rel="stylesheet" href="/assets/style.css">
</head>
<body>
<div class="noise"></div>
<header class="topbar">
  <div class="brand"><span class="brand-mark">N</span><div><strong>NORTHSTAR</strong><small>OPERATIONS PLATFORM</small></div></div>
  <nav><a class="active" href="/">Overview</a><a href="/api/v2/projects">Projects</a><a href="/api/v2/documents">Documents</a><a href="/api/v1/health">API</a></nav>
  <div class="health"><i></i> SYSTEM OPERATIONAL</div>
</header>

<main class="shell">
<section class="hero">
  <div class="hero-copy">
    <div class="eyebrow">ENTERPRISE MIGRATION CONTROL</div>
    <h1>Operational intelligence<br><span>without the noise.</span></h1>
    <p>Northstar coordinates migration, billing and reporting workloads across the enterprise estate.</p>
    <div class="hero-actions"><a class="btn primary" href="/api/v2/projects">Open projects</a><a class="btn ghost" href="/api/v2/documents">Browse documents</a></div>
  </div>
  <div class="scene" aria-label="Northstar 3D operational model">
    <div class="orbit orbit-a"></div><div class="orbit orbit-b"></div>
    <div class="cube"><div class="face front">N</div><div class="face back">OPS</div><div class="face right">24</div><div class="face left">API</div><div class="face top">RPT</div><div class="face bottom">80</div></div>
    <div class="node n1"></div><div class="node n2"></div><div class="node n3"></div>
  </div>
</section>

<section class="section-head"><div><div class="eyebrow">PORTFOLIO</div><h2>Active workstreams</h2></div><span class="muted">Last sync · 16:42 UTC</span></section>
<section class="cards">
<?php foreach ($projects as $p): ?>
<article class="card">
  <div class="card-top"><span class="code"><?=htmlspecialchars($p['code'])?></span><span class="pill"><?=htmlspecialchars($p['status'])?></span></div>
  <h3><?=htmlspecialchars($p['name'])?></h3>
  <div class="bar"><span style="width:<?=$p['metric']?>"></span></div>
  <div class="card-foot"><span>Delivery health</span><strong><?=htmlspecialchars($p['metric'])?></strong></div>
</article>
<?php endforeach; ?>
</section>

<section class="lower">
  <article class="panel">
    <div class="panel-title"><span>REPORTING FABRIC</span><span class="live"><i></i> LIVE</span></div>
    <div class="metrics"><div><strong>14</strong><small>queued jobs</small></div><div><strong>03</strong><small>workers</small></div><div><strong>99.98%</strong><small>availability</small></div></div>
    <div class="terminal"><span>$</span> northstar status --scope reporting<br><em>api/v2 · healthy · legacy compatibility enabled</em></div>
  </article>
  <article class="panel note">
    <div class="eyebrow">INTERNAL NOTICE</div>
    <h3>Legacy reporting compatibility remains enabled.</h3>
    <p>The v1 integration surface is retained for migration partners and monitored separately from the current API.</p>
    <a href="/api/v1/health">Inspect service status →</a>
  </article>
</section>
</main>
<footer>Northstar Operations Platform · build 2.5 · internal use</footer>
<script src="/assets/app.js"></script>
</body></html>
