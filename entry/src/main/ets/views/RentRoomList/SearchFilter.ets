import { getCityListApi, getDistrictListApi, getProvinceListApi } from '../../api/rentRoomList'
import { BORDER_RADIUS_S, PADDING } from '../../constants/size'
import {
  ICityItem,
  ICityList,
  IDistrictItem,
  IDistrictList,
  IProvinceItem,
  IProvinceList,
  IRentPriceItem,
  IRentPriceList,
  ISearchRoomListParams,
  ISortItem,
  ISortList
} from '../../model/RentRoomListData'
import rvp from '../../responsive/responsive'
import globalEmitter from '../../utils/emitter'

@Component
export default struct SearchFilter {
  @Prop searchTextList: string[] = ['位置', '支付方式', '租金', '排序']
  // 是否显示搜索区域
  @State isShowSearchArea: boolean = false
  // 当前选中的搜索文字
  // 第二种写法：使用下面定义的变量，在ShowSearchArea里调用handleSearchTextChange
  // @State currentSearchText: string = ''
  // 第一种写法 @Watch 监听currentSearchText的变化
  @Watch('handleSearchTextChange') @State currentSearchText: string = ''
  @State provinceList: IProvinceList = []
  @State provinceCode: string = ''
  @State cityList: ICityList = []
  @State cityCode: string = ''
  @State districtList: IDistrictList = []
  @State districtCode: string = ''
  // 点击查看房源时，才能更新的数据
  @State submitDistrictName: string = ''
  @State submitProvinceCode: string = ''
  @State submitCityCode: string = ''
  @State submitDistrictCode: string = ''
  // 支付方式列表
  @State paymentWayList: string[] = ['月付', '季付', '半年付', '年付']
  @State paymentWay: string = ''
  @State submitPaymentWayText: string = ''
  // 租金列表
  @State rentPriceList: IRentPriceList = [
    {
      id: 1,
      minRent: '0',
      maxRent: '0',
      text: '不限'
    },
    {
      id: 2,
      minRent: '0',
      maxRent: '1500',
      text: '1500元以下'
    },
    {
      id: 3,
      minRent: '1500',
      maxRent: '2500',
      text: '1500-2000元'
    },
    {
      id: 4,
      minRent: '2500',
      maxRent: '3500',
      text: '2500-3500元'
    },
    {
      id: 5,
      minRent: '3500',
      maxRent: '4500',
      text: '3500-4500元'
    },
    {
      id: 6,
      minRent: '4500',
      maxRent: '6000',
      text: '4500-6000元'
    },
    {
      id: 7,
      minRent: '6000',
      maxRent: '8000',
      text: '6000-8000元'
    },
    {
      id: 8,
      minRent: '8000',
      maxRent: '10000',
      text: '8000-10000元'
    },
    {
      id: 9,
      minRent: '10000',
      maxRent: '0',
      text: '10000元以上'
    },
  ]
  @State rentText: string = ''
  @State submitRentPriceText: string = ''
  // 排序列表
  @State sortList: ISortList = [
    {
      icon: $r('app.media.sort'),
      text: '综合排序',
      orderBy: '',
      orderType: ''
    },
    {
      icon: $r('app.media.rent'),
      text: '价格从低到高',
      orderBy: 'price',
      orderType: 'asc'
    },
    {
      icon: $r('app.media.rent'),
      text: '价格从高到低',
      orderBy: 'price',
      orderType: 'desc'
    },
    {
      icon: $r('app.media.area'),
      text: '面积从大到小',
      orderBy: 'area',
      orderType: 'desc'
    },
    {
      icon: $r('app.media.area'),
      text: '面积从小到大',
      orderBy: 'area',
      orderType: 'asc'
    }
  ]
  @State sortText: string = ''
  // 获取区县数据
  getDistrictList = async () => {
    this.districtList = await getDistrictListApi(this.cityCode)
    this.districtCode = this.districtCode || this.districtList[0].code // 默认选中第一个区县
    console.log(JSON.stringify(this.districtList));
  }
  // 获取城市数据
  getCityList = async () => {
    this.cityList = await getCityListApi(this.provinceCode)
    this.cityCode = this.cityCode || this.cityList[0].code // 默认选中第一个市
    this.getDistrictList()
    console.log(JSON.stringify(this.cityList));
  }
  // 获取省份数据
  getProvinceList = async () => {
    this.provinceList = await getProvinceListApi()
    this.provinceCode = this.provinceCode || this.provinceList[0].code // 默认选中第一个省
    this.getCityList()
    console.log(JSON.stringify(this.provinceList));
  }
  // 支付方式 ：重置
  resetPaymentWay = () => {
    this.paymentWay = ''
  }
  // 支付方式：查看房源
  submitPaymentWay = () => {
    this.submitPaymentWayText = this.paymentWay
    this.HideSearchArea()
    const searchOptions: Partial<ISearchRoomListParams> = {
      paymentType: this.submitPaymentWayText
    }
    globalEmitter.emit('search', searchOptions)
  }

