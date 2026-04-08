/**
 * 获取当前月份及前后共6个月份的日历数据
 * @returns 包含6个月份字符串的数组，格式为 "MM"
 */
export default function getCalendar() {
  const date = new Date();
  // 获取当前月份 (注意：getMonth() 返回值从0开始，所以需要+1)
  const currentMonth = date.getMonth() + 1;

  // 构造包含当前月份前后共6个月的数组：
  // 前两个月、上一个月、当前月、下一个月、后两个月、后三个月
  return [
    calcLastMonth(currentMonth, 2), // 前两个月
    calcLastMonth(currentMonth, 1), // 上一个月
    currentMonth, // 当前月
    calcNextMonth(currentMonth, 1), // 下一个月
    calcNextMonth(currentMonth, 2), // 后两个月
    calcNextMonth(currentMonth, 3),   // 后三个月
  ].map(val => addZero(val)) // 所有月份补零格式化
}

/**
 * 计算指定月份之前的某个月份
 * @param currentMonth 当前月份 (1-12)
 * @param num 需要回退的月份数量
 * @returns 计算后的月份 (1-12)
 */
function calcLastMonth(currentMonth: number, num: number) {
  // 假设当前是1月，1 - 1 = 0 希望得到 12 月
  const val = currentMonth - num
  // 如果计算结果小于1，则需要跨年处理（如1月的前一个月是去年的12月）
  return val < 1 ? 12 + val : val;
}

/**
 * 计算指定月份之后的某个月份
 * @param currentMonth 当前月份 (1-12)
 * @param num 需要前进的月份数量
 * @returns 计算后的月份 (1-12)
 */
function calcNextMonth(currentMonth: number, num: number) {
  // 假设当前是12月，12 + 1 = 13 希望得到 1 月
  const val = currentMonth + num
  // 如果计算结果大于12，则需要跨年处理（如12月的下一个月是明年的1月）
  return val > 12 ? val - 12 : val;
}

/**
 * 为月份数字补零，使其始终显示为两位数
 * @param val 输入的月份数字 (1-12)
 * @returns 补零后的月份字符串 ("01"-"12")
 */
function addZero(val: number): string {
  return val < 10 ? '0' + val : val + ''
}
