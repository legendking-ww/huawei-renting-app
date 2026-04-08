import { getBookRentRoomListApi } from '../api/book'
import NavBar from '../components/NavBar'
import ScrollContainer from '../components/ScrollContainer'
import { PADDING } from '../constants/size'
import { IBookRentRoomItem, IBookRentRoomList } from '../model/BookRentRoomList'
import rvp from '../responsive/responsive'

@Entry
@Component
struct BookRentRoom {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  @State bookList: IBookRentRoomList = []

  aboutToAppear() {
    this.getBookRentRoomList()
  }

  async getBookRentRoomList() {
    this.bookList = await getBookRentRoomListApi()
  }

  @Builder
  navBuilder() {
    NavBar({ title: '预约看房' })
  }

  @Builder
  contentBuilder() {
    List({ space: rvp(PADDING) }) {
      ForEach(this.bookList, (book: IBookRentRoomItem) => {
        ListItem() {
          Column({ space: rvp(4) }) {
            Row({ space: rvp(4) }) {
              Image($r('app.media.time'))
                .width(rvp(12))
                .height(rvp(12))
                .objectFit(ImageFit.Fill)
              Text(book.date + '全天 随时可看').fontSize(rvp(10)).fontColor($r('app.color.gray'))
            }

            Row({ space: rvp(8) }) {
              Image(book.img)
                .width(rvp(120))
                .height(rvp(120))
                .objectFit(ImageFit.Fill)
                .borderRadius(rvp(12))

              Column() {
                Column() {
                  Text(book.title)
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .fontSize(rvp(10))
                    .fontWeight(500)
                  Text(book.subTitle).fontSize(rvp(10)).fontColor($r('app.color.gray'))
                  Text(book.distanceInfo).fontSize(rvp(10)).fontColor($r('app.color.gray'))
                }.alignItems(HorizontalAlign.Start).width('100%')

                Row() {
                  Text(book.rentPrice).fontColor('#E03810')
                  Text('去咨询').fontColor($r('app.color.primary')).fontSize(rvp(12))
                }.justifyContent(FlexAlign.SpaceBetween).width('100%')
              }
              .width(rvp(200))
              .height(rvp(120))
              .padding({
                top: rvp(10),
                bottom: rvp(10)
              })
              .justifyContent(FlexAlign.SpaceBetween)
              .alignItems(HorizontalAlign.Start)
            }
          }.width('100%').alignItems(HorizontalAlign.Start)
        }.width('100%')
      }, (book: IBookRentRoomItem) => book.id)
    }
    .padding({
      left: rvp(PADDING),
      right: rvp(PADDING),
      bottom: rvp(PADDING),
      top: this.windowTopHeight + rvp(44) + rvp(20)
    })

  }

  build() {
    Column() {
      ScrollContainer({
        navBuilderParam: this.navBuilder,
        contentBuilderParam: () => {
          this.contentBuilder()
        }
      })
    }.height('100%')
  }
}
