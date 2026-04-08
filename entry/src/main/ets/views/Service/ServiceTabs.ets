import { ICleaningServiceInfoItem, ICleaningServiceInfoList } from '../../model/ServiceData';
import rvp from '../../responsive/responsive';
import Card from '../../components/Card/Index';

@Component
export default struct ServiceTabs {
  @Prop newcomerZone: string
  @Prop cleaningServiceInfo: ICleaningServiceInfoList
  @State currentIndex: number = 0

  @Builder
  TabBuilder(index: number, name: string, subName: string) {
    Column({ space: rvp(2) }) {
      Text(name).fontSize(this.currentIndex === index ? rvp(18) : rvp(14)).fontWeight(700)
      Text(subName).fontSize(rvp(12)).fontColor($r('app.color.gray_second'))
      if (this.currentIndex === index) {
        // Divider().strokeWidth(rvp(4)).width(rvp(20)).color('#51BB9E').borderRadius(rvp(9))
        Row() {
        }.width(rvp(20)).height(rvp(4)).backgroundColor('#51BB9E').borderRadius(rvp(9))
      }
    }.width('100%').justifyContent(FlexAlign.Center)
  }

  // tab内容区
  @Builder
  ContentBuilder() {
    Column({ space: rvp(8) }) {
      this.NewArea()
      this.CleanRoom()
    }
  }

  // 新人专区
  @Builder
  NewArea() {
    Card({ cardPadding: rvp(8) }) {
      Text() {
        Span('新人').fontColor($r('app.color.primary'))
        Span('专区').fontColor($r('app.color.black'))
      }.fontSize(rvp(16)).fontWeight(700)

      Image(this.newcomerZone).width('100%').height(rvp(90)).objectFit(ImageFit.Fill).margin({ top: rvp(8) })
    }
  }

  // 洁净家
  @Builder
  CleanRoom() {
    Card({ cardPadding: rvp(8) }) {
      Text('洁净家').fontSize(rvp(16)).fontWeight(700)
      Row({ space: rvp(8) }) {
        ForEach(this.cleaningServiceInfo, (item: ICleaningServiceInfoItem) => {
          Column() {
            Image(item.img).width(rvp(152)).height(rvp(115)).objectFit(ImageFit.Fill)
            Text(item.title).fontSize(rvp(14)).fontWeight(700).margin({ top: rvp(8) })
            Text(item.subTitle)
              .fontSize(rvp(10))
              .fontColor($r('app.color.gray_second'))
              .margin({ top: rvp(7) })
              .fontWeight(500)
            Row() {
              Text('到手价').fontSize(rvp(10)).fontColor($r('app.color.gray_second')).fontWeight(500)
              Text('￥' + item.priceAfterDiscounts)
                .fontColor('#D9351A')
                .fontSize(rvp(16))
                .margin({ left: rvp(4) })
                .fontWeight(500)
              Text('￥' + item.originalPrice)
                .fontColor($r('app.color.gray_second'))
                .fontSize(rvp(10))
                .margin({ left: rvp(4) })
                .fontWeight(500)
                .decoration({
                  type: TextDecorationType.LineThrough,
                  // color: Color.Gray,
                  color: $r('app.color.gray_second'),
                  style: TextDecorationStyle.SOLID
                })
            }.margin({ top: rvp(8) })

            // .layoutWeight(1)
          }
          .alignItems(HorizontalAlign.Start)
        }, (item: ICleaningServiceInfoItem) => item.title)
      }.margin({ top: rvp(8) })
    }
  }

  build() {
    Tabs({ barPosition: BarPosition.Start }) {
      TabContent() {
        this.ContentBuilder()
      }.tabBar(this.TabBuilder(0, '会员精选', '专业服务'))

      TabContent() {
        this.ContentBuilder()
      }.tabBar(this.TabBuilder(1, '居家保洁', '解放双手'))

      TabContent() {
        this.ContentBuilder()
      }.tabBar(this.TabBuilder(2, '深层清洗', '高温蒸洗'))

      TabContent() {
        this.ContentBuilder()
      }.tabBar(this.TabBuilder(3, '新居乔迁', '一站搬家'))
    }
    .vertical(false)
    .barMode(BarMode.Fixed)
    .barWidth('100%')
    .barHeight(rvp(71))
    .onChange((index: number) => {
      this.currentIndex = index
    })
    .width('100%')
    .height(rvp(18 + 21 + 32 + 133 + 8 + 229))
    .margin({ top: rvp(18) })
  }
}