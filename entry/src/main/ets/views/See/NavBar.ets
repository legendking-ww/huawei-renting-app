import { PADDING } from '../../constants/size'
import rvp from '../../responsive/responsive'

@Component
export default struct NavBar {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0

  build() {
    Row() {
      Row({ space: rvp(6) }) {
        Image($r('app.media.bag')).imageStyles(16, 16)
        Text('填写通勤地址').fontSize(rvp(12)).fontColor($r('app.color.black'))
      }

      Row({ space: rvp(28) }) {
        Column({ space: rvp(1) }) {
          Image($r('app.media.message')).imageStyles(20, 20).fillColor($r('app.color.black'))
          Text('消息').fontSize(rvp(10)).fontColor($r('app.color.black'))
        }

        Column({ space: rvp(1) }) {
          Image($r('app.media.journey')).imageStyles(20, 20).fillColor($r('app.color.black'))
          Text('行程').fontSize(rvp(10)).fontColor($r('app.color.black'))
        }

      }
    }
    .height(rvp(44))
    .width('100%')
    .justifyContent(FlexAlign.SpaceBetween)
    .padding({ left: rvp(PADDING), right: rvp(PADDING) })
    .margin({ top: this.windowTopHeight }) // 在导航栏顶部添加一个距离，避免被状态栏遮挡
  }
}

@Extend(Image)
function imageStyles(width: number, height: number) {
  .width(rvp(width))
  .height(rvp(height))
}