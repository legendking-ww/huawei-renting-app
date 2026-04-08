import { IServiceData } from '../model/ServiceData'
import { http } from '../utils/http/index'

// 获取服务页数据
export const getServiceDataApi = (): Promise<IServiceData> => {
  return http.get<IServiceData>('/service/info')
}