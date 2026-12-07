## 来自林兹大学的数字IC课程，VLSI Design Course

[AI翻译中文版课程文档pdf：vlsi_zh.pd](./vlsi_zh.pdf)
[课程连接：https://iic-jku.github.io/vlsi-design/] (https://iic-jku.github.io/vlsi-design/)
[github连接：https://github.com/iic-jku/vlsi-design](https://github.com/iic-jku/vlsi-design)


### 工程指令速查

verilator进行lint
```shell
verilator --lint-only -Wall <sv文件>
```

yosys进行逻辑综合
```shell
yosys -p "read_verilog -sv <sv文件>; synth -top <top模块名>; stat"
```



