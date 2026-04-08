import { IDiscoverData } from '../model/DiscoverData'
import { http } from '../utils/http/index'

// 获取服务页数据
export const getDiscoverDataApi = (): Promise<IDiscoverData> => {
  return http.get<IDiscoverData>('/discover/info')
}