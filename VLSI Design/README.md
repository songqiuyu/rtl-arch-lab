## 来自林兹大学的数字IC课程，VLSI Design Course

[AI翻译中文版课程文档pdf：vlsi_zh.pd](./vlsi_zh.pdf)
[课程连接：https://iic-jku.github.io/vlsi-design/] (https://iic-jku.github.io/vlsi-design/)
[github连接：https://github.com/iic-jku/vlsi-design](https://github.com/iic-jku/vlsi-design)


### 工程指令速查

Verilator是一个开源的Verilog / SystemVerilog工具，主要用于做代码检查（lint）和RTL仿真。
```shell
verilator --lint-only -Wall <sv文件>
```

Yosys 是一个开源的逻辑综合工具。将Verilog / SystemVerilog RTL 转换成网表（netlist），也就是有哪些硬件单元，以及它们之间怎么连线。
```shell
yosys -p "read_verilog -sv <sv文件>; synth -top <top模块名>; stat"
```



