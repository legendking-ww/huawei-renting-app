import { PADDING } from '../../constants/size'
import rvp from '../../responsive/responsive'

@Component
export default struct NavBar {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  @Prop fontColor: string

  build() {
    Row() {
      Row({ space: rvp(6) }) {
        // Text('请选择地址').fontSize(rvp(16)).fontColor($r('app.color.white'))
        Text('请选择地址').fontSize(rvp(16)).fontColor(this.fontColor)
        Image($r('app.media.arrow_down')).imageStyles(6, 6).fillColor(this.fontColor)
      }

      Row({ space: rvp(28) }) {
        Column({ space: rvp(1) }) {
          // Image($r('app.media.message')).imageStyles(20, 20).fillColor($r('app.color.white'))
          // Text('消息').fontSize(rvp(12)).fontColor($r('app.color.white'))
          Image($r('app.media.message')).imageStyles(20, 20).fillColor(this.fontColor)
          Text('消息').fontSize(rvp(12)).fontColor(this.fontColor)
        }

        Column({ space: rvp(1) }) {
          // Image($r('app.media.customer')).imageStyles(20, 20).fillColor($r('app.color.white'))
          // Text('客服').fontSize(rvp(12)).fontColor($r('app.color.white'))
          Image($r('app.media.customer')).imageStyles(20, 20).fillColor(this.fontColor)
          Text('客服').fontSize(rvp(12)).fontColor(this.fontColor)
        }

      }
    }
    .height(rvp(44))
    .width('100%')
    .justifyContent(FlexAlign.SpaceBetween)
    .padding({ left: rvp(PADDING), right: rvp(PADDING) })

    // .margin({ top: this.windowTopHeight }) // 在导航栏顶部添加一个距离，避免被状态栏遮挡
  }
}

@Extend(Image)
function imageStyles(width: number, height: number) {
  .width(rvp(width))
  .height(rvp(height))
}