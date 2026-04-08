import { getDiscoverDataApi } from '../api/discover';
import ScrollContainer from '../components/ScrollContainer';
import { PADDING } from '../constants/size';
import { IBenefitsList, IDanMuList, IPostZone } from '../model/DiscoverData';
import rvp from '../responsive/responsive';
import Ad from '../views/Discover/Ad';
import BannerScroll from '../views/Discover/BannerScroll';
import Bg from '../views/Discover/Bg';
import NavBar from '../views/Discover/NavBar';
import Welfare from '../views/Discover/Welfare';

@Component
export default struct Discover {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  @State danMuList1: IDanMuList = []
  @State danMuList2: IDanMuList = []
  @State postZone: IPostZone = {
    "mainPost": {
      "followerNum": 0,
      "title": '',
      "userAvatar": '',
      "userName": '',
      "postContent": '',
    },
    "contentBlockList": []
  }
  @State benefits: IBenefitsList = []

  // 生命周期函数，初始化渲染时调用
  aboutToAppear(): void {
    this.getDiscoverData()
  }

  // 获取发现页面数据的函数
  async getDiscoverData() {
    const discoverData = await getDiscoverDataApi()
    console.log(JSON.stringify(discoverData) + '111')
    this.danMuList1 = discoverData.danMuList1
    this.danMuList2 = discoverData.danMuList2
    this.postZone = discoverData.postZone
    this.benefits = discoverData.benefits
  }

  @Builder
  navBuilder() {
    // Text("navBar");
    NavBar()
  }

  @Builder
  contentBuilder() {
    // Text("content");
    Stack() {
      Bg()
      Column() {
        Text('与100万用户发现生活')
          .margin({ top: rvp(44), left: rvp(16), right: rvp(16) }).fontSize(rvp(14)).fontWeight(500)
        Column({ space: rvp(16) }) {
          BannerScroll({ bannerList: this.danMuList1 })
          BannerScroll({ bannerList: this.danMuList2 })
        }.width('100%').margin({ top: rvp(20) })

        Ad({ postZone: this.postZone })
        Welfare({ benefits: this.benefits })
      }.alignItems(HorizontalAlign.Start)
      .padding({ top: this.windowTopHeight, left: rvp(PADDING), right: rvp(PADDING) })
      .width('100%')

    }.alignContent(Alignment.TopStart).backgroundColor($r('app.color.bg_gray_second'))
  }

  build() {
    ScrollContainer({
      // contentBuilderParam: this.contentBuilder,
      contentBuilderParam: () => {
        this.contentBuilder() // 箭头函数的this指向的是宿主对象
      },
      navBuilderParam: this.navBuilder // this 指向子组件实例
    })
  }
}
