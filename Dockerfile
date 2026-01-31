# 使用 Node.js 作为基础镜像
FROM node:20-slim

# 设置工作目录
WORKDIR /app

# 复制 package.json 和 package-lock.json（如果存在）
COPY package*.json ./

# 安装依赖
RUN npm install

# 复制所有源代码
COPY . .

# 构建应用
RUN npm run build

# 安装 serve 来服务静态文件
RUN npm install -g serve

# 暴露端口（PORT 环境变量会在运行时设置）
EXPOSE 8000

# 使用 shell 形式启动服务器，确保 PORT 环境变量正确展开
CMD sh -c "serve -s dist -l ${PORT:-8000}"
