import { PADDING } from '../../constants/size';
import rvp from '../../responsive/responsive';

@Component
export default struct NavBar {
  @Prop title: string;
  back = () => {
    this.getUIContext().getRouter().back()
  }

  build() {
    Row() {
      Row({ space: rvp(8) }) {
        Image($r('app.media.back')).width(rvp(24)).height(rvp(24)).onClick(this.back)
        Text(this.title).fontSize(rvp(16)).fontWeight(500)
      }

      Image($r('app.media.share')).width(rvp(20)).height(rvp(20)).fillColor($r('app.color.black'))
    }
    .width('100%')
    .height(rvp(44))
    .padding({
      left: rvp(PADDING),
      right: rvp(PADDING),
    })
    .justifyContent(FlexAlign.SpaceBetween)
    .backgroundColor($r('app.color.white'))
  }
}