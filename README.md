# k-schema-cbind

K0393 · 头文件绑定生成 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

C ABI 头文件绑定确定性生成器 (typedef struct ...)，映射固定宽 C 类型 (int64_t/uint8_t/bool) 并拒绝 C 保留关键字冲突。

## 架构与安装

根门面 [`schema_cbind.k`](schema_cbind.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import schema_cbind;`：

```sh
k add kense-labs/k-schema-cbind --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](schema_cbind.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖合法结构体/字段名、C 保留关键字冲突 (int/struct/return) 与未知类型共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
