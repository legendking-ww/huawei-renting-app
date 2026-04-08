const DAY_TIME = 24 * 60 * 60 *1000;
export interface IDataItem{
  data:string ;
  week:string;
}
export type IDataList =IDataItem [];

// 格式化时间戳为日期对象
function formatDate(time:number):IDataItem{
  const date = new Date(time);
  const year = date.getFullYear();
  const month = addZero(date.getMonth() + 1);
  const day = addZero(date.getDate());
  const week = date.getDay();
  return{
    data:`${year}-${month}-${day}`,
    week:getWeek( week)
  }
}
function getWeek(week: number):string{
  switch (week){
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



function addZero(val: number):string {
  return val < 10 ? '0' + val : val + '';
}

export function createDataList():IDataList{
  const nowTime = Date.now();

  return Array.from<number>({length:7}).map((item,index)=>{

    const result = formatDate(nowTime + DAY_TIME * index);
    if(index === 0){
      result.week = '今天';
    }
    return result;
  })

}
