# k-ipc-binder

K1109 · 移动系统消息接口 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

移动系统 Binder 事务接口模型，强制 Parcel 大小上限与事务码范围，对端死亡时返回 DEAD_OBJECT。

## 架构与安装

根门面 [`ipc_binder.k`](ipc_binder.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ipc_binder;`：

```sh
k add kense-labs/k-ipc-binder --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ipc_binder.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：对端存活标志、事务码与 Parcel 字节数共 36 组事务分发验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
