import { getUserInfoApi } from '../../api/user';
import Avatar from '../../components/Avatar';
import { IUserInfo } from '../../model/UserData';
import rvp from '../../responsive/responsive';

@Component
export default struct UserInfo {
  @StorageProp('token') token: string = ''
  @StorageProp('userInfo') userInfo: IUserInfo = {
    "id": 0,
    "nickname": '',
    "avatar": ''
  }
  @Prop avatarSrc: string = ''
  getUserInfo = async () => {
    const userInfo = await getUserInfoApi()
    AppStorage.setOrCreate('userInfo', userInfo)
  }

  aboutToAppear(): void {
    if (this.userInfo.nickname || !this.token) {
      return
    }
    this.getUserInfo()
  }

  goLoginPhone = () => {
    if (this.userInfo.nickname) {
      // 已登录
      this.getUIContext().getRouter().pushUrl({ url: 'pages/Login/UserDetail' })
    } else {
      // 未登录
      this.getUIContext().getRouter().pushUrl({ url: 'pages/Login/LoginPhone' })
    }

  }

  build() {
    Row({ space: rvp(10) }) {
      // Avatar({ src: this.avatarSrc, avatarSize: rvp(60) }).onClick(this.goLoginPhone)
      Avatar({ src: this.userInfo.avatar || this.avatarSrc, avatarSize: rvp(60) }).onClick(this.goLoginPhone)
      Column({ space: rvp(4) }) {
        // Text('Hi，小谷粒').fontSize(rvp(16)).fontColor($r('app.color.white')).fontWeight(700)
        // Text('谷粒点15').fontSize(rvp(12)).fontColor($r('app.color.white'))
        Text(this.userInfo.nickname || '登录/注册').fontSize(rvp(16)).fontColor($r('app.color.white')).fontWeight(700)
        Text(this.userInfo.nickname ? '谷粒点15' : '').fontSize(rvp(12)).fontColor($r('app.color.white'))
      }.alignItems(HorizontalAlign.Start).onClick(this.goLoginPhone)
    }.margin({ top: rvp(11) }).width('100%')
  }
}