import { IUserInfo } from '../model/UserData'
import { http } from '../utils/http/index'

interface IResponse {
  "token": string
}

// 发送短信验证码
export const sendSMSCodeApi = (phone: string): Promise<string> => {
  return http.post<string>('/sendSMSCode', { phone })
}

// 登录
export const loginApi = (phone: string, code: string): Promise<IResponse> => {
  return http.post<IResponse>('/login', { phone, code })
}

// 获取用户信息
export const getUserInfoApi = (): Promise<IUserInfo> => {
  return http.get<IUserInfo>('/auth/user/userInfo')
}
