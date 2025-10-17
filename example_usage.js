const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// 示例1: 使用默认输出目录
console.log('=== 示例 1: 使用默认输出目录 ===');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath1 = filterAndSaveEvenNumbers(numbers1);
console.log(`文件已保存至: ${filePath1}\n`);

// 示例2: 指定输出目录
console.log('=== 示例 2: 指定输出目录 ===');
const numbers2 = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 25, 30, 35, 40];
const filePath2 = filterAndSaveEvenNumbers(numbers2, './output');
console.log(`文件已保存至: ${filePath2}\n`);

// 示例3: 包含负数的数组
console.log('=== 示例 3: 包含负数的数组 ===');
const numbers3 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const filePath3 = filterAndSaveEvenNumbers(numbers3);
console.log(`文件已保存至: ${filePath3}\n`);

// 示例4: 空数组
console.log('=== 示例 4: 空数组 ===');
const numbers4 = [];
const filePath4 = filterAndSaveEvenNumbers(numbers4);
console.log(`文件已保存至: ${filePath4}\n`);

// 示例5: 无偶数的数组
console.log('=== 示例 5: 无偶数的数组 ===');
const numbers5 = [1, 3, 5, 7, 9];
const filePath5 = filterAndSaveEvenNumbers(numbers5);
console.log(`文件已保存至: ${filePath5}\n`);