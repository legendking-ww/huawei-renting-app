import { IHomeData, IRoomRecommendList } from "../model/HomeData"
import { http } from "../utils/http/index"

// 获取首页数据
export const getHomeDataApi =():Promise<IHomeData> => {
  return http.get<IHomeData>('/home/info')
}
// 获取首页周边房源数据
export const getRoomRecommendDataApi =():Promise<IRoomRecommendList> => {
  return http.get<IRoomRecommendList>('/house/nearbyHouses')
}