import { IVipServiceItem, IVipServiceList } from '../../model/ServiceData';
import rvp from '../../responsive/responsive';

@Component
export default struct VIP {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  @Prop vipServiceList: IVipServiceList

  getUnit(name: string): string {
    console.log(name)
    switch (name) {
      case '余额':
        return '元';
      case '优惠券':
        return '张';
      case '会员特权':
        return '项';
      case '会员福利':
        return '个';
      default:
        return '';
    }
  }

  build() {
    Stack() {
      Image($r('app.media.vip_bg'))
        .width(rvp(328))
        .height(rvp(99))
        .objectFit(ImageFit.Fill)
      Column({ space: rvp(14) }) {
        Row() {
          Image($r('app.media.crown'))
            .width(rvp(18))
            .height(rvp(18))
            .objectFit(ImageFit.Fill)
          Text('开通谷粒卡享特权')
            .fontSize(rvp(16))
            .fontColor($r('app.color.white'))
            .fontWeight(rvp(500))
            .margin({ left: rvp(8), right: rvp(52) })
          Image($r('app.media.vip'))
            .width(rvp(42))
            .height(rvp(19))
            .objectFit(ImageFit.Fill)
        }.width('100%')
        .padding({ left: rvp(39), right: rvp(41) })

        Row({ space: rvp(32) }) {
          ForEach(this.vipServiceList, (vip: IVipServiceItem) => {
            Column({ space: rvp(6) }) {
              Text(vip.name).fontColor($r('app.color.white')).fontSize(rvp(12)).fontWeight(rvp(700))
              Text() {
                Span(vip.content + '').fontSize(rvp(16)).fontWeight(rvp(700))
                Span(this.getUnit(vip.name)).fontSize(rvp(10)).fontWeight(rvp(500))
              }.fontColor($r('app.color.white'))
            }
          }, (vip: IVipServiceItem) => vip.name)
          // Column({ space: rvp(6) }) {
          //   Text('余额').fontColor($r('app.color.white')).fontSize(rvp(12)).fontWeight(rvp(700))
          //   Text() {
          //     Span('0').fontSize(rvp(16)).fontWeight(rvp(700))
          //     Span('元').fontSize(rvp(10)).fontWeight(rvp(500))
          //   }.fontColor($r('app.color.white'))
          // }
          //
          // Column({ space: rvp(6) }) {
          //   Text('优惠券').fontColor($r('app.color.white')).fontSize(rvp(12)).fontWeight(rvp(700))
          //   Text() {
          //     Span('4').fontSize(rvp(16)).fontWeight(rvp(700))
          //     Span('张').fontSize(rvp(10)).fontWeight(rvp(500))
          //   }.fontColor($r('app.color.white'))
          // }
          //
          // Column({ space: rvp(6) }) {
          //   Text('会员特权').fontColor($r('app.color.white')).fontSize(rvp(12)).fontWeight(rvp(700))
          //   Text() {
          //     Span('7').fontSize(rvp(16)).fontWeight(rvp(700))
          //     Span('项').fontSize(rvp(10)).fontWeight(rvp(500))
          //   }.fontColor($r('app.color.white'))
          // }
          //
          // Column({ space: rvp(6) }) {
          //   Text('会员福利').fontColor($r('app.color.white')).fontSize(rvp(12)).fontWeight(rvp(700))
          //   Text() {
          //     Span('21').fontSize(rvp(16)).fontWeight(rvp(700))
          //     Span('个').fontSize(rvp(10)).fontWeight(rvp(500))
          //   }.fontColor($r('app.color.white'))
          // }
        }

      }.height('100%')
      .padding({ top: rvp(12) })
    }
    .width('100%')
    .margin({ top: rvp(5 + 44) + this.windowTopHeight })
    .height(rvp(99))
  }
}