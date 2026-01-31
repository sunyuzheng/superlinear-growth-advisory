// 简单的 Node.js 服务器来服务静态文件
// 这个文件作为备选方案，如果 serve 包不可用
const express = require('express');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 8000;

// 服务静态文件
app.use(express.static(path.join(__dirname, 'dist')));

// 处理 SPA 路由，所有请求都返回 index.html
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'dist', 'index.html'));
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Server is running on port ${PORT}`);
});
