import Card from '../../components/Card/Index';
import { IHomeServiceItem, IHomeServiceList } from '../../model/ServiceData';
import rvp from '../../responsive/responsive';

@Component
export default struct DomesticService {
  @Prop homeServiceList: IHomeServiceList

  build() {
    Column() {
      Card() {
        // Text("DomesticService");
        Row() {
          Text("家庭服务").fontSize(rvp(16)).fontWeight(700)
          Row({ space: rvp(10) }) {
            Text('全部服务').fontSize(rvp(12)).fontColor($r('app.color.gray'))
            Image($r('app.media.arrow_right')).width(rvp(4)).height(rvp(9))
              .fillColor($r('app.color.gray'))
          }
        }.justifyContent(FlexAlign.SpaceBetween).width('100%')

        // .border({ width: 1, color: Color.Black })

        Grid() {
          ForEach(this.homeServiceList, (nav: IHomeServiceItem) => {
            GridItem() {
              Column({ space: rvp(9) }) {
                Image(nav.icon).width(rvp(24)).height(rvp(24)).objectFit(ImageFit.Fill)
                Text(nav.title).fontSize(rvp(12)).fontWeight(500)
              }
            }

            // .border({ width: 1, color: Color.Red })
          }, (nav: IHomeServiceItem) => nav.title)
        }
        .width('100%')
        .height(rvp(187))
        .columnsTemplate('1fr 1fr 1fr 1fr 1fr')
        .rowsTemplate('1fr 1fr 1fr')
        .rowsGap(rvp(23))
        // .columnsGap(rvp(18))
        .margin({ top: rvp(20), bottom: rvp(18) })

        // .border({ width: 1, color: Color.Red })

      }
    }
    .width('100%')
    // .margin(rvp(43))
    .margin({ top: rvp(43) })

    // .border({ width: 1, color: Color.Red })
  }
}