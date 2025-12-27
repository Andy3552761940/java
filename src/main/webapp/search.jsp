<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="javax.naming.*" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>全站语义搜索</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <jsp:include page="header.html" flush="true"></jsp:include>

  <section class="search-page">
    <h2>全站语义搜索</h2>
    <form class="search-bar" method="get" action="search.jsp">
      <input type="text" name="q" value="<%= request.getParameter("q") != null ? request.getParameter("q") : "" %>" placeholder="输入关键词，例如 AI / 教学 / 活动" required>
      <button type="submit" class="primary-button">搜索</button>
    </form>

    <%
      String query = request.getParameter("q");
      if (query != null && !query.trim().isEmpty()) {
        Set<String> terms = new LinkedHashSet<>();
        String normalized = query.trim();
        terms.add(normalized);
        for (String token : normalized.split("\\s+")) {
          if (!token.isEmpty()) {
            terms.add(token);
          }
        }
        Map<String, List<String>> synonyms = new HashMap<>();
        synonyms.put("AI", Arrays.asList("人工智能", "智能"));
        synonyms.put("人工智能", Arrays.asList("AI", "智能"));
        synonyms.put("数据", Arrays.asList("数据科学", "data"));
        synonyms.put("教学", Arrays.asList("课程", "课堂"));
        synonyms.put("活动", Arrays.asList("赛事", "实践"));

        List<String> expanded = new ArrayList<>();
        for (String term : terms) {
          expanded.add(term);
          if (synonyms.containsKey(term)) {
            expanded.addAll(synonyms.get(term));
          }
        }

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Map<String, String>> results = new ArrayList<>();
        try {
          Context ctx = new InitialContext();
          DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
          conn = ds.getConnection();

          String[] tables = {"news", "notice", "activity"};
          String[] labels = {"新闻", "公告", "活动"};
          String[] timeColumns = {"publish_time", "create_time", "create_time"};

          for (int i = 0; i < tables.length; i++) {
            StringBuilder sql = new StringBuilder("SELECT id, title, " + timeColumns[i] + " AS time FROM " + tables[i] + " WHERE ");
            for (int j = 0; j < expanded.size(); j++) {
              if (j > 0) {
                sql.append(" OR ");
              }
              sql.append("(title LIKE ? OR content LIKE ?)");
            }
            sql.append(" ORDER BY " + timeColumns[i] + " DESC LIMIT 10");
            pstmt = conn.prepareStatement(sql.toString());
            int index = 1;
            for (String term : expanded) {
              String pattern = "%" + term + "%";
              pstmt.setString(index++, pattern);
              pstmt.setString(index++, pattern);
            }
            rs = pstmt.executeQuery();
            while (rs.next()) {
              Map<String, String> row = new HashMap<>();
              row.put("id", rs.getString("id"));
              row.put("title", rs.getString("title"));
              row.put("time", rs.getString("time"));
              row.put("type", labels[i]);
              row.put("table", tables[i]);
              results.add(row);
            }
            rs.close();
            pstmt.close();
          }

    %>
      <div class="search-result">
        <p>关键词扩展：<%= String.join("、", expanded) %></p>
        <h3>搜索结果（<%= results.size() %>）</h3>
        <ul class="result-list">
          <%
            for (Map<String, String> row : results) {
              String detailLink = "#";
              if ("news".equals(row.get("table"))) {
                detailLink = "newspage.jsp?id=" + row.get("id");
              } else if ("notice".equals(row.get("table"))) {
                detailLink = "noticepage.jsp?id=" + row.get("id");
              } else if ("activity".equals(row.get("table"))) {
                detailLink = "activitypage.jsp?id=" + row.get("id");
              }
          %>
            <li>
              <span class="result-tag"><%= row.get("type") %></span>
              <a href="<%= detailLink %>"><%= row.get("title") %></a>
              <span class="result-time"><%= row.get("time") %></span>
            </li>
          <%
            }
            if (results.isEmpty()) {
          %>
            <li>未找到匹配内容，建议尝试其他关键词。</li>
          <%
            }
          %>
        </ul>
      </div>
    <%
        } catch (Exception e) {
          out.print("搜索服务暂时不可用，请稍后再试。");
          e.printStackTrace();
        } finally {
          if (rs != null) rs.close();
          if (pstmt != null) pstmt.close();
          if (conn != null) conn.close();
        }
      }
    %>
  </section>

  <jsp:include page="foot.html" flush="true"></jsp:include>
</body>
</html>