  handleSearchTextChange() {
    if (this.currentSearchText === '位置') {
      this.provinceCode = this.submitProvinceCode
      this.cityCode = this.submitCityCode
      this.districtCode = this.submitDistrictCode
      this.getProvinceList()
    } else if (this.currentSearchText === '支付方式') {
      this.paymentWay = this.submitPaymentWayText
    } else if (this.currentSearchText === '租金') {
      this.rentText = this.submitRentPriceText
    }
  }

  @Builder
  positionBuilder() {
    // Text('位置')
    // Text('位置')
    Row() {
      List() {
        ForEach(this.provinceList, (province: IProvinceItem) => {
          ListItem() {
            Text(province.name)
              .fontSize(rvp(12))
              .fontColor(this.provinceCode === province.code ? $r('app.color.primary') : $r('app.color.black'))
          }.height(rvp(30)).align(Alignment.Start).padding({ left: rvp(PADDING), right: rvp(PADDING) })
          .onClick(() => {
            this.provinceCode = province.code
            this.cityCode = ''
            this.districtCode = ''
            this.getCityList()
          })
        }, (province: IProvinceItem) => province.code)
      }.width(rvp(120)).height('100%').backgroundColor($r('app.color.bg_gray')).scrollBar(BarState.Off)

      List() {
        ForEach(this.cityList, (city: ICityItem) => {
          ListItem() {
            Text(city.name)
              .fontSize(rvp(12))
              .fontColor(this.cityCode === city.code ? $r('app.color.primary') : $r('app.color.black'))
          }.height(rvp(30)).align(Alignment.Start).padding({ left: rvp(PADDING), right: rvp(PADDING) })
          .onClick(() => {
            this.cityCode = city.code
            this.districtCode = ''
            this.getDistrictList()
          })
        }, (city: ICityItem) => city.code)
      }.width(rvp(120)).height('100%').backgroundColor('#EBEBEB').scrollBar(BarState.Off)

      List() {
        ForEach(this.districtList, (district: IDistrictItem) => {
          ListItem() {
            Text(district.name)
              .fontSize(rvp(12))
              .fontColor(this.districtCode === district.code ? $r('app.color.primary') : $r('app.color.black'))
          }.height(rvp(30)).align(Alignment.Start).padding({ left: rvp(PADDING), right: rvp(PADDING) })
          .onClick(() => {
            this.districtCode = district.code
          })
        }, (district: IDistrictItem) => district.code)
      }.width(rvp(120)).height('100%').backgroundColor('#E6E6E6').scrollBar(BarState.Off)

    }.height(rvp(240)).width('100%')

    Row({ space: rvp(22) }) {
      Button('重置')
        .type(ButtonType.Normal)
        .fontSize(rvp(12))
        .fontColor($r('app.color.gray_second'))
        .width(rvp(95))
        .height(rvp(26))
        .borderRadius(rvp(BORDER_RADIUS_S))
        .backgroundColor('#F0F0F0')
        .onClick(this.resetPosition)
      Button('查看房源')
        .type(ButtonType.Normal)
        .fontSize(rvp(12))
        .fontColor($r('app.color.white'))
        .width(rvp(211))
        .height(rvp(26))
        .borderRadius(rvp(BORDER_RADIUS_S))
        .backgroundColor('#67C0A8')
        .onClick(this.submitPosition)
    }.width('100%').height(rvp(58)).justifyContent(FlexAlign.Center)
  }

