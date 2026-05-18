# HyperLPR Docker 部署

基于 Docker 的 HyperLPR 车牌识别服务，使用 `lpr3 rest` 内置 REST API。

## 方式一：镜像仓库拉取（推荐）

```bash
# 替换 <registry> 为实际镜像地址
docker pull <registry>/hyperlpr-hyperlpr:latest
docker compose up -d
```

## 方式二：本地构建

```bash
git clone https://github.com/mixin-ai/hyperLPR-docker.git
cd hyperLPR-docker
docker compose up -d --build
```

## 配置

服务默认监听 `http://0.0.0.0:8715`。

如需修改映射端口，编辑 `docker-compose.yml` 中的 `ports`：
```yaml
ports:
  - "自定义端口:8715"
```

## 调用接口

**车牌识别：**

```bash
curl -X POST http://localhost:8715/rec \
  -F "file=@/path/to/license_plate.jpg"
```

返回示例：
```json
{"result": ["皖A12345"]}
```
