import { getRoomDetailApi } from '../../api/rentRoomDetail'
import ScrollContainer from '../../components/ScrollContainer'
import { BORDER_RADIUS_S, PADDING } from '../../constants/size'
import { ITagList } from '../../model/HomeData'
import {
  IDiscountsList,
  IDistanceInfo,
  IHouseholdList,
  IMetaInfoList,
  IParams,
  IRentInfoList,
  IRentRoomDetail,
  IRentTerm,
  IRoomName,
  ISupportList
} from '../../model/RentRoomDetailData'
import rvp from '../../responsive/responsive'
import Book from '../../views/RentRoomDetail/Book'
import BookInfo from '../../views/RentRoomDetail/BookInfo'
import DiscountsList from '../../views/RentRoomDetail/DiscountsList'
import HouseholdItem from '../../views/RentRoomDetail/HouseholdItem'
import MetaInfo from '../../views/RentRoomDetail/MetaInfo'
import NavBar from '../../views/RentRoomDetail/NavBar'
import NavSwiper from '../../views/RentRoomDetail/NavSwiper'
import RentInfo from '../../views/RentRoomDetail/RentInfo'
import RentPrice from '../../views/RentRoomDetail/RentPrice'
import RentTerm from '../../views/RentRoomDetail/RentTerm'
import SupportList from '../../views/RentRoomDetail/SupportList'
import TagList from '../../views/RentRoomDetail/TagList'

@Entry
@Component
struct RentRoomDetail {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  @State room: IRentRoomDetail = {
    "houseTitle": "",
    "address": "",
    "rentPriceUnit": "",
    "housePicture": [],
    "tags": [],
    "rentPriceUnitListing": "",
    "rentPriceListing": '',
    "distanceInfo": {
      "distance": '',
      "line": '',
      "name": '',
    },
    "rentTerm": {
      "checkInTime": "",
      "term": "",
      "kitchen": "",
      "lift": "",
      "seeTime": "",
      "year": "",
      "renovation": "",
      "grounding": "",
      "heating": "",
      "green": "",
      "protection": "",
      "house": ""
    },
    "metaInfo": [],
    "id": "",
    "rentArea": "",
    "discounts": [],
    "householdItem": [],
    "support": [],
    "rentInfo": []
  }
  // 房间名列表
  @State roomNameList: IRoomName[] = []
  // 房间图片列表
  @State roomPictureList: string[] = []
  // 打折
  @State discountsList: IDiscountsList = []
  // 地铁
  @State metaInfoList: IMetaInfoList = []
  @State distanceInfo: IDistanceInfo = {
    distance: '',
    line: '',
    name: ''
  }
  // 标签
  @State tagList: ITagList = []
  // 租房信息
  @State rentTerm: IRentTerm = {
    "checkInTime": "",
    "term": "",
    "kitchen": "",
    "lift": "",
    "seeTime": "",
    "year": "",
    "renovation": "",
    "grounding": "",
    "heating": "",
    "green": "",
    "protection": "",
    "house": ""
  }
  // 租客信息
  @State rentInfoList: IRentInfoList = []
  // 物品配置
  @State householdList: IHouseholdList = []
  // 租住服务与保障
  @State supportList: ISupportList = []
  @State visible: boolean = false

  async getRoomDetail() {
    const params = this.getUIContext().getRouter().getParams() as IParams
    const result = await getRoomDetailApi(params.id || 'BJ1827549448671068160')

    // const result = await getRoomDetailApi('BJ1827549448671068160')

    console.log(JSON.stringify(result) + 'result')
    this.room = result

    // 使用 map 方法遍历 housePicture 数组，为每个元素创建一个新的 IRoomName 对象
    // 并将结果赋值给 roomNameList 状态变量
    this.roomNameList = this.room.housePicture.map(item => {
      // 创建一个 IRoomName 类型的对象，包含空间名称和图片数量
      const roomName: IRoomName = {
        spaceName: item.spaceName, // 从当前 housePicture 项中获取空间名称
        total: item.picList.length   // 获取当前空间图片列表的长度（即图片数量）
      }
      return roomName // 返回构建好的 roomName 对象
    })
    console.log(JSON.stringify(this.roomNameList) + 'this.roomNameList')

    // 使用 reduce 方法将 housePicture 数组中所有 picList 合并成一个字符串数组
    // 并将结果赋值给 roomPictureList 状态变量
    this.roomPictureList = result.housePicture.reduce((p: string[], c) => {
      // p 是累积器（初始为空数组），c 是当前处理的 housePicture 项
      // 使用 concat 方法将当前项的 picList 合并到累积器中
      return p.concat(c.picList)
    }, []) // 初始值为空字符串数组
    console.log(JSON.stringify(this.roomPictureList) + 'this.roomPictureList')
    // this.discountsList = this.room.discounts
    this.discountsList = result.discounts
    this.metaInfoList = result.metaInfo
    this.distanceInfo = result.distanceInfo
    this.tagList = result.tags
    this.rentTerm = result.rentTerm
    this.rentInfoList = result.rentInfo
    this.householdList = result.householdItem
    this.supportList = result.support


  }

  // 生命周期函数：初始化渲染时调用
  aboutToAppear(): void {
    console.log('aboutToAppear')
    this.getRoomDetail()
  }

  @Builder
  navBuilder() {
    NavBar({ title: this.room?.houseTitle || '房间详情' })
  }

  @Builder
  contentBuilder() {
    Column() {
      NavSwiper({ roomNameList: this.roomNameList, roomPictureList: this.roomPictureList })
    }
    .width('100%')
    .padding({
      // left: rvp(PADDING),
      right: rvp(PADDING),
      top: rvp(44) + this.windowTopHeight,
      // bottom: rvp(PADDING)
    })

    Column() {
      RentPrice({ rentPriceUnitListing: this.room.rentPriceUnitListing, rentPriceUnit: this.room.rentPriceUnit })
      DiscountsList({ discountsList: this.discountsList })
      MetaInfo({ metaInfoList: this.metaInfoList, distanceInfo: this.distanceInfo })
      TagList({ tagList: this.tagList })
      RentTerm({ rentTerm: this.rentTerm })
      RentInfo({ rentInfoList: this.rentInfoList })
      HouseholdItem({ householdList: this.householdList })
      SupportList({ supportList: this.supportList })
      Button('查看全部内容')
        .type(ButtonType.Normal)
        .width('100%')
        .height(rvp(44))
        .fontSize(rvp(12))
        .fontColor('#ABA9AC')
        .margin({ top: rvp(25) })
        .backgroundColor($r('app.color.white'))
        .border({ width: 1, color: '#F5F5F5', radius: rvp(BORDER_RADIUS_S) })
    }
    .width('100%')
    .padding({
      left: rvp(PADDING),
      right: rvp(PADDING),
      // top: rvp(44) + this.windowTopHeight,
      bottom: rvp(PADDING)
    })
  }

  build() {
    Stack() {
      ScrollContainer({
        navBuilderParam: this.navBuilder,
        contentBuilderParam: () => {
          this.contentBuilder()
        }
      })
      Book({ visible: $visible })
      // Drawer({ visible: $visible }) {
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      //   Text('xxxxxxxxxxxxxxxxxxxxxxx')
      // }
      BookInfo({ visible: $visible })
    }.height('100%').alignContent(Alignment.Bottom)
  }
}
