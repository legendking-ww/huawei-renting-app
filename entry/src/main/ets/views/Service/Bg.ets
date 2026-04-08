import rvp from '../../responsive/responsive'

@Component
export default struct Bg {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0

  build() {
    Stack() {
      Image($r('app.media.service_bg'))
        .width('100%')
        .height(rvp(221 - 36) + this.windowTopHeight)
        .objectFit(ImageFit.Fill)
      Image($r('app.media.arrow_down_2'))
        .width(rvp(10))
        .height(rvp(3))
        .objectFit(ImageFit.Fill)
        .margin({ top: rvp(168) + this.windowTopHeight })
    }
  }
}