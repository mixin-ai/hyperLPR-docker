# HyperLPR Docker 部署

基于 Docker 的 HyperLPR 车牌识别服务，使用 `lpr3 rest` 内置 REST API。

## 文件说明

| 文件 | 适用平台 |
|------|----------|
| `hyperlpr-hyperlpr-amd64.tar` | Intel/AMD x86_64 |
| `hyperlpr-hyperlpr-arm64.tar` | ARM64 (M1/M2 Mac, AWS Graviton) |

## 部署步骤

### 1. 导入镜像

```bash
# x86_64 服务器
docker load -i hyperlpr-hyperlpr-amd64.tar

# ARM64 服务器
docker load -i hyperlpr-hyperlpr-arm64.tar
```

### 2. 启动服务

```bash
docker compose up -d
```

服务默认监听 `http://0.0.0.0:8715`。

如需修改映射端口，编辑 `docker-compose.yml` 中的 `ports`：
```yaml
ports:
  - "自定义端口:8715"
```

### 3. 调用接口

**车牌识别：**

```bash
# 传入本地图片路径，返回识别结果 JSON
curl -X POST http://localhost:8715/rec \
  -F "file=@/path/to/license_plate.jpg"
```

返回示例：
```json
{"result": ["皖A12345"]}
```
