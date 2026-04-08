import { IRentRoomDetail } from '../model/RentRoomDetailData'
import { http } from '../utils/http/index'

// 获取房源详情数据
export const getRoomDetailApi = (id: string): Promise<IRentRoomDetail> => {
  return http.get<IRentRoomDetail>('/house/detail', { id })
}