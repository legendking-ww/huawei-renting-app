// 定义一天的毫秒数常量
const DAY_TIME = 24 * 60 * 60 * 1000;

// 定义日期列表项接口，包括日期和星期信息
export interface IDataItem {
  date: string; // 日期字符串，格式为YYYY-MM-DD
  week: string; // 星期字符串，格式为星期X
}

// 定义日期列表接口，为数组类型
export type IDataList = IDataItem[]

/*格式化时间戳为日期对象
 @params time 时间戳
 @return 包含格式化后的日期和星期的 IDataItem 对象
 */
function formatDate(time: number): IDataItem {
  const date = new Date(time);
  const year = date.getFullYear();
  const month = addZero(date.getMonth() + 1);
  const day = addZero(date.getDate());
  const week = date.getDay();
  return {
    date: `${year}-${month}-${day}`,
    week: getWeek(week)
  }
}

/*
 * 将数字星期转换为中文显示
 * @params week 数字星期（0-6，0表示星期天）
 * @return 中文星期字符串
 */
function getWeek(week: number): string {
  switch (week) {
    case 0:
      return '星期日';
    case 1:
      return '星期一';
    case 2:
      return '星期二';
    case 3:
      return '星期三';
    case 4:
      return '星期四';
    case 5:
      return '星期五';
    case 6:
      return '星期六';
    default:
      return '';
  }
}

/**
 * 为月份数字补零，使其始终显示为两位数
 * @param val 输入的月份数字 (1-12)
 * @returns 补零后的月份字符串 ("01"-"12")
 */
function addZero(val: number): string {
  return val < 10 ? '0' + val : val + ''
}


/*
 * 创建未来7天的日期列表
 * @return 包含今天及未来6天的日期列表，共7个日期项
 * */
export function createDateList(): IDataList {
  // 获取当前时间的时间戳（毫秒）
  const nowTime = Date.now();

  // 创建一个长度为7的数组，用于存储日期项，并对每个元素进行处理
  return Array.from<number>({ length: 7 }).map((item, index) => {
    // 计算第index天的时间戳并格式化为日期对象
    // mowTime是今天，index * DAY_TIME 表示距离今天的天数偏移量
    const result = formatDate(nowTime + index * DAY_TIME);
    if (index === 0) {
      result.week = '今天';
    }
    // 返回格式化后的日期对象
    return result
  })
}
