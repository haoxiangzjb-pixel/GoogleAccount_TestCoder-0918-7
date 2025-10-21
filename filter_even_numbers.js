// JavaScript函数：过滤数组中的偶数并保存到随机命名的文件中
const fs = require('fs');
const path = require('path');

function filterEvenNumbers(arr) {
    // 过滤出偶数
    const evenNumbers = arr.filter(num => num % 2 === 0);
    return evenNumbers;
}

function saveToRandomFile(data) {
    // 生成随机文件名
    const randomFileName = `output_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
    const filePath = path.join(__dirname, randomFileName);
    
    // 将数据写入文件
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2));
    
    console.log(`数据已保存到文件: ${filePath}`);
    return filePath;
}

// 主函数：接收数组，过滤偶数，并保存到随机命名的文件
function filterAndSave(arr) {
    const evenNumbers = filterEvenNumbers(arr);
    const filePath = saveToRandomFile(evenNumbers);
    return { evenNumbers, filePath };
}

// 示例使用
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const result = filterAndSave(testArray);

console.log('原数组:', testArray);
console.log('偶数:', result.evenNumbers);

module.exports = { filterEvenNumbers, filterAndSave };