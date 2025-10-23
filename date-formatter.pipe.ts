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

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 默认格式为 'YYYY-MM-DD HH:mm:ss'
    const defaultFormat = 'YYYY-MM-DD HH:mm:ss';
    format = format || defaultFormat;

    // 定义替换映射
    const replacements: { [key: string]: string } = {
      'YYYY': date.getFullYear().toString(),
      'MM': (date.getMonth() + 1).toString().padStart(2, '0'),
      'DD': date.getDate().toString().padStart(2, '0'),
      'HH': date.getHours().toString().padStart(2, '0'),
      'mm': date.getMinutes().toString().padStart(2, '0'),
      'ss': date.getSeconds().toString().padStart(2, '0'),
    };

    // 替换格式字符串中的标记
    let formattedDate = format;
    for (const [token, replacement] of Object.entries(replacements)) {
      formattedDate = formattedDate.replace(new RegExp(token, 'g'), replacement);
    }

    return formattedDate;
  }
}