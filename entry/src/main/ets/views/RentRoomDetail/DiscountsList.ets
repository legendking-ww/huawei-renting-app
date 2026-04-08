import { IDiscountsItem, IDiscountsList } from '../../model/RentRoomDetailData';
import rvp from '../../responsive/responsive';

@Component
export default struct DiscountsList {
  @Prop discountsList: IDiscountsList

  build() {
    Column({ space: rvp(16) }) {
      ForEach(this.discountsList, (discounts: IDiscountsItem) => {
        Row({ space: 8 }) {
          Image(discounts.image).height(rvp(20))
          Text(discounts.txt).fontSize(rvp(12)).fontColor($r('app.color.gray'))
          Blank()
          Image($r('app.media.arrow_right')).width(rvp(4)).fillColor($r('app.color.primary'))
        }.width('100%')
      }, (discounts: IDiscountsItem) => discounts.txt)
    }.margin({ top: rvp(13) })
  }
}