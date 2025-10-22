# 日志解析脚本使用说明

## 概述
`log_parser.pl` 是一个Perl脚本，用于解析日志文件并统计其中的错误次数。该脚本会将统计结果保存到一个随机命名的.pl文件中。

## 功能
- 解析日志文件中的错误信息
- 统计不同类型的错误（error, exception, fail等）
- 将统计结果保存到随机命名的Perl脚本文件中
- 生成的脚本可以直接运行以显示统计结果

## 使用方法

```bash
perl log_parser.pl <日志文件路径> [输出目录]
```

例如：
```bash
perl log_parser.pl /path/to/your/logfile.log
```

## 输出
- 脚本会生成一个随机命名的.pl文件（如 `abc12def.pl`）
- 生成的文件包含错误统计结果
- 可以直接运行生成的文件来查看统计结果

## 示例
```bash
# 解析日志文件
perl log_parser.pl sample.log

# 运行生成的统计文件
perl 随机生成的文件名.pl
```

## 特点
- 随机命名输出文件，避免覆盖现有文件
- 支持多种错误模式匹配（error, Error, ERROR, exception等）
- 输出格式化的Perl脚本，便于后续处理