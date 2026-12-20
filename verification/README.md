# 有限域契约验证

- 实现提交 `bab6ecbc72ac22f3c08d6f03bcfe502f5d221a4f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 实体预制体模板实例化器，校验非空组件掩码、实例数量与世界剩余实体预算，原子拒绝超额实例化。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 1 个，为假的有 5 个。
- 输入边界为组件掩码、请求实例数与剩余实体预算共 24 组预制体实例化验证。
- 契约文件 SHA-256 为 `5cf0fdabbe4e69b69958d5493c8f7c63fd890ec3aaf6b799bc5b99c549a4b8ef`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if total_entities > req.available_slots {` 改为 `    if total_entities > req.available_slots + 10 {` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
