# 有限域契约验证

- 实现提交 `a47a790d56a41f6215210bac3c82df7a93a076e8`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为行级差异计算引擎，基于最长公共子序列（LCS）动态规划计算两版本行序列的相同行、新增行与删除行数量。
- [独立判据及枚举](model.k) 生成 17 个观察值，期望为真的有 9 个，为假的有 8 个。
- 输入边界为长度 0..3 行 ID 序列组合共 32 组行级差异比对。
- 契约文件 SHA-256 为 `e055cafbdd57c76897ab9e4e05ecb44ceae1a4e6a7df86bc2a2083ca272f1c87`。

## 结果

```text
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if a[i] == b[j] {` 改为 `            if a[i] != b[j] {` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
