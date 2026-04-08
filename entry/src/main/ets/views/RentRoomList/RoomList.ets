import { searchRoomListApi } from '../../api/rentRoomList';
import { BORDER_RADIUS, PADDING } from '../../constants/size';
import { ITagItem } from '../../model/HomeData';
import { IRoomItem, ISearchRoomListParams, RoomDataSource } from '../../model/RentRoomListData';
import rvp from '../../responsive/responsive';
import globalEmitter from '../../utils/emitter';

@Component
export default struct RoomList {
  @StorageProp('windowHeight') windowHeight: number = 780 // 给默认值，是预览器的高度
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  // @State roomList: IRoomList = []
  @State roomList: RoomDataSource = new RoomDataSource()
  @State total: number = 0
  @State isEnd: boolean = false
  @State searchOptions: ISearchRoomListParams = {
    "page": 1,
    "limit": 10,
    "provinceCode": "",
    "cityCode": "",
    "districtCode": "",
    "minRent": "",
    "maxRent": "",
    "paymentType": "",
    "orderBy": "",
    "orderType": "",
  }

  async searchRoomList() {
    // const res = await searchRoomListApi({ page: 1, limit: 10 })
    const res = await searchRoomListApi(this.searchOptions)
    console.log(JSON.stringify(res) + '测试数据的获取')
    if (this.searchOptions.page === 1) {
      // 如果当前页面是1,说明相当于第一次请求,那么则直接设置列表数据
      this.roomList.setList(res.records)
    } else {
      // 如果当前页面不是1，说明不是第一次请求，那么则需要使用pushList追加数据
      this.roomList.pushList(res.records)
    }
    // this.total = Number(res.total)
    this.total = Number(50)
  }

  // 生命周期函数：初始化渲染时调用
  aboutToAppear(): void {
    this.searchRoomList()
    // 绑定事件
    globalEmitter.on('search', (searchOptions: Partial<ISearchRoomListParams>) => {
      // Partial<ISearchRoomListParams>泛型工具类型 ->Partial将对象中所有属性变成可选的
      // 将传递过来的搜索条件（this.searchOptions），添加到当前组件的搜索条件中（this.searchOptions）
      const keys = Object.keys(searchOptions);
      keys.forEach(key => {
        // this.searchOptions[key]= searchOptions[key]
        // 把搜索条件中的值，设置到当前组件的搜索条件中
        // 使用Reflect安全地获取和设置属性值，避免TypeScript类型错误
        const val: string = Reflect.get(searchOptions, key);
        Reflect.set(this.searchOptions, key, val);
      })
      // 一旦触发搜索，从第一页开始
      this.searchOptions.page = 1;
      // 触发搜索
      this.searchRoomList()
    })
  }

  getText(room: IRoomItem): string {
    // Reflect 提供了对对象操作的方法：get、set、delete等
    // room.activity 因为属性是可选的，所以使用 非空断言
    // ArkTS 允许你使用 Reflect.get() 来“安全地”动态读取属性，包括像 #text 这种特殊名字。
    // Reflect.get(obj, key) 的作用就是：从 obj 对象中读取名为 key 的属性值。
    // 它等价于 obj[key]，但在 ArkTS 中是被允许的合法方式。
    // 所以这行代码的意思是：
    // “请从 room.activity 对象里，取出名字叫 '#text' 的那个字段的值。”

    // ⚠️ 5. 为什么有 !（非空断言）？
    // 因为 room.activity 是可选的（定义是 activity?: IActivity），可能是 undefined。
    //
    // 但你在调用 getText(room) 时，已经确定 room.activity 存在（否则 UI 里设置颜色也会出错）。
    //
    // 所以用 room.activity! 告诉 TypeScript：
    //
    // “我保证这里不是 undefined，请放心使用！”
    //
    // 💡 如果你不确定是否存在，应该先判断：
    return Reflect.get(room.activity!, '#text');
  }

  loadMore = () => {
    if (this.roomList.totalCount() >= this.total) {
      // 如果当前列表长度已经大于等于总数据长度，则说明数据已经全部加载完毕
      this.isEnd = true
      return
    }
    this.isEnd = false
    this.searchOptions.page++
    this.searchRoomList()
  }

