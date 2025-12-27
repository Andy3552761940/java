<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>开放 API 文档</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <div class="admin-page">
    <h2>开放 API 文档</h2>
    <p class="section-note">支持与第三方系统的无缝集成。</p>

    <div class="info-card">
      <h4>内容检索接口</h4>
      <pre>GET /api/v1/contents?type=news&amp;keyword=AI
Headers: Authorization: Bearer &lt;token&gt;</pre>
      <p>返回新闻、公告、活动的统一结构化数据。</p>
    </div>

    <div class="info-card">
      <h4>用户行为接口</h4>
      <pre>POST /api/v1/analytics/events
Body: {"userId": "u-1001", "event": "view", "objectId": "news-88"}</pre>
      <p>用于对接外部 BI 或营销自动化系统。</p>
    </div>

    <div class="info-card">
      <h4>Webhook 回调</h4>
      <pre>POST /api/v1/webhooks/register
Body: {"url": "https://partner.com/webhook", "events": ["publish", "audit"]}</pre>
      <p>支持内容发布、审批流状态的实时推送。</p>
    </div>
  </div>
</body>
</html>
