# 有限域契约验证

- 实现提交 `c334ebbf11358d865738f680540dd39a2dbf9858`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为固件版本清单读取器，校验主次修订号非负并强制防回滚安全计数不低于硬件熔丝最低版本。
- [独立判据及枚举](model.k) 生成 45 个观察值，期望为真的有 18 个，为假的有 27 个。
- 输入边界为主次版本与安全计数器跨防回滚阈值共 36 组固件清单校验。
- 契约文件 SHA-256 为 `46652401431d63e942ffe6b065b8dde3251035310040027c2ec8b48792ae4b5a`。

## 结果

```text
states: 89 generated, 45 distinct, 0 left on queue, depth 2
actions (times enabled): Done=44 Evaluate=44
VERDICT: PASS
states: 91 generated, 46 distinct, 0 left on queue, depth 2
actions (times enabled): Done=45 Evaluate=45
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if sec_counter < min_fuse_counter {` 改为 `    if sec_counter <= min_fuse_counter {` 后，第 18 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
