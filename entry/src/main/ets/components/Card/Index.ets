import { BORDER_RADIUS } from '../../constants/size';
import rvp from '../../responsive/responsive';

@Component
export default struct Index {
  @BuilderParam contentBuilderParam: () => void = this.customBuilder
  @Prop cardPadding: number = 8;

  @Builder
  customBuilder() {
    // 空构建器，默认构建器
  }

  build() {
    Column() {
      this.contentBuilderParam()
    }
    .width('100%')
    // .padding(rvp(8))
    .padding(rvp(this.cardPadding)) //
    .borderRadius(rvp(BORDER_RADIUS))
    .backgroundColor($r('app.color.white'))
    .alignItems(HorizontalAlign.Start) // 垂直方靠左对齐

    // .backgroundColor(Color.white)
  }
}