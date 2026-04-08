import { bookRentRoomApi } from '../../api/book';
import Drawer from '../../components/Drawer';
import { PHONE_REG } from '../../constants/reg';
import { BORDER_RADIUS_S, PADDING } from '../../constants/size';
import { IBookInfo } from '../../model/BookRentRoomList';
import { IParams } from '../../model/RentRoomDetailData';
import rvp from '../../responsive/responsive';
import { createDateList, IDataItem, IDataList } from '../../utils/createDateList';
import showToast from '../../utils/showToast';

@Component
export default struct BookInfo {
  @Link visible: boolean;
  @State dateList: IDataList = createDateList()
  @State currentDateIndex: number = 0
  @State isCollapseDateList: boolean = false
  bookInfo: Partial<IBookInfo> = {}

  handleNameChange(name: string) {
    this.bookInfo.name = name;
  }

  handlePhoneChange(phone: string) {
    this.bookInfo.phone = phone;
  }

  handleCommentChange(comment: string) {
    this.bookInfo.comment = comment;
  }

  setCurrentDateIndex(index: number) {
    this.currentDateIndex = index
  }

  expendDateList() {
    this.isCollapseDateList = !this.isCollapseDateList
  }

  // 预约看房
  async book() {
    const name = this.bookInfo.name;
    const phone = this.bookInfo.phone;
    const comment = this.bookInfo.comment;
    if (!name) {
      showToast('请输入姓名')
      return;
    }
    if (!phone) {
      showToast('请输入手机号')
      return;
    }
    if (!PHONE_REG.test(phone)) {
      showToast('请输入合法的手机号')
      return;
    }
    try {
      const params = this.getUIContext().getRouter().getParams() as IParams;
      console.log('Sending request:', JSON.stringify({
        name: this.bookInfo.name,
        date: this.dateList[this.currentDateIndex].date,
        houseId: params.id,
        phone: this.bookInfo.phone,
        comment: this.bookInfo.comment
      }));

      await bookRentRoomApi({
        name,
        date: this.dateList[this.currentDateIndex].date,
        houseId: params.id,
        phone,
        comment: comment !== undefined ? comment : '' // 明确处理 undefined 情况
      })
      showToast('预约成功')
      setTimeout(() => {
        this.visible = false
      }, 1000)
    } catch (e) {
      showToast('预约失败，时间冲突')
      console.log(JSON.stringify(e))
    }
  }

  build() {
    Drawer({ visible: $visible }) {
      Column({ space: rvp(16) }) {
        Text('预约信息').fontSize(rvp(18)).fontWeight(700)
        Column({ space: rvp(20) }) {
          Row({ space: rvp(18) }) {
            Text('姓名').width(rvp(56)).fontSize(rvp(14)).fontWeight(500)
            TextInput({ placeholder: '请输入姓名' })
              .textInputStyles()
              .onChange((name: string) => this.handleNameChange(name))
          }.width('100%')

          Row({ space: rvp(18) }) {
            Text('手机号').width(rvp(56)).fontSize(rvp(14)).fontWeight(500)
            TextInput({ placeholder: '请输入手机号' })
              .textInputStyles()
              .type(InputType.PhoneNumber)
              .maxLength(11)
              .onChange((phone: string) => this.handlePhoneChange(phone))
          }.width('100%')

          Row({ space: rvp(18) }) {
            Text('预约日期').width(rvp(56)).fontSize(rvp(14)).fontWeight(500)

            Column({ space: rvp(20) }) {
              Row() {
                // Text('2025-10-29(今天)').fontSize(rvp(14)).fontColor($r('app.color.gray'))
                Text(`${this.dateList[this.currentDateIndex].date}(${this.dateList[this.currentDateIndex].week})`)
                  .fontSize(rvp(14))
                  .fontColor($r('app.color.gray'))
                // Image($r('app.media.arrow_up_5')).width(rvp(10)).fillColor($r('app.color.gray'))
                Image(this.isCollapseDateList ? $r('app.media.arrow_down_5') : $r('app.media.arrow_up_5'))
                  .width(rvp(10))
                  .fillColor($r('app.color.gray'))
              }.width('100%').justifyContent(FlexAlign.SpaceBetween).onClick(() => this.expendDateList())

              // 最开始进入界面时，默认不显示日期列表
              if (this.isCollapseDateList) {
                Grid() {
                  ForEach(this.dateList, (item: IDataItem, index) => {
                    GridItem() {
                      Column() {
                        Text(`(${item.week})`)
                          .fontSize(rvp(10))
                          .fontColor(this.currentDateIndex === index ? '#1C9160' : $r('app.color.gray'))
                        Text(item.date)
                          .fontSize(rvp(10))
                          .fontColor(this.currentDateIndex === index ? '#1C9160' : $r('app.color.gray'))
                      }
                      .width(rvp(70))
                      .height(rvp(32))
                      .border({
                        width: rvp(1),
                        color: this.currentDateIndex === index ? '#24A17B' : $r('app.color.gray')
                      })
                      .justifyContent(FlexAlign.Center)
                    }
                    .onClick(() => this.setCurrentDateIndex(index))
                  }, (item: IDataItem, index) => item.date)

                }.columnsTemplate('1fr 1fr 1fr')
                .columnsGap(rvp(6))
                .rowsGap(rvp(10))
                .height(rvp(3 * 32 + 20))
              }


            }.layoutWeight(1)
          }.width('100%').alignItems(VerticalAlign.Top)

          Row({ space: rvp(18) }) {
            Text('备注信息').width(rvp(56)).fontSize(rvp(14)).fontWeight(500)
            TextArea({ placeholder: '请输入备注信息' })
              .textAreaStyles()
              .onChange((comment: string) => this.handleCommentChange(comment))
          }.width('100%').alignItems(VerticalAlign.Top)
        }
        .backgroundColor(Color.White)
        .alignItems(HorizontalAlign.Start)
        .padding(rvp(PADDING))

        Button('预约看房')
          .type(ButtonType.Normal)
          .width('100%')
          .height(rvp(42))
          .padding(rvp(13))
          .fontColor($r('app.color.white'))
          // .fontColor(Color.White)
          .fontSize(rvp(14))
          .backgroundColor('#24A17B')
          .borderRadius(rvp(2))
          .onClick(() => this.book())
      }.alignItems(HorizontalAlign.Start)
      .padding({ bottom: rvp(PADDING) })
    }
  }
}

@Styles
function pressedStyles() {
  .backgroundColor('#F6F6F6')
  // .backgroundColor(Color.Transparent)

}

@Extend(TextInput)
function textInputStyles() {
  .layoutWeight(1)
  .backgroundColor(Color.Transparent)
  .placeholderColor($r('app.color.gray'))
  .placeholderFont({ size: rvp(14) })
  .caretColor($r('app.color.gray'))
  .fontSize(rvp(14))
  .borderRadius(rvp(BORDER_RADIUS_S))
  // .stateStyles({
  //   pressed: pressedStyles,
  // })
  .padding(0)
}


@Extend(TextArea)
function textAreaStyles() {
  .layoutWeight(1)
  .backgroundColor('#F6F6F6F')
  .placeholderColor($r('app.color.gray'))
  .placeholderFont({ size: rvp(14) })
  .caretColor($r('app.color.gray'))
  .fontSize(rvp(14))
  .borderRadius(rvp(BORDER_RADIUS_S))
  .stateStyles({
    pressed: pressedStyles,
  })
  .padding(rvp(10))
  .height(rvp(60))
}


