# bom-cpl-lint

用 MoonBit 在本地核对印制电路板装配清单中的元件位号。项目处于立项阶段，目前只验证两组位号之间的比对规则。

同一个电容在物料清单（BOM）里写成 `C1`，在贴片坐标表（CPL）里却写成 `c1`。直接把两边都转成大写会掩盖差异，只取集合差又会让人以为是两个缺件。这里先精确匹配，仅在剩下的两个位号能一一对应时提示检查大小写。人工确认后再修改原表。

[嘉立创的文件准备说明](https://jlcpcb.com/help/article/advice-for-bom-and-cpl-files-preparation)列出了位号一致性和大小写要求。实际下单仍需按生产商规范核对贴装方向、坐标及其他工艺信息。

## 运行最小示例

安装 [MoonBit 工具链](https://www.moonbitlang.com/download/)。从仓库根目录运行以下命令，无需安装第三方包。

```sh
moon check
moon test
moon run cmd/demo
```

[示例](cmd/demo/main.mbt)只使用下面两组虚构数据，不读写用户文件。

| 表 | 位号 |
| --- | --- |
| BOM | R1, R2, R2, C1, J1 |
| CPL | R1, R2, c1, D3 |

预期输出

```text
duplicate in BOM: R2
check case: BOM C1, CPL c1
BOM only: J1
CPL only: D3
```

这里的 `BOM only` 和 `CPL only` 都是待复核的差异。例如，某个元件可能是有意不贴装。工具不自动更正，也不据此判断板子能否生产。

## 当前边界

[核心函数](designators.mbt)接收已拆分的非空 ASCII 位号数组，按输入顺序报告差异。重复三次也只报一次重复。多种拼写无法唯一配对时保留各自的单侧记录，`R01` 与 `R1` 也分别保留。[五组测试](designators_test.mbt)覆盖乱序、空输入、重复、缺项、大小写歧义和前导零。

当前使用数组查找，适合演示规则。尚未提供 CSV 导入、整板性能保证、坐标校验或生产用命令行。

## 后续计划

1. 定义两种逗号分隔值（CSV）样表及支持的字段，处理一行多个位号和带引号的单元格，保留原始行号。
2. 建立位号索引，以可复用的 MoonBit 库提供结构化结果。对拼写歧义和明确不贴装的元件分开处理。
3. 提供离线命令行、退出码、可复现的样例和持续集成检查。用同一组板件演示发现问题、手工纠正和重新核对。

## 创作与许可

本阶段使用 AI 生成并检查原型代码、合成用例及文档。示例和测试不涉及实际客户资料。项目采用 [MIT 许可](LICENSE)。

*An early MoonBit prototype that reconciles PCB reference designators offline. Only the synthetic, pre-split examples are supported at this stage.*
