import { PADDING, SHADOW_RADIUS } from '../../constants/size';
import rvp from '../../responsive/responsive';

@Component
export default struct FindRoom {
  build() {
    Column() {
      Image($r('app.media.find_room')).width(rvp(60)).height(rvp(23)).margin({ left: rvp(4) }) // 4+16 =20的左边距
      Text('发现你想要的房子').margin({ left: rvp(4), top: rvp(20) }).fontSize(rvp(12)).fontWeight(500)
      Column() {
        Image($r('app.media.blank')).width(rvp(234)).height(rvp(221)).objectFit(ImageFit.Fill)
          .alignSelf(ItemAlign.Center)
        Text('暂无想看房源，试试如下找房方法').fontSize(rvp(16))
          .margin({ top: rvp(10) })
      }
      .margin({ top: rvp(7) })
      .width('100%')


      Row() {
        Row() {
          Image($r('app.media.bus')).width(rvp(34)).height(rvp(34)).objectFit(ImageFit.Fill)
          Column({ space: rvp(5) }) {
            Text('通勤找房').fontSize(rvp(14))
            Text('按公司通勤时长找房').fontSize(rvp(10)).fontColor($r('app.color.gray'))
          }.alignItems(HorizontalAlign.Start)
        }

        Row() {
          Image($r('app.media.map')).width(rvp(34)).height(rvp(34)).objectFit(ImageFit.Fill)
          Column({ space: rvp(5) }) {
            Text('地图找房').fontSize(rvp(14))
            Text('在你想住的地方找房').fontSize(rvp(10)).fontColor($r('app.color.gray')).margin({ right: rvp(24) })
          }.alignItems(HorizontalAlign.Start)
        }

      }
      .width('100%')
      .margin({ top: rvp(20) })
      .padding({ left: rvp(24), top: rvp(22), bottom: rvp(24) })
      .justifyContent(FlexAlign.SpaceBetween)
      .shadow({
        radius: SHADOW_RADIUS,
        color: $r('app.color.shadow'),
        offsetX: 0,
        offsetY: 0,
      })

    }.width('100%')
    .padding({ left: rvp(PADDING), right: rvp(PADDING), top: rvp(54) })
    .alignItems(HorizontalAlign.Start)
  }
}
