import { PADDING } from '../../constants/size'
import { IRoomName } from '../../model/RentRoomDetailData'
import rvp from '../../responsive/responsive'

@Component
export default struct NavSwiper {
  // 房间名列表
  @Prop roomNameList: IRoomName[] = []
  //房间图片列表
  @Prop roomPictureList: string[] = []
  // 选中的下标
  @State currentRoomIndex: number = 0
  scrollerForRoomPicture: Scroller = new Scroller()
  @State isScroll: boolean = false

  build() {
    Column() {
      List({ space: rvp(PADDING) }) {
        ForEach(this.roomNameList, (roomName: IRoomName, index) => {
          ListItem() {
            Column({ space: rvp(4) }) {
              Text(`${roomName.spaceName}(${roomName.total})`)
                .fontSize(rvp(14))
                .fontWeight(500)
                .fontColor(this.currentRoomIndex === index ? $r('app.color.black') : $r('app.color.gray_second'))
              if (this.currentRoomIndex === index) {
                Row() {
                }.width(rvp(16)).height(rvp(2)).backgroundColor($r('app.color.primary'))
              }
            }
          }
          .onClick(() => {
            if (this.isScroll) {
              return;
            }
            this.currentRoomIndex = index
            // 下标：之前图片数量的总和
            // 计算当前选中类别之前所有类别的图片总数，用于定位滚动位置
            // 使用 reduce 遍历 roomNameList 数组：
            // - p: 累积器，记录图片总数
            // - c: 当前元素，包含 spaceName 和 total 字段,如{"spaceName":"房间","total":2},
            // - i: 当前元素索引
            // 当索引小于当前选中索引时，累加该类别的图片数量
            // const total = this.roomNameList.reduce((p:number, c,i) =>{
            //   if(i < index{
            //     return p + c.total
            //   }
            //     return p
            // }, 0)


            // roomNameList:
            // [{"spaceName":"房间","total":4},
            // {"spaceName":"客房","total":2},
            // {"spaceName":"厨房","total":2},
            // {"spaceName":"户型","total":4},
            // {"spaceName":"小区","total":2},
            //   ...]
            // 导航点击 → 计算图片偏移量 → 滚动到指定位置
            const total = this.roomNameList.reduce((p: number, c, i) => i < index ? p + c.total : p, 0)

            this.scrollerForRoomPicture.scrollToIndex(total, true)
            this.isScroll = true;
            setTimeout(() => {
              this.isScroll = false;
            }, 700)
          })
        }, (roomName: IRoomName) => roomName.spaceName)
      }
      .width('100%')
      .padding(rvp(PADDING))
      .listDirection(Axis.Horizontal)
      .edgeEffect(EdgeEffect.None)
      .scrollBar(BarState.Off)


      List({ scroller: this.scrollerForRoomPicture }) {
        ForEach(this.roomPictureList, (pic: string) => {
          ListItem() {
            Image(pic).width(rvp(318)).height('100%').objectFit(ImageFit.Fill)
          }.margin({ left: rvp(10) })
        })
        ListItem() {
        }.width(rvp(0))

      }
      .width('100%')
      .height(rvp(192 + 16))
      .padding({ bottom: rvp(PADDING) })
      .listDirection(Axis.Horizontal)
      .edgeEffect(EdgeEffect.None)
      .scrollBar(BarState.Off)
      // .onScrollIndex((startIndex, endIndex) => {
      //   console.log(`startIndex: ${startIndex}, endIndex: ${endIndex}`)
      // })
      .onScrollIndex((startIndex, endIndex) => {
        console.log(`startIndex: ${startIndex}, endIndex: ${endIndex}`)
        if (this.isScroll) {
          return;
        }
        // 图片滚动 → 反推当前房间 → 更新导航高亮
        this.currentRoomIndex = this.roomNameList.findIndex((item) => {
          if (startIndex < item.total) {
            return true
          } else {
            startIndex -= item.total
            return false
          }
        })
      })
    }
  }
}