  @Builder
  footerBuilder() {
    // Text('加载数据中...')
    Row({ space: rvp(5) }) {
      if (this.isEnd) {
        Text('到底了，没有更多数据了').fontSize(rvp(12)).fontColor($r('app.color.gray'))
      } else {
        // Refresh({ refreshing: true })
        LoadingProgress().width(rvp(20)).height(rvp(20)).color($r('app.color.gray'))
        Text('加载数据中...').fontSize(rvp(12)).fontColor($r('app.color.gray'))
      }
    }.width('100%')
    .justifyContent(FlexAlign.Center)
  }

  build() {
    WaterFlow({ footer: this.footerBuilder }) {
      FlowItem() {
      }.height(rvp(8))

      FlowItem() {
      }.height(rvp(8))

      LazyForEach(this.roomList, (room: IRoomItem) => {
        FlowItem() {
          Column() {
            if (!room.activity) {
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
            }

            Column() {
              if (room.activity) {
                Row() {
                  Image(room.activity?.icon).width(rvp(24)).height(rvp(26))
                  Text(room.activity?.title).fontSize(rvp(14)).fontWeight(700).fontColor($r('app.color.black'))
                }.padding({ left: rvp(10), top: rvp(12) })

                // Text(room.activity.['#text'])//  ❌ 错误：索引访问不被允许
                // 在普通 TypeScript 中可以，但在 ArkTS（HarmonyOS 的语言）中不行！
                // HarmonyOS 的 ArkTS 为了安全和性能，禁止使用 obj['xxx'] 这种“索引访问”方式读取对象属性，会报错
                // Text(room.activity.#text)// room.activity.#text  // ❌ 语法错误！在 JS/TS 中，变量名不能以 # 开头（除非是类的私有字段，但这里不是）。
                Text(this.getText(room))
                  .fontSize(rvp(10))
                  .fontWeight(700)
                  .fontColor(room.activity.textColor)
                  .backgroundColor(room.activity.textBackGroundColor)
                  .padding({
                    left: rvp(8),
                    top: rvp(4),
                    right: rvp(10),
                    bottom: rvp(4)
                  })
                  .borderRadius(rvp(21))
                  .margin({ top: rvp(3), left: rvp(10) })
                  .align(Alignment.Start)

                Image(room.housePicture)
                  .width(rvp(140))
                  .height(rvp(165))
                  .objectFit(ImageFit.Fill)
                  .borderRadius(rvp(BORDER_RADIUS))
                  .margin({
                    top: rvp(8),
                    // bottom: rvp(10),
                    left: rvp(10),
                    right: rvp(10)
                  })

              }
            }.width('100%').alignItems(HorizontalAlign.Start)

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

          }.width(rvp(160)).borderRadius(rvp(BORDER_RADIUS)).backgroundColor($r('app.color.white'))
        }.width(rvp(160)).height(room.activity ? rvp(320) : rvp(210))
        .onClick(() => {
          this.getUIContext().getRouter().pushUrl({ url: 'pages/RentRoom/RentRoomDetail', params: { id: room.id } })
        })

        // .border({ width: 1, color: '#ffff0000' })
      }, (room: IRoomItem) => room.id)
    }
    .width('100%')
    // .height(this.windowHeight - this.windowTopHeight - rvp(44 + 44))
    .height('100%')
    .columnsTemplate('1fr 1fr')
    .columnsGap(rvp(8))
    .rowsGap(rvp(8))
    // .padding(rvp(PADDING))
    // .padding({ bottom: rvp(PADDING), left: rvp(PADDING), right: rvp(PADDING) })
    .padding({
      top: rvp(44 + 44),
      bottom: rvp(PADDING),
      left: rvp(PADDING),
      right: rvp(PADDING)
    })
    .backgroundColor($r('app.color.bg_gray'))
    // .onReachEnd(() => {
    //   console.log('触底了');
    // })
    .onReachEnd(this.loadMore)
  }
}