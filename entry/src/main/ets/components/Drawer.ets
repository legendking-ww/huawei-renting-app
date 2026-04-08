import rvp from '../responsive/responsive'

@Component
export default struct Drawer {
  @Link visible: boolean
  @BuilderParam contentBuilderParam: () => void = this.custom

  @Builder
  custom() {
  }

  build() {
    if (this.visible) {
      Stack() {
        Column() {
        }
        .width('100%')
        .height('100%')
        .backgroundColor('rgba(0,0,0,0.7)')
        .onClick(() => {
          this.visible = false
        })

        Column() {
          this.contentBuilderParam()
        }
        .backgroundColor('#F6F6F6')
        .width('100%')
        .padding(rvp(16))
        .borderRadius({
          topLeft: rvp(16),
          topRight: rvp(16)
        })
        .transition(
          TransitionEffect.translate({ x: 0, y: rvp(500) }).animation({ duration: 200, curve: Curve.Linear })
        )
      }
      .width('100%')
      .height('100%')
      .position({ x: 0, y: 0 })
      .zIndex(999)
      .alignContent(Alignment.BottomStart)
      .transition(
        TransitionEffect.OPACITY.animation({ duration: 200, curve: Curve.Linear })
      )

    }


  }
}