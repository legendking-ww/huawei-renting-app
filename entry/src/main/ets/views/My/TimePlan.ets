import { BORDER_RADIUS } from '../../constants/size';
import rvp from '../../responsive/responsive';

@Component
export default struct TimePlan {
  build() {
    Column({ space: rvp(11) }) {
      Row() {
        Text("小谷粒时光计划")
          .fontSize(rvp(16))
          .fontColor('#2C5B37')
          .fontWeight(700)
        Image($r('app.media.arrow_right'))
          .width(rvp(6))
          .height(rvp(12))
          .fillColor('#2C5B37')
          .objectFit(ImageFit.Fill)
      }.width('100%').justifyContent(FlexAlign.SpaceBetween)

      Text('签约后可解锁会员权益')
        .fontColor('#2C5B37')
        .fontSize(rvp(12))

    }
    .width('100%')
    .height(rvp(80))
    .margin(rvp(15))
    .borderRadius(rvp(BORDER_RADIUS))
    .padding({
      left: rvp(22),
      right: rvp(20),
      top: rvp(18),
      bottom: rvp(18)
    })
    .alignItems(HorizontalAlign.Start)
    .linearGradient({
      angle: 116,
      colors: [['#FFF1CD', 0], ['#FFEBB5', 1]]
    })
  }
}