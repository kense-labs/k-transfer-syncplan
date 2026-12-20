# k-transfer-syncplan

K0518 · 双向同步计划 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

三方基准双向同步计划器：比较 (base, local, remote) 内容摘要，精确判定无操作、推送、拉取与双向冲突。

## 架构与安装

根门面 [`transfer_syncplan.k`](transfer_syncplan.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import transfer_syncplan;`：

```sh
k add kense-labs/k-transfer-syncplan --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](transfer_syncplan.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：基准/本地/远端三方摘要（含 0 表示缺失/删除）的全组合分类与冲突阻断。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
