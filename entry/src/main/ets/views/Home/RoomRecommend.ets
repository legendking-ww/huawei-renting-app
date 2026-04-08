import { getRoomRecommendDataApi } from '../../api/home'
import { BORDER_RADIUS, PADDING, PADDING_S } from '../../constants/size'
import { IRoomRecommendItem, ITagItem, RoomRecommendDataSource } from '../../model/HomeData'
import rvp from '../../responsive/responsive'

@Component
export default struct RoomRecommend {
  // @State roomRecommendList: IRoomRecommendList = []
  @State roomRecommendList: RoomRecommendDataSource = new RoomRecommendDataSource()

  // 生命周期函数：初始化渲染时调用
  aboutToAppear(): void {
    this.getRoomRecommendData()
  }

  // 获取房源推荐列表
  async getRoomRecommendData() {
    // this.roomRecommendList = await getRoomRecommendDataApi()
    const roomRecommendList = await getRoomRecommendDataApi()
    this.roomRecommendList.setList(roomRecommendList)
    console.log(JSON.stringify(this.roomRecommendList)) // 打印输出日志信息
  }

  goRentRoomList = () => {
    // router.pushUrl({ url: 'pages/RentRoom/RentRoomList' }) //需要导入import router from '@ohos.router'  since API18 之后被弃用，建议使用下一行
    this.getUIContext().getRouter().pushUrl({ url: 'pages/RentRoom/RentRoomList' })
  }

  build() {
    Column() {
      Row() {
        Text() {
          Span('周边房源').fontColor($r('app.color.black'))
          Span('推荐').fontColor($r('app.color.primary'))
        }.fontSize(rvp(16)).fontWeight(rvp(700))

        Row({ space: rvp(6) }) {
          Text('更多推荐').fontSize(rvp(10)).fontColor($r('app.color.gray_second'))
          Image($r('app.media.arrow_right')).width(rvp(4)).height(rvp(8))
        }.onClick(this.goRentRoomList)
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({
        left: rvp(PADDING),
        right: rvp(PADDING),
        bottom: rvp(PADDING_S),
        top: rvp(PADDING_S)
      })

      // .border({width: 1,  color:'red'})

      Grid() {
        LazyForEach(this.roomRecommendList, (room: IRoomRecommendItem) => {
          GridItem() {
            Column() {
              Stack() {
                Image(room.housePicture).width('100%').height('100%')
                  .objectFit(ImageFit.Fill)
                  .borderRadius({ topLeft: rvp(BORDER_RADIUS), topRight: rvp(BORDER_RADIUS) })
                Image($r('app.media.room_text_bg')).width('100%').height('100%')
                  .objectFit(ImageFit.Fill)
                  .borderRadius({ topLeft: rvp(BORDER_RADIUS), topRight: rvp(BORDER_RADIUS) })
                Row() {
                  Image($r('app.media.location'))
                    .width(rvp(12))
                    .height(rvp(14))
                    .objectFit(ImageFit.Fill)
                    .fillColor($r('app.color.white'))
                  Text(room.address).fontSize(rvp(10)).fontColor($r('app.color.white')).fontWeight(rvp(500))
                }.width('100%').margin({ left: rvp(8), bottom: rvp(6) })
              }.width('100%').height(rvp(120)).alignContent(Alignment.BottomStart)

              Row() {
                Text() {
                  Span(room.rentPriceListing).fontSize(rvp(14))
                  Span(room.rentPriceUnit).fontSize(rvp(12))
                }.fontColor('#E03810')
                .padding({ top: rvp(11), left: rvp(10) })


                Text(room.rentArea + '㎡')
                  .fontSize(rvp(10))
                  .fontWeight(rvp(500))
                  .fontColor($r('app.color.gray'))
                  .margin({ right: rvp(8) })
                  .padding({ top: rvp(11) })
              }.width('100%').justifyContent(FlexAlign.SpaceBetween)

              // .border({width: 1,color: 'red'})


              Text(room.houseTitle)
                .fontSize(rvp(12))
                .fontColor($r('app.color.black'))
                .width('100%')
                .height(rvp(18))
                .margin({ top: rvp(2) })
                // 超出maxLines展示省略号
                // 设置为TextOverflow.Ellipsis，文本超长时显示不下的文本用省略号代替。
                // 需配合maxLines使用，单独设置不生效。
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .maxLines(1)
                .padding({ left: rvp(10), right: rvp(10) })
              // // 设置文本超长时以跑马灯的方式展示
              // .textOverflow({ overflow: TextOverflow.MARQUEE })
              // .marqueeOptions({
              //   start: true,
              //   fromStart: true,
              //   step: 6,
              //   loop: -1,
              //   delay: 0,
              //   fadeout: false,
              //   marqueeStartPolicy: MarqueeStartPolicy.DEFAULT
              // })
              // .border({width: 1,color: 'red'})

              Row({ space: rvp(6) }) {
                ForEach(room.tags.slice(0, 2), (tag: ITagItem, index) => {
                  Text(tag.name)
                    .fontSize(rvp(10))
                    .fontColor(index === 0 ? $r('app.color.white') : '#B3B3B3')
                    .backgroundColor(index === 0 ? $r('app.color.primary') : $r('app.color.bg_gray'))
                    .height(rvp(16))
                  // .border({width: 1,color: 'blue'})
                }, (tag: ITagItem, index) => tag.name)
              }.width('100%').borderRadius(rvp(2))
              // .border({width: 1,color: 'red'})
              .padding({ left: rvp(10), top: rvp(10), bottom: rvp(12) })

            }.width(rvp(160)).height(rvp(210)).borderRadius(rvp(BORDER_RADIUS)).backgroundColor($r('app.color.white'))
          }
        }, (room: IRoomRecommendItem) => room.id)
      }
      .width('100%')
      .height(rvp(210 * 4 + 16 * 2 + 8 * 3))
      .backgroundColor($r('app.color.bg_gray'))
      .rowsTemplate('1fr 1fr 1fr 1fr') // 设置行模板 4行
      .columnsTemplate('1fr 1fr') // 设置列模板 2列
      .rowsGap(rvp(8))
      .columnsGap(rvp(8))
      .padding(rvp(PADDING))
    }
    .width('100%')
    .margin({ top: rvp(23) })
  }
}