# 有限域契约验证

- 实现提交 `05831ec9013c5358b124d3a2ad0b36fad6ca80c2`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为移动系统 Binder 事务接口模型，强制 Parcel 大小上限与事务码范围，对端死亡时返回 DEAD_OBJECT。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 3 个，为假的有 27 个。
- 输入边界为对端存活标志、事务码与 Parcel 字节数共 36 组事务分发验证。
- 契约文件 SHA-256 为 `0d777b695ffddc96311cea231cddb9693c64a056d6b177a6695a242d6ea3564e`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if parcel_bytes < 0 || parcel_bytes > b.max_parcel {` 改为 `    if parcel_bytes < 0 || parcel_bytes >= b.max_parcel {` 后，第 23 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
