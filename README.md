# k-source-lint

K0914 · 静态规则框架 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

静态规则检查框架，评估行长超限、深度嵌套与未用变量诊断，在 deny_warnings 模式下警告自动升级为阻断错误。

## 架构与安装

根门面 [`source_lint.k`](source_lint.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import source_lint;`：

```sh
k add kense-labs/k-source-lint --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](source_lint.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：行宽、嵌套深度、未用变量数与严格模式共 32 组静态检查判定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
