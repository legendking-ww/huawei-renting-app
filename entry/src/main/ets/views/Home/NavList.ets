import { INavItem, INavList } from '../../model/HomeData';
import rvp from '../../responsive/responsive';

@Component
export default struct NavList {
  @Prop navList: INavList = []

  build() {
    Grid() {
      ForEach(this.navList, (nav: INavItem) => {
        GridItem() {
          Column({ space: rvp(8) }) {
            Image(nav.imageURL).width(rvp(58)).height(rvp(56)).objectFit(ImageFit.Fill)
            Text(nav.title).fontSize(rvp(12)).fontColor($r('app.color.black'))
          }
        }
      }, (nav: INavItem) => nav.id + '')
    }
    .height(rvp(170))
    .width('100%')
    .rowsTemplate('1fr 1fr') // 2行
    .columnsTemplate('1fr 1fr 1fr 1fr') // 4列
    .rowsGap(rvp(14))
    .columnsGap(rvp(33))
    .margin({ top: rvp(24) })
  }
}