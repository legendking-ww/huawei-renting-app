import { PADDING } from '../../constants/size'
import rvp from '../../responsive/responsive'

@Component
export default struct SearchBar {
  @Prop bgColor: string
  @Prop fontColor: string

  build() {
    Row() {
      // Text("北京").fontSize(14).fontColor($r('app.color.white'))
      Text("北京").fontSize(rvp(14)).fontColor(this.fontColor)
      Row() {
        Image($r('app.media.search'))
          .width(rvp(18))
          .height(rvp(18))
          .objectFit(ImageFit.Fill)
        // .border({width: 1, color: Color.Red})

        TextInput({ placeholder: '公司/地铁/小区，马上搜索' })
          .layoutWeight(1)// 占剩下的空间的1份（占据剩下空间）
          .height('100%')
          .fontSize(rvp(12))
          .backgroundColor($r('app.color.white'))
          .caretColor($r('app.color.gray')) // 输入框的游标颜色
          // .border({width: 1, color: Color.Red})
          .placeholderColor($r('app.color.gray'))
          .placeholderFont({ size: rvp(10) })
          .stateStyles({
            pressed: {
              .backgroundColor('#fff')
            }
          })
          .padding(0)

        Column()
          .width(rvp(1))
          .height(rvp(18))
          .backgroundColor('#D7D7D7')
          .margin({ left: rvp(10) })
        Image($r('app.media.position'))
          .width(rvp(18))
          .height(rvp(18))
          .objectFit(ImageFit.Fill)
          .margin({ left: rvp(16) })
        // .border({width: 1, color: Color.Red})
      }
      .height(rvp(38))
      .width(rvp(244))
      .backgroundColor($r('app.color.white'))
      .border({
        width: rvp(1),
        color: '#D7D7D7',
        radius: rvp(52)
      })
      .padding({ left: rvp(PADDING), right: rvp(PADDING) })

      Image($r('app.media.message')).width(rvp(24)).height(rvp(24)).fillColor(this.fontColor)
    }
    .width('100%')
    .padding({
      left: rvp(PADDING),
      right: rvp(PADDING),
      top: rvp(4),
      bottom: rvp(4)
    })
    .justifyContent(FlexAlign.SpaceBetween)

    // .border({width: 1, color: Color.Pink})
    // .backgroundColor(this.bgColor)

  }
}