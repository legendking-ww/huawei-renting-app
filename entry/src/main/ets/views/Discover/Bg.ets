import rvp from '../../responsive/responsive';

@Component
export default struct Bg {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0

  build() {
    Image($r('app.media.discover_bg'))
      .width('100%')
      .height(rvp(322 - 36) + this.windowTopHeight)
      .objectFit(ImageFit.Fill)
  }
}