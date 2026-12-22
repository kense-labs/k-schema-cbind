# 有限域契约验证

- 实现提交 `7b37be6cacb3f58d216ad6dfed0679bfe37658ef`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为C ABI 头文件绑定确定性生成器 (typedef struct ...)，映射固定宽 C 类型 (int64_t/uint8_t/bool) 并拒绝 C 保留关键字冲突。
- [独立判据及枚举](model.k) 生成 26 个观察值，期望为真的有 5 个，为假的有 21 个。
- 输入边界为覆盖合法结构体/字段名、C 保留关键字冲突 (int/struct/return) 与未知类型共 32 组样本。
- 契约文件 SHA-256 为 `fcc4fedbb33fdb5b3fc2a19961762b4f8d871a632809367c41c7759349c544c3`。

## 结果

```text
states: 51 generated, 26 distinct, 0 left on queue, depth 2
actions (times enabled): Done=25 Evaluate=25
VERDICT: PASS
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if struct_name.len == 0 {
        return 3;
    }
    if schema_cbind_core::is_c_keyword(struct_name) {
        return 1;
    }
    var buf: u8[..255] = "";
    if !schema_cbind_core::append_checked(buf, "typedef struct {\n") { return 3; }` 改为 `    if struct_name.len == 0 {
        return 3;
    }
    if schema_cbind_core::is_c_keyword(struct_name) && false {
        return 1;
    }
    var buf: u8[..255] = "";
    if !schema_cbind_core::append_checked(buf, "typedef struct {\n") { return 3; }` 后，第 8 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
