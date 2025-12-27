<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>智能运营中台</title>
  <link rel="manifest" href="manifest.json">
  <meta name="theme-color" content="#4bb3d1">
  <link rel="stylesheet" href="style.css">
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
</head>
<body>
  <jsp:include page="header.html" flush="true"></jsp:include>

  <section class="portal-hero">
    <div>
      <h2 data-i18n="portal.title">智能运营中台</h2>
      <p data-i18n="portal.subtitle">融合推荐、搜索、PWA、权限与数据分析的一站式能力中心</p>
    </div>
    <div class="portal-actions">
      <a class="primary-button" href="search.jsp" data-i18n="portal.search">全站语义搜索</a>
      <a class="ghost-button" href="admin.jsp">权限管理后台</a>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>个性化内容推荐</h3>
      <span id="recommendation-summary" class="section-note"></span>
    </div>
    <ul id="recommendation-list" class="recommendation-list"></ul>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>语义检索 + 全站精准搜索</h3>
      <span class="section-note">支持行业关键词扩展与跨模块关联检索</span>
    </div>
    <form class="search-bar" action="search.jsp" method="get">
      <input type="text" name="q" placeholder="输入关键字，例如 AI / 数据科学 / 培训" required>
      <button type="submit" class="primary-button">立即搜索</button>
    </form>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>多终端响应式 + 渐进式加载</h3>
      <span class="section-note">弱网环境自动启用骨架屏与懒加载</span>
    </div>
    <div class="portal-grid">
      <article class="progressive-card" data-progressive>
        <h4>移动端优先</h4>
        <p>布局自动适配手机、平板与桌面端，保证核心内容优先加载。</p>
      </article>
      <article class="progressive-card" data-progressive>
        <h4>渐进式模块</h4>
        <p>重要信息优先渲染，图片与非关键模块延迟加载。</p>
      </article>
      <article class="progressive-card" data-progressive>
        <h4>性能感知</h4>
        <p>根据网络状态调整请求频率和缓存策略。</p>
      </article>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>PWA 离线访问与本地缓存</h3>
      <span class="section-note">离线阅读、缓存资源、断网可用</span>
    </div>
    <div class="pwa-card">
      <div>
        <h4>离线能力已启用</h4>
        <p>支持 Service Worker 缓存、离线兜底页面与资源预加载。</p>
      </div>
      <span id="pwa-status" class="status-badge">检测中...</span>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>基于角色的精细化权限管理</h3>
      <span class="section-note">多角色协作、审批流、访问控制</span>
    </div>
    <div class="portal-grid">
      <div class="info-card">
        <h4>角色矩阵</h4>
        <ul>
          <li>超级管理员：系统配置、权限分配、审计</li>
          <li>运营负责人：内容审批、活动投放、数据查看</li>
          <li>内容编辑：新闻发布、公告维护</li>
        </ul>
      </div>
      <div class="info-card">
        <h4>审批流程</h4>
        <p>支持内容发布前自动触发多级审批，并记录操作日志。</p>
        <a class="ghost-button" href="permission_center.jsp">查看权限中心</a>
      </div>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>数据可视化分析面板</h3>
      <span class="section-note">实时监控流量、转化、留存</span>
    </div>
    <div class="portal-grid analytics-grid">
      <div class="chart-card">
        <h4>流量趋势</h4>
        <canvas id="traffic-chart" height="140"></canvas>
      </div>
      <div class="chart-card">
        <h4>转化漏斗</h4>
        <canvas id="conversion-chart" height="140"></canvas>
      </div>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>全球化适配 + 多货币结算</h3>
      <span class="section-note">自动语言切换、多币种换算</span>
    </div>
    <div class="portal-grid">
      <div class="info-card">
        <h4>语言切换</h4>
        <label class="form-label" for="language-select">自动识别系统语言，可手动切换：</label>
        <select id="language-select" class="form-select">
          <option value="zh-CN">简体中文</option>
          <option value="en-US">English</option>
        </select>
      </div>
      <div class="info-card">
        <h4>多币种换算</h4>
        <div class="currency-row">
          <input id="amount-input" type="number" min="0" value="100" />
          <select id="currency-select">
            <option value="CNY">CNY</option>
            <option value="USD">USD</option>
            <option value="EUR">EUR</option>
            <option value="JPY">JPY</option>
          </select>
        </div>
        <p class="currency-output">预计金额：<span id="amount-output"></span></p>
      </div>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>安全体系：HTTPS + WAF + 漏洞扫描</h3>
      <span class="section-note">保障数据安全与合规</span>
    </div>
    <div class="portal-grid">
      <div class="info-card">
        <h4>安全策略</h4>
        <ul>
          <li>全站 HTTPS 加密传输</li>
          <li>WAF 防护已开启（SQL 注入 / XSS 防护）</li>
          <li>每周自动漏洞扫描与补丁提醒</li>
        </ul>
      </div>
      <div class="info-card">
        <h4>运行状态</h4>
        <p>最近一次扫描：今日 09:30</p>
        <p>风险等级：低</p>
        <p>建议：继续保持安全基线配置</p>
      </div>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3>开放 API 接口</h3>
      <span class="section-note">支持对接第三方系统与数据互联</span>
    </div>
    <div class="api-card">
      <pre id="api-snippet">GET /api/v1/contents?type=news&amp;keyword=AI
Authorization: Bearer &lt;token&gt;</pre>
      <button id="copy-api" class="ghost-button">复制示例</button>
      <a class="primary-button" href="api_center.jsp">查看 API 文档</a>
    </div>
  </section>

  <section class="portal-section">
    <div class="section-header">
      <h3 data-i18n="portal.chat">智能客服对话</h3>
      <span class="section-note">接入机器人 + 人工坐席 + 工单联动</span>
    </div>
    <div class="portal-grid">
      <div class="chat-card">
        <div id="chat-messages" class="chat-messages"></div>
        <form id="chat-form" class="chat-form">
          <input id="chat-input" type="text" placeholder="输入问题，例如 权限/支付/搜索" required>
          <button type="submit" class="primary-button">发送</button>
        </form>
      </div>
      <div class="ticket-card">
        <h4 data-i18n="portal.ticket">创建工单</h4>
        <form id="ticket-form" class="ticket-form">
          <input type="text" name="ticketTitle" placeholder="工单标题" required>
          <textarea name="ticketDetail" placeholder="描述问题或需求" required></textarea>
          <button type="submit" class="primary-button">提交工单</button>
        </form>
        <ul id="ticket-list" class="ticket-list"></ul>
      </div>
    </div>
  </section>

  <jsp:include page="foot.html" flush="true"></jsp:include>
  <script src="source/pwa.js"></script>
  <script src="source/portal.js"></script>
</body>
</html>
