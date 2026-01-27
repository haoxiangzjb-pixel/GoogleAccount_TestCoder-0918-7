const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} numbers - 要处理的数字数组
 * @returns {Promise<string>} 返回保存文件的路径
 */
function filterEvensAndSave(numbers) {
  return new Promise((resolve, reject) => {
    // 过滤出偶数
    const evenNumbers = numbers.filter(num => num % 2 === 0);
    
    if (evenNumbers.length === 0) {
      reject(new Error('没有找到偶数'));
      return;
    }
    
    // 生成随机文件名（使用时间戳和随机数）
    const randomFileName = `evens_${Date.now()}_${Math.random().toString(36).substring(7)}.txt`;
    const filePath = path.join(__dirname, randomFileName);
    
    // 将结果写入文件
    fs.writeFile(filePath, JSON.stringify(evenNumbers, null, 2), (err) => {
      if (err) {
        reject(err);
        return;
      }
      
      console.log(`成功保存偶数到文件: ${randomFileName}`);
      console.log(`文件内容: ${JSON.stringify(evenNumbers)}`);
      resolve(filePath);
    });
  });
}

// 使用示例
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

filterEvensAndSave(numbers)
  .then(filePath => {
    console.log(`文件已保存到: ${filePath}`);
  })
  .catch(error => {
    console.error('错误:', error.message);
  });

module.exports = filterEvensAndSave;