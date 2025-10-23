import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {
  transform(value: any, format?: string): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    
    // 检查是否为有效日期
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 默认格式
    if (!format) {
      format = 'yyyy-MM-dd';
    }

    // 格式化日期
    const year = date.getFullYear();
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const day = date.getDate().toString().padStart(2, '0');
    const hours = date.getHours().toString().padStart(2, '0');
    const minutes = date.getMinutes().toString().padStart(2, '0');
    const seconds = date.getSeconds().toString().padStart(2, '0');

    // 根据格式参数返回相应格式的日期字符串
    switch (format) {
      case 'yyyy-MM-dd':
        return `${year}-${month}-${day}`;
      case 'dd/MM/yyyy':
        return `${day}/${month}/${year}`;
      case 'MM/dd/yyyy':
        return `${month}/${day}/${year}`;
      case 'yyyy年MM月dd日':
        return `${year}年${month}月${day}日`;
      case 'yyyy-MM-dd HH:mm':
        return `${year}-${month}-${day} ${hours}:${minutes}`;
      case 'yyyy-MM-dd HH:mm:ss':
        return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
      case 'dd/MM/yyyy HH:mm':
        return `${day}/${month}/${year} ${hours}:${minutes}`;
      case 'MM/dd/yyyy HH:mm':
        return `${month}/${day}/${year} ${hours}:${minutes}`;
      default:
        return date.toLocaleString();
    }
  }
}