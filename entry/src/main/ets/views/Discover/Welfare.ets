import { IBenefitsItem, IBenefitsList } from '../../model/DiscoverData';
import rvp from '../../responsive/responsive';
import Card from '../../components/Card/Index';

@Component
export default struct Welfare {
  @Prop benefits: IBenefitsList

  build() {
    Column({ space: rvp(10) }) {
      // Text("Welfare");
      ForEach(this.benefits, (item: IBenefitsItem, index) => {
        Card({ cardPadding: rvp(16) }) {
          Text('小谷粒福利')
            .width(rvp(80))
            .height(rvp(24))
            .borderRadius(rvp(23))
            .backgroundColor('#CDFFD9')
            .fontSize(rvp(12))
            .fontColor('#1F632F')
            .textAlign(TextAlign.Center)

          Text(item.title)
            .fontSize(rvp(26))
            .fontColor('#000000')
            // .fontWeight(FontWeight.Bold)
            .fontWeight(700)
            .margin({ top: rvp(18) })

          Image(item.img)
            .width('100%')
            .height(rvp(143))
            .objectFit(ImageFit.Fill)
            .margin({ top: rvp(10) })
        }
      })
    }.margin({ top: rvp(10) })
  }
}