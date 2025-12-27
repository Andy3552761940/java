(function () {
  var STORAGE = {
    engagement: 'portal_engagement_v1',
    tickets: 'portal_tickets_v1',
    chat: 'portal_chat_v1'
  };

  function readJson(key, fallback) {
    try {
      return JSON.parse(localStorage.getItem(key)) || fallback;
    } catch (error) {
      return fallback;
    }
  }

  function writeJson(key, value) {
    localStorage.setItem(key, JSON.stringify(value));
  }

  function updateRecommendation() {
    var list = document.getElementById('recommendation-list');
    var summary = document.getElementById('recommendation-summary');
    if (!list) {
      return;
    }

    var counts = readJson(STORAGE.engagement, {});
    var entries = Object.keys(counts)
      .map(function (key) {
        return { key: key, value: counts[key] };
      })
      .sort(function (a, b) {
        return b.value - a.value;
      });

    var labels = {
      news: '新闻热点',
      notice: '公告更新',
      activity: '活动推荐'
    };

    list.innerHTML = '';
    if (!entries.length) {
      list.innerHTML = '<li>暂无历史行为数据，先浏览新闻/公告/活动后再来查看推荐。</li>';
      if (summary) {
        summary.textContent = '当前使用冷启动推荐策略，待收集行为后将生成更精准内容。';
      }
      return;
    }

    entries.slice(0, 3).forEach(function (entry, index) {
      var li = document.createElement('li');
      li.textContent =
        (index + 1) + '. ' + (labels[entry.key] || entry.key) + '（兴趣度 ' + entry.value + '）';
      list.appendChild(li);
    });

    if (summary) {
      summary.textContent = '已根据最近浏览行为计算兴趣权重，并实时更新推荐排序。';
    }
  }

  function initLanguageSwitcher() {
    var selector = document.getElementById('language-select');
    if (!selector) {
      return;
    }

    var translations = {
      'zh-CN': {
        'portal.title': '智能运营中台',
        'portal.subtitle': '融合推荐、搜索、PWA、权限与数据分析的一站式能力中心',
        'portal.search': '全站语义搜索',
        'portal.chat': '智能客服对话',
        'portal.ticket': '创建工单'
      },
      'en-US': {
        'portal.title': 'Intelligent Operations Hub',
        'portal.subtitle': 'Unified recommendations, search, PWA, permissions, and analytics',
        'portal.search': 'Semantic Site Search',
        'portal.chat': 'Smart Support Chat',
        'portal.ticket': 'Create Ticket'
      }
    };

    function applyLanguage(language) {
      var textMap = translations[language] || translations['zh-CN'];
      document.querySelectorAll('[data-i18n]').forEach(function (node) {
        var key = node.getAttribute('data-i18n');
        if (textMap[key]) {
          node.textContent = textMap[key];
        }
      });
    }

    var initialLanguage = navigator.language && navigator.language.startsWith('en') ? 'en-US' : 'zh-CN';
    selector.value = initialLanguage;
    applyLanguage(initialLanguage);

    selector.addEventListener('change', function (event) {
      applyLanguage(event.target.value);
    });
  }

  function initCurrencyConverter() {
    var input = document.getElementById('amount-input');
    var output = document.getElementById('amount-output');
    var selector = document.getElementById('currency-select');
    if (!input || !output || !selector) {
      return;
    }

    var rates = {
      CNY: 1,
      USD: 0.14,
      EUR: 0.13,
      JPY: 20.5
    };

    function update() {
      var amount = parseFloat(input.value || '0');
      var currency = selector.value;
      var result = amount * (rates[currency] || 1);
      output.textContent = result.toFixed(2) + ' ' + currency;
    }

    input.addEventListener('input', update);
    selector.addEventListener('change', update);
    update();
  }

  function initPwaStatus() {
    var badge = document.getElementById('pwa-status');
    if (!badge) {
      return;
    }

    function renderStatus() {
      badge.textContent = navigator.onLine ? '在线运行中' : '离线模式启用';
      badge.className = navigator.onLine ? 'status-badge online' : 'status-badge offline';
    }

    window.addEventListener('online', renderStatus);
    window.addEventListener('offline', renderStatus);
    renderStatus();
  }

  function initProgressiveCards() {
    var cards = document.querySelectorAll('[data-progressive]');
    if (!cards.length) {
      return;
    }

    var observer = new IntersectionObserver(
      function (entries) {
        entries.forEach(function (entry) {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-visible');
            observer.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.2 }
    );

    cards.forEach(function (card) {
      observer.observe(card);
    });
  }

  function initCharts() {
    var trafficChart = document.getElementById('traffic-chart');
    var conversionChart = document.getElementById('conversion-chart');
    if (!trafficChart || !conversionChart || !window.Chart) {
      return;
    }

    new window.Chart(trafficChart, {
      type: 'line',
      data: {
        labels: ['周一', '周二', '周三', '周四', '周五', '周六', '周日'],
        datasets: [
          {
            label: '访问量',
            data: [1200, 1600, 1400, 1800, 2100, 2400, 2200],
            borderColor: '#4bb3d1',
            backgroundColor: 'rgba(75, 179, 209, 0.2)',
            fill: true,
            tension: 0.3
          }
        ]
      },
      options: {
        responsive: true,
        plugins: { legend: { display: false } }
      }
    });

    new window.Chart(conversionChart, {
      type: 'bar',
      data: {
        labels: ['注册', '阅读', '咨询', '转化'],
        datasets: [
          {
            label: '转化率',
            data: [68, 52, 33, 18],
            backgroundColor: ['#4bb3d1', '#7ec8de', '#9bd6e6', '#b7e3ef']
          }
        ]
      },
      options: {
        responsive: true,
        plugins: { legend: { display: false } }
      }
    });
  }

  function appendMessage(container, role, text) {
    var message = document.createElement('div');
    message.className = 'chat-message ' + role;
    message.textContent = text;
    container.appendChild(message);
  }

  function initChatbot() {
    var form = document.getElementById('chat-form');
    var input = document.getElementById('chat-input');
    var list = document.getElementById('chat-messages');
    if (!form || !input || !list) {
      return;
    }

    var history = readJson(STORAGE.chat, []);
    history.forEach(function (item) {
      appendMessage(list, item.role, item.text);
    });

    function persist(role, text) {
      history.push({ role: role, text: text });
      history = history.slice(-30);
      writeJson(STORAGE.chat, history);
    }

    form.addEventListener('submit', function (event) {
      event.preventDefault();
      var value = input.value.trim();
      if (!value) {
        return;
      }

      appendMessage(list, 'user', value);
      persist('user', value);
      input.value = '';

      var reply = '已收到您的咨询，我们会尽快响应。';
      if (/支付|付款|货币/.test(value)) {
        reply = '支持多币种结算，您可在支付中心选择 USD/EUR/JPY 等货币。';
      } else if (/权限|角色/.test(value)) {
        reply = '可在权限管理后台为成员分配管理员/运营/内容编辑角色。';
      } else if (/搜索|检索/.test(value)) {
        reply = '搜索已支持语义扩展，可尝试输入关键词或行业术语。';
      }

      appendMessage(list, 'bot', reply);
      persist('bot', reply);
      list.scrollTop = list.scrollHeight;
    });
  }

  function initTicketSystem() {
    var form = document.getElementById('ticket-form');
    var list = document.getElementById('ticket-list');
    if (!form || !list) {
      return;
    }

    function renderTickets(tickets) {
      list.innerHTML = '';
      if (!tickets.length) {
        list.innerHTML = '<li>暂无工单，提交后将在此跟踪状态。</li>';
        return;
      }

      tickets.forEach(function (ticket) {
        var li = document.createElement('li');
        li.textContent = ticket.title + '（状态：' + ticket.status + '）';
        list.appendChild(li);
      });
    }

    var tickets = readJson(STORAGE.tickets, []);
    renderTickets(tickets);

    form.addEventListener('submit', function (event) {
      event.preventDefault();
      var title = form.querySelector('[name="ticketTitle"]').value.trim();
      var detail = form.querySelector('[name="ticketDetail"]').value.trim();
      if (!title || !detail) {
        return;
      }

      var ticket = {
        title: title,
        detail: detail,
        status: '待响应'
      };

      tickets.unshift(ticket);
      tickets = tickets.slice(0, 10);
      writeJson(STORAGE.tickets, tickets);
      form.reset();
      renderTickets(tickets);
    });
  }

  function initApiCopy() {
    var button = document.getElementById('copy-api');
    var code = document.getElementById('api-snippet');
    if (!button || !code || !navigator.clipboard) {
      return;
    }

    button.addEventListener('click', function () {
      navigator.clipboard.writeText(code.textContent.trim());
      button.textContent = '已复制';
      setTimeout(function () {
        button.textContent = '复制示例';
      }, 2000);
    });
  }

  document.addEventListener('DOMContentLoaded', function () {
    updateRecommendation();
    initLanguageSwitcher();
    initCurrencyConverter();
    initPwaStatus();
    initProgressiveCards();
    initCharts();
    initChatbot();
    initTicketSystem();
    initApiCopy();
  });
})();
