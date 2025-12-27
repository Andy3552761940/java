<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>权限管理中心</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <div class="admin-page">
    <h2>权限管理中心</h2>
    <p class="section-note">为多用户协作提供细粒度角色与权限配置。</p>
    <table>
      <thead>
        <tr>
          <th>角色</th>
          <th>内容管理</th>
          <th>数据分析</th>
          <th>系统配置</th>
          <th>审批流</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>超级管理员</td>
          <td>全部</td>
          <td>全部</td>
          <td>全部</td>
          <td>审批/授权</td>
        </tr>
        <tr>
          <td>运营负责人</td>
          <td>发布/审核</td>
          <td>查看/导出</td>
          <td>部分配置</td>
          <td>初审</td>
        </tr>
        <tr>
          <td>内容编辑</td>
          <td>编辑/提交</td>
          <td>查看</td>
          <td>无</td>
          <td>无</td>
        </tr>
      </tbody>
    </table>
    <div class="info-card">
      <h4>权限策略建议</h4>
      <ul>
        <li>关键操作需审批人确认，防止误操作。</li>
        <li>对外 API 访问需绑定密钥与 IP 白名单。</li>
        <li>新增成员默认最小权限，可按需升级。</li>
      </ul>
    </div>
  </div>
</body>
</html>
