import { IUserInfo } from '../../model/UserData'
import Avatar from '../../components/Avatar'
import showToast from '../../utils/showToast'
import NavBar from '../../components/NavBar'
import { window } from '@kit.ArkUI'
import rvp from '../../responsive/responsive'

@Entry
@Component
struct UserDetail {
  @StorageProp('userInfo') userInfo: IUserInfo = {
    "id": 0,
    "nickname": '',
    "avatar": ''
  }
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  // 设置 window 状态栏颜色
  setWindowStatusColor = async (color: string) => {
    const windowClass = await window.getLastWindow(getContext())
    windowClass.setWindowSystemBarProperties({
      statusBarContentColor: color
    })
  }
  // async/await 方式 - 现代化的异步处理方法

  // 退出登录逻辑：清除存储并强制跳转首页
  handleLogout = () => {
    // 1. 清除全局存储的token和用户信息
    AppStorage.delete('token')
    AppStorage.delete('userInfo')
    showToast('已退出登录')
    this.getUIContext().getRouter().back()
  }

  aboutToAppear(): void {
    this.setWindowStatusColor("#000000")
  }

  build() {
    Column() {
      // 导航栏
      NavBar({ title: '个人信息' }).padding({
        top: this.windowTopHeight,
        left: rvp(16),
        right: rvp(16)
      })

      // 个人信息展示区域
      Column({ space: rvp(30) }) {
        // 头像和昵称
        Column({ space: rvp(16) }) {
          Avatar({
            src: this.userInfo.avatar,
            avatarSize: rvp(80)
          })

          Text(this.userInfo.nickname || '未设置昵称')
            .fontSize(rvp(18))
            .fontWeight(500)
        }

        // 用户ID展示
        if (this.userInfo.id) {
          Row() {
            Text('用户ID:')
              .fontSize(rvp(14))
              .fontColor('#666666')
            Text(this.userInfo.id.toString())
              .fontSize(rvp(14))
              .fontColor('#333333')
          }
        }

        // 退出登录按钮
        Button('退出登录')
          .fontSize(rvp(16))
          .width('80%')
          .height(rvp(48))
          .backgroundColor('#FF4D4F')
          .fontColor('#FFFFFF')
          .margin({ top: rvp(50) })
          .onClick(this.handleLogout)
      }
      .padding({ top: rvp(50) })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
