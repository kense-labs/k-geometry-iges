# 有限域契约验证

- 实现提交 `9d3226981f17aaf304cd6530738e209c0bf66f55`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为IGES 曲面文件交换解析，验证 S/G/D/P/T 分段顺序、识别 128 (有理 B 样条曲面) 与 144 (裁剪曲面) 实体并拒绝非法类型或断尾。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 3 个，为假的有 13 个。
- 输入边界为合法曲面类型、缺失分段与不支持实体类型共 16 组 IGES 验证。
- 契约文件 SHA-256 为 `73b9440864ec89286747884e2a35465ab7de99fb4b3c151236947e8057d40633`。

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

在临时副本把 `    if !has_g || !has_d || !has_p || !has_t {` 改为 `    if !has_g || !has_d || !has_p {` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