  @Builder
  paymentWayBuilder() {
    Row() {
      ForEach(this.paymentWayList, (paymentWay: string) => {
        Text(paymentWay)
        // .width(rvp(70))
        // .height(rvp(26))
        // .borderRadius(rvp(BORDER_RADIUS_S))
        // .backgroundColor(this.paymentWay === paymentWay ? '#67C0A8' : $r('app.color.bg_gray'))
        // .fontSize(rvp(12))
        // .fontColor(this.paymentWay === paymentWay ? $r('app.color.white') : $r('app.color.gray_second'))
        // .textAlign(TextAlign.Center)
          .textExtends(this.paymentWay === paymentWay, 70)
          .onClick(() => {
            this.paymentWay = paymentWay
          })
      }, (paymentWay: string) => paymentWay)
    }.width('100%')
    .padding(rvp(PADDING))
    .justifyContent(FlexAlign.SpaceBetween)

    Row({ space: rvp(22) }) {
      Button('重置')
        .type(ButtonType.Normal)
        .fontSize(rvp(12))
        .fontColor($r('app.color.gray_second'))
        .width(rvp(95))
        .height(rvp(26))
        .borderRadius(rvp(BORDER_RADIUS_S))
        .backgroundColor('#F0F0F0')
        .onClick(this.resetPaymentWay)
      Button('查看房源')
        .type(ButtonType.Normal)
        .fontSize(rvp(12))
        .fontColor($r('app.color.white'))
        .width(rvp(211))
        .height(rvp(26))
        .borderRadius(rvp(BORDER_RADIUS_S))
        .backgroundColor('#67C0A8')
        .onClick(this.submitPaymentWay)
    }.width('100%').height(rvp(58)).justifyContent(FlexAlign.Center)

  }

  // 租金：重置
  resetRentPrice = () => {
    this.rentText = ''
  }
  // 租金：查看房源
  submitRentPrice = () => {
    // 更新数据
    this.submitRentPriceText = this.rentText
    // 隐藏
    this.HideSearchArea()
    // 触发搜索
    // 检查当前 rent 对象的 text 是否和用户选择的 this.rentText 相同。
    const rent = this.rentPriceList.find(rent => rent.text === this.rentText)
    const rentOptions: Partial<ISearchRoomListParams> = {
      minRent: rent?.minRent,
      maxRent: rent?.maxRent
    }
    globalEmitter.emit('search', rentOptions)
  }

  @Builder
  rentPriceBuilder() {
    Grid() {
      ForEach(this.rentPriceList, (rentPrice: IRentPriceItem) => {
        GridItem() {
          Text(rentPrice.text)
          // .width(rvp(70))
          // .height(rvp(26))
          // .borderRadius(rvp(BORDER_RADIUS_S))
          // .backgroundColor(this.paymentWay === paymentWay ? '#67C0A8' : $r('app.color.bg_gray'))
          // .fontSize(rvp(12))
          // .fontColor(this.paymentWay === paymentWay ? $r('app.color.white') : $r('app.color.gray_second'))
          // .textAlign(TextAlign.Center)
            .textExtends(this.rentText === rentPrice.text, 95)
            .onClick(() => {
              // this.paymentWay = paymentWay
              this.rentText = rentPrice.text
            })
        }
      }, (rentPrice: IRentPriceItem) => rentPrice.id + '')
    }
    .width('100%')
    .padding(rvp(PADDING))
    // .justifyContent(FlexAlign.SpaceBetween)
    .columnsTemplate('1fr 1fr 1fr')
    .rowsGap(rvp(8))
    .height(rvp(194 - 58 - 16)) // -58是减重置的这个row的高度，-16是上面的padding

    Row({ space: rvp(22) }) {
      Button('重置')
        .type(ButtonType.Normal)
        .fontSize(rvp(12))
        .fontColor($r('app.color.gray_second'))
        .width(rvp(95))
        .height(rvp(26))
        .borderRadius(rvp(BORDER_RADIUS_S))
        .backgroundColor('#F0F0F0')
        .onClick(this.resetRentPrice)
      Button('查看房源')
        .type(ButtonType.Normal)
        .fontSize(rvp(12))
        .fontColor($r('app.color.white'))
        .width(rvp(211))
        .height(rvp(26))
        .borderRadius(rvp(BORDER_RADIUS_S))
        .backgroundColor('#67C0A8')
        .onClick(this.submitRentPrice)
    }.width('100%').height(rvp(58)).justifyContent(FlexAlign.Center)

  }

