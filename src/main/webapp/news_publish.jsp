<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>新闻发布</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .publish-container {
            max-width: 800px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        #title {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }
        #content {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            min-height: 300px;
            font-size: 16px;
            line-height: 1.6;
        }
        .btn-submit {
            background-color: #0a84b3;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn-submit:hover {
            background-color: #086a91;
        }
    </style>
</head>
<body>
    <div class="publish-container">
        <h2>>>发布新闻</h2>
        <form action="publish_news.jsp" method="post">
            <div class="form-group">
                <label for="title">新闻标题：</label>
                <input type="text" id="title" name="title" required>
            </div>
            <div class="form-group">
                <label for="content">新闻内容：</label>
                <textarea id="content" name="content" required></textarea>
            </div>
            <div class="form-group">
                <label for="publisher">发布者：</label>
                <input type="text" id="publisher" name="publisher" value="administrator" readonly>
            </div>
            <button type="submit" class="btn-submit">发布新闻</button>
        </form>
    </div>
</body>
</html>