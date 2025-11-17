# C++ 模板交换函数与文件保存程序

这个程序演示了如何使用C++模板函数交换两个变量的值，并将结果保存到随机命名的文件中。

## 功能特点

- **模板函数**：`swapValues<T>()` 函数可以交换任意类型的两个变量
- **随机文件名生成**：使用 `generateRandomFilename()` 函数生成唯一的随机文件名
- **文件保存**：将交换后的值保存到文件中
- **多类型支持**：支持整数、浮点数、字符串等多种数据类型

## 程序结构

- `swapValues<T>()` - 模板函数，用于交换两个变量的值
- `generateRandomFilename()` - 生成随机文件名
- `saveSwapResult<T>()` - 交换值并保存到文件
- `saveCurrentValues<T>()` - 仅保存当前值（不交换）

## 使用示例

程序演示了对整数、双精度浮点数和字符串的交换操作，每种类型的结果都保存在随机命名的文件中。

## 文件说明

- `swap_and_save.cpp` - 源代码文件
- 随机命名的 `.txt` 文件 - 存储交换结果

## 编译与运行

```bash
g++ -std=c++11 -o swap_and_save swap_and_save.cpp
./swap_and_save
```