  @Builder
  orderBuilder() {
    Column() {
      ForEach(this.sortList, (sort: ISortItem) => {
        Row() {
          // Image(sort.icon).width(rvp(16)).height(rvp(16))
          Image(sort.icon)
            .imageStyles(16, 16)
            .fillColor(this.sortText === sort.text ? '#67C0A8' : $r('app.color.gray_second'))
          Text(sort.text)
            .fontSize(rvp(12))
            .fontColor(this.sortText === sort.text ? '#67C0A8' : $r('app.color.gray_second'))
        }
        .height(rvp(34))
        .onClick(() => {
          this.sortText = sort.text
          const sortOptions: Partial<ISearchRoomListParams> = {
            orderBy: sort.orderBy,
            orderType: sort.orderType
          }
          globalEmitter.emit('search', sortOptions)
          this.HideSearchArea()
        })
      }, (sort: ISortItem) => sort.text)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .padding({ left: rvp(32), bottom: rvp(PADDING) })
  }

  getSearchText = (text: string) => {
    if (text === '位置') {
      return this.submitDistrictName || text
    } else if (text === '支付方式') {
      return this.submitPaymentWayText || text
    } else if (text === '租金') {
      return this.submitRentPriceText || text
    } else {
      // return text
      return this.sortText || text
    }
  }
  getSearchTextColor = (text: string) => {
    if (text === '位置') {
      return this.submitDistrictName ? $r('app.color.primary') : '#333333'
    } else if (text === '支付方式') {
      return this.submitPaymentWayText ? $r('app.color.primary') : '#333333'
    } else if (text === '租金') {
      return this.submitRentPriceText ? $r('app.color.primary') : '#333333'
    } else {
      // return text
      return this.sortText ? $r('app.color.primary') : '#333333'
    }
  }
  // 设置显示搜索区域
  ShowSearchArea = (text: string) => {
    // this.isShowSearchArea = true
    // 点击相同的取反，点击不同的要显示
    if (this.currentSearchText === text) {
      // // this.isShowSearchArea = !this.isShowSearchArea
      // this.isShowSearchArea = false
      // this.currentSearchText = ''
      this.HideSearchArea() // 隐藏搜索区域
      return
    }
    this.isShowSearchArea = true
    this.currentSearchText = text
    // // 第一种写法 @Watch 监听currentSearchText的变化
    // // 第二种写法：除了有监视以外的，也能够在ShowSearchArea自动调，点击“位置”同样能获得数据
    // this.handleSearchTextChange()
  }
  // 设置隐藏搜索区域
  HideSearchArea = () => {
    this.isShowSearchArea = false
    this.currentSearchText = ''
  }
  // 重置位置功能
  resetPosition = () => {
    this.provinceCode = this.provinceList[0].code
    this.cityCode = ''
    this.districtCode = ''
    this.getCityList()
  }
  // 位置：查看房源
  submitPosition = () => {
    this.HideSearchArea()
    // 搜索房源的列表（待完成）
    this.submitDistrictName =
      this.districtList.find((district: IDistrictItem) => district.code === this.districtCode)!.name
    this.submitProvinceCode = this.provinceCode
    this.submitCityCode = this.cityCode
    this.submitDistrictCode = this.districtCode
    // 触发定义式事件search
    const searchOptions: Partial<ISearchRoomListParams> = {
      provinceCode: this.submitProvinceCode,
      cityCode: this.submitCityCode,
      districtCode: this.submitDistrictCode,
    }
    globalEmitter.emit('search', searchOptions)
  }

  build() {
    Column() {
      Row() {
        ForEach(this.searchTextList, (text: string) => {
          Row({ space: rvp(6) }) {
            Text(this.getSearchText(text))
              .fontSize(rvp(14))
              .fontColor(this.getSearchTextColor(text))
              .constraintSize({
                maxWidth: rvp(56),
              })
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
            // Image($r('app.media.arrow_down_3'))
            Image(this.currentSearchText === text ? $r('app.media.arrow_down_3_active_png') :
              $r('app.media.arrow_down_3'))
              .width(rvp(6))
              .height(rvp(3))
              .objectFit(ImageFit.Fill)
            // }.onClick(this.ShowSearchArea) // 报错，函数没有返回值
            // 给回调函数传递参数，需要再多包裹一层函数，内部函数写成调用形式，可以传递参数
          }.onClick(() => this.ShowSearchArea(text))
        }, (text: string) => text)
        // Row({ space: rvp(6) }) {
        //   Text('位置')
        //     .fontSize(rvp(14))
        //   Image($r('app.media.arrow_down_3'))
        //     .width(rvp(6))
        //     .height(rvp(3))
        //     .objectFit(ImageFit.Fill)
        // }
        //
        // Row({ space: rvp(6) }) {
        //   Text('户型')
        //     .fontSize(rvp(14))
        //   Image($r('app.media.arrow_down_3'))
        //     .width(rvp(6))
        //     .height(rvp(3))
        //     .objectFit(ImageFit.Fill)
        // }
        //
        // Row({ space: rvp(6) }) {
        //   Text('租金')
        //     .fontSize(rvp(14))
        //   Image($r('app.media.arrow_down_3'))
        //     .width(rvp(6))
        //     .height(rvp(3))
        //     .objectFit(ImageFit.Fill)
        // }
        //
        // Row({ space: rvp(6) }) {
        //   Text('排序')
        //     .fontSize(rvp(14))
        //   Image($r('app.media.arrow_down_3'))
        //     .width(rvp(6))
        //     .height(rvp(3))
        //     .objectFit(ImageFit.Fill)
        // }

      }
      .width('100%')
      .height(rvp(44))
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({ left: rvp(PADDING), right: rvp(PADDING) })
      .backgroundColor($r('app.color.white'))

      if (this.isShowSearchArea) {
        Column() {
          if (this.currentSearchText === '位置') {
            this.positionBuilder()
          } else if (this.currentSearchText === '支付方式') {
            this.paymentWayBuilder()
          } else if (this.currentSearchText === '租金') {
            this.rentPriceBuilder()
          } else if (this.currentSearchText === '排序') {
            this.orderBuilder()
          }
          // }.width('100%').height(rvp(300)).backgroundColor(Color.White)
        }.width('100%').backgroundColor(Color.White)
        .border({ width: rvp(1), color: Color.Blue })

        Column() {
        }
        .width('100%')
        .height(rvp(300))
        .layoutWeight(1)
        .backgroundColor('rgba(0, 0, 0, 0.70)')
        .border({ width: rvp(1), color: Color.Yellow })
        .onClick(this.HideSearchArea)
      }

    }
    // .width('100%') // 设置高度100%，占满屏幕，不能滑动
    .height(this.isShowSearchArea ? '100%' : rvp(88))
    .margin({ top: rvp(44) })
    .border({ width: rvp(1), color: Color.Red })
  }
}

@Extend(Text)
function textExtends(isActive: boolean, width: number) {
  .width(rvp(width))
  .height(rvp(26))
  .borderRadius(rvp(BORDER_RADIUS_S))
  .backgroundColor(isActive ? '#67C0A8' : $r('app.color.bg_gray'))
  .fontSize(rvp(12))
  .fontColor(isActive ? $r('app.color.white') : $r('app.color.gray_second'))
  .textAlign(TextAlign.Center)
}

@Extend(Image)
function imageStyles(width: number, height: number) {
  .width(rvp(width))
  .height(rvp(height))
}