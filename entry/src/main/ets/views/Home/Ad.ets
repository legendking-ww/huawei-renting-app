import { SHADOW_RADIUS } from '../../constants/size'
import rvp from '../../responsive/responsive'

@Component
export default struct Ad {
  @Prop adPicture: string

  build() {
    Image(this.adPicture)
      .width('100%')
      .height(rvp(60))
      .objectFit(ImageFit.Fill)
      .margin({ top: rvp(9) })
      .shadow({
        offsetX: 0,
        offsetY: 0,
        color: 'rgba(0,0,0,0.14)',
        radius: rvp(SHADOW_RADIUS)
      })
  }
}