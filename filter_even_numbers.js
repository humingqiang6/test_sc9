// JavaScript函数：过滤数组中的偶数
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// 将过滤后的偶数保存到随机命名的文件中
function saveEvenNumbersToFile(arr, prefix = 'even_numbers') {
    const evenNumbers = filterEvenNumbers(arr);
    
    // 生成随机文件名
    const randomId = Math.floor(Math.random() * 1000000);
    const fileName = `${prefix}_${randomId}.json`;
    
    // 将偶数数组转换为JSON格式
    const jsonData = JSON.stringify(evenNumbers, null, 2);
    
    // 使用Node.js的fs模块写入文件
    const fs = require('fs');
    fs.writeFileSync(fileName, jsonData);
    
    console.log(`偶数已保存到文件: ${fileName}`);
    console.log('过滤出的偶数:', evenNumbers);
    
    return fileName;
}

// 示例使用
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', numbers);

// 过滤偶数
const evenNumbers = filterEvenNumbers(numbers);
console.log('偶数:', evenNumbers);

// 保存到随机命名的文件
saveEvenNumbersToFile(numbers);