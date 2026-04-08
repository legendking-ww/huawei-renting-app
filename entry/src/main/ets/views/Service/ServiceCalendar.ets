import Card from '../../components/Card/Index';
import { BORDER_RADIUS, BORDER_RADIUS_S } from '../../constants/size';
import { IServiceActivity } from '../../model/ServiceData';
import rvp from '../../responsive/responsive';
import getCalendar from '../../utils/calendar';

@Component
export default struct ServiceCalendar {
  @Prop serviceActivity: IServiceActivity
  @State calendarList: string[] = getCalendar()

  build() {
    Column() {
      Card({ cardPadding: rvp(0) }) {
        // Text("ServiceCalendar");
        // 导航
        Row() {
          Text('服务日历').fontSize(rvp(16)).fontWeight(700)
          Row({ space: rvp(10) }) {
            Text('全部服务').fontSize(rvp(12)).fontColor($r('app.color.gray'))
            Image($r('app.media.arrow_right')).width(rvp(4)).height(rvp(9)).fillColor($r('app.color.gray'))
          }
        }.justifyContent(FlexAlign.SpaceBetween)
        .width('100%')
        .padding({ top: rvp(8), left: rvp(8), right: rvp(8) })

        // 日历
        Row() {
          ForEach(this.calendarList, (data: string, index: number) => {
            Text() {
              Span(data).fontSize(rvp(16)).fontWeight(700).width('100%')
              Span('月').fontSize(rvp(12)).fontColor($r('app.color.gray_second')).lineHeight(rvp(18))
            }.backgroundColor(index === 2 ? '#CDFFD9' : '#FFF')
            .padding(index === 2 ? rvp(6) : 0)
            .borderRadius(rvp(BORDER_RADIUS_S))
          }, (data: string, index: number) => data)
        }.justifyContent(FlexAlign.SpaceBetween)
        .width('100%')
        .padding({ top: rvp(8), left: rvp(8), right: rvp(8) })

        // 活动礼包
        Column({ space: rvp(8) }) {
          Text(this.serviceActivity.name).fontSize(rvp(14)).fontWeight(700)
          Row({ space: rvp(10) }) {
            Image(this.serviceActivity.img)
              .width(rvp(100))
              .height(rvp(100))
              .objectFit(ImageFit.Fill)
              .borderRadius(rvp(BORDER_RADIUS_S))

            Column() {
              Text(this.serviceActivity.title).fontSize(rvp(14)).margin({ top: rvp(7) }).fontWeight(500)
              Text(this.serviceActivity.subTitle).fontSize(rvp(12)).margin({ top: rvp(8) }).fontWeight(500)

              Row() {
                Text('立即参与')
                  .borderRadius(rvp(BORDER_RADIUS_S))
                  .fontSize(rvp(12))
                  .fontColor('#1F632F')
                  .backgroundColor('#CDFFD9')
                  .width(rvp(70))
                  .height(rvp(24))
                  .textAlign(TextAlign.Center)
              }.margin({ top: rvp(23) }).width('100%').padding({ right: rvp(8) }).justifyContent(FlexAlign.End)
            }.height(rvp(100)).alignItems(HorizontalAlign.Start).layoutWeight(1)
          }.width('100%').height(rvp(100))
        }
        .width('100%')
        .height(rvp(140))
        .padding(rvp(8))
        .borderRadius(rvp(BORDER_RADIUS))
        .margin({ top: rvp(12) })
        .linearGradient({
          angle: 210,
          colors: [['#D0FFDB', 0], ['rgba(255,255,255,1)', 0.29], ['rgba(255,255,255,0)', 1]],
          repeating: false
        })
        .alignItems(HorizontalAlign.Start)

        // .border({ width: rvp(1), color: 'red' })
      }
    }.width('100%').margin({ top: rvp(8) })
  }
}