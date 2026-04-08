import { IBookInfo, IBookRentRoomList } from '../model/BookRentRoomList'
import { http } from '../utils/http/index'

// 预约看房
export const bookRentRoomApi = (bookInfo: IBookInfo): Promise<null> => {
  // return http.post<null>('/auth/house/reservation', { bookInfo })
  return http.post<null>('/auth/house/reservation', bookInfo)
}

// 获取预约租房列表
export const getBookRentRoomListApi = (): Promise<IBookRentRoomList> => {
  return http.get<IBookRentRoomList>('/auth/house/history');
}

