import {
  ICityList,
  IDistrictList,
  IProvinceList,
  ISearchRoomListParams,
  ISearchRoomListResponse
} from '../model/RentRoomListData'
import { http } from '../utils/http/index'

// 获取房源推荐数据
export const searchRoomListApi = (params: ISearchRoomListParams): Promise<ISearchRoomListResponse> => {
  return http.get<ISearchRoomListResponse>('/house/search', params)
}

// 获取省列表数据
export const getProvinceListApi = (): Promise<IProvinceList> => {
  return http.get<IProvinceList>('/province')
}

// 获取城市列表数据
export const getCityListApi = (provinceCode: string): Promise<ICityList> => {
  return http.get<ICityList>('/city', { provinceCode })
}

// 获取区县数据
export const getDistrictListApi = (cityCode: string): Promise<IDistrictList> => {
  return http.get<IDistrictList>('/area', { cityCode })
}