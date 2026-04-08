import rvp from '../../responsive/responsive';

@Component
export default struct NavBar {
  build() {
    Row() {
      Text('家庭服务')
        .fontSize(rvp(18))
        .fontWeight(700)
        .fontColor($r('app.color.black'))
      Image($r('app.media.avatar'))
        .width(rvp(30))
        .height(rvp(30))
        .objectFit(ImageFit.Contain)
    }
    .width('100%')
    .height(rvp(44))
    .justifyContent(FlexAlign.SpaceBetween)
    .padding({ left: rvp(18), right: rvp(18) })
  }
}