# 头文件绑定生成接口草案

建议导入名为 `schema_cbind`。以下为讨论用伪签名，未承诺 K ABI。

```text
bind_header(struct_name, fields, out) -> i64
bind_typedef(alias_name, k_type, out) -> i64
bind_forward_decl(struct_name, out) -> i64
is_c_keyword(name) -> bool
map_c_type(k_type) -> const u8[:]
cbind_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 契约定义及目标配置，首个夹具使用「为头文件绑定生成构造最小有效契约定义及目标配置，调用 bind_header。对照组覆盖嵌套引用和可选字段」 |
| 成功 | 返回类型模型或生成文件，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。未解析引用需报告来源 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
