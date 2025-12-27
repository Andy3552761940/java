<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>客户服务中心</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <div class="admin-page">
    <h2>客户服务中心</h2>
    <p class="section-note">智能机器人 + 工单系统联动，覆盖售前与售后。</p>
    <div class="portal-grid">
      <div class="chat-card">
        <div id="chat-messages" class="chat-messages"></div>
        <form id="chat-form" class="chat-form">
          <input id="chat-input" type="text" placeholder="输入问题，例如 权限/支付/搜索" required>
          <button type="submit" class="primary-button">发送</button>
        </form>
      </div>
      <div class="ticket-card">
        <h4>提交工单</h4>
        <form id="ticket-form" class="ticket-form">
          <input type="text" name="ticketTitle" placeholder="工单标题" required>
          <textarea name="ticketDetail" placeholder="描述问题或需求" required></textarea>
          <button type="submit" class="primary-button">提交工单</button>
        </form>
        <ul id="ticket-list" class="ticket-list"></ul>
      </div>
    </div>
  </div>
  <script src="source/portal.js"></script>
</body>
</html>
