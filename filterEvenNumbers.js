const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory='/workspace'] - 保存文件的目录路径
 * @returns {string} - 返回生成的文件路径
 */
function filterEvenNumbersAndSave(array, directory = '/workspace') {
    // 验证输入参数
    if (!Array.isArray(array)) {
        throw new Error('第一个参数必须是数组');
    }
    
    // 确保目录存在
    if (!fs.existsSync(directory)) {
        fs.mkdirSync(directory, { recursive: true });
    }
    
    // 过滤偶数（只处理数字类型的元素）
    const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);
    
    // 生成随机文件名
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
    const filePath = path.join(directory, randomFileName);
    
    // 将偶数数组保存为JSON格式
    const dataToSave = {
        originalArray: array,
        evenNumbers: evenNumbers,
        count: evenNumbers.length,
        timestamp: new Date().toISOString()
    };
    
    fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
    
    console.log(`偶数过滤完成，结果已保存到: ${filePath}`);
    return filePath;
}

// 示例用法
try {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
    const savedFilePath = filterEvenNumbersAndSave(testArray);
    console.log(`处理完成，文件路径: ${savedFilePath}`);
} catch (error) {
    console.error('发生错误:', error.message);
}

module.exports = { filterEvenNumbersAndSave };