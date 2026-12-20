# 有限域契约验证

- 实现提交 `de2679f14544896a2ddcef50a20bea47207e8c48`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为跨页脚注自动编号引擎，支持全书连续编号与按页重置编号模式，强制脚注所在页码单调非递减。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 10 个，为假的有 6 个。
- 输入边界为连续/按页重置模式与跨页页码序列共 16 组脚注编号验证。
- 契约文件 SHA-256 为 `1d97714419e29bd714580a691f31d5ab1c8bc422227419d68135ca4de6fb2846`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if per_page && pages[i] != prev_page { cur = 1; }` 改为 `        if false { cur = 1; }` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
