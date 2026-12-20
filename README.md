# k-game-prefab

K1525 · 实体预制模板 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 实体预制体模板实例化器，校验非空组件掩码、实例数量与世界剩余实体预算，原子拒绝超额实例化。

## 架构与安装

根门面 [`game_prefab.k`](game_prefab.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import game_prefab;`：

```sh
k add kense-labs/k-game-prefab --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](game_prefab.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：组件掩码、请求实例数与剩余实体预算共 24 组预制体实例化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
