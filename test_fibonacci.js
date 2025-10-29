const fs = require('fs');
const code = fs.readFileSync('/workspace/fibonacci_509ec6d319ae7c02.js', 'utf8');
eval(code);
fibonacciSequence(10);