# 有限域契约验证

- 实现提交 `087a06661b9dd29810800f87cefbfb132bbcb646`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 网格顶点与索引缓冲校验器，验证顶点步长、索引三角形倍数(3 的倍数)及最大索引不越界顶点数，计算总显存占用。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 2 个，为假的有 10 个。
- 输入边界为顶点数、索引数(3 的倍数/非倍数)、最大索引边界与索引位宽共 24 组网格验证。
- 契约文件 SHA-256 为 `98b8a95d0f5e20c01683e16c411bd4242396ee30698159833151c9acf748e5c5`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.max_index < 0 || req.max_index >= req.vertex_count {` 改为 `    if req.max_index < 0 || req.max_index > req.vertex_count {` 后，第 10 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
