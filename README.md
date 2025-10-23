# 偶数过滤器

这个JavaScript函数可以过滤数组中的偶数，并将结果保存到一个随机命名的文件中。

## 功能特点

- 过滤输入数组中的所有偶数
- 生成随机命名的JSON文件保存结果
- 包含原始数组、过滤后的偶数数组和统计信息
- 包含时间戳记录处理时间
- 错误处理和输入验证

## 使用方法

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterEvenNumbersAndSave(numbers);

// 也可以指定保存目录
const filePath = filterEvenNumbersAndSave(numbers, '/path/to/directory');
```

## 输出格式

生成的JSON文件包含以下字段：

- `originalArray`: 原始输入数组
- `evenNumbers`: 过滤后的偶数数组
- `count`: 偶数的数量
- `timestamp`: 处理时间戳

## 文件命名

文件名格式为：`even_numbers_[时间戳]_[随机数].json`

例如：`even_numbers_1761235841477_4003.json`