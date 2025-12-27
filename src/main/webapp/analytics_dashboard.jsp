<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>数据分析面板</title>
  <link rel="stylesheet" href="style.css">
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
</head>
<body>
  <div class="admin-page">
    <h2>实时数据分析</h2>
    <p class="section-note">监控流量、活跃度、转化率等核心指标。</p>
    <div class="portal-grid analytics-grid">
      <div class="chart-card">
        <h4>实时流量</h4>
        <canvas id="traffic-chart" height="140"></canvas>
      </div>
      <div class="chart-card">
        <h4>转化漏斗</h4>
        <canvas id="conversion-chart" height="140"></canvas>
      </div>
    </div>
  </div>
  <script src="source/portal.js"></script>
</body>
</html>
