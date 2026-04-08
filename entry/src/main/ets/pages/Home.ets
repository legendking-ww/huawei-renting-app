import { getHomeDataApi } from '../api/home';
import BannerListDataSource, { IColor, INavList, IPlanList, ITileList } from '../model/HomeData';
import SwiperLayout from '../views/Home/SwiperLayout';
import { JSON } from '@kit.ArkTS';
import SearchBar from '../views/Home/SearchBar';
import NavList from '../views/Home/NavList';
import TileList from '../views/Home/TileList';
import PlanList from '../views/Home/PlanList';
import { PADDING } from '../constants/size';
import Ad from '../views/Home/Ad';
import RoomRecommend from '../views/Home/RoomRecommend';
import ScrollContainer from '../components/ScrollContainer';
import rvp from '../responsive/responsive';

@Component
export default struct Home {
  // @State bannerList: IBannerList = []
  @State bannerList: BannerListDataSource = new BannerListDataSource();
  @State navList: INavList = []
  @State tileList: ITileList = []
  @State planList: IPlanList = []
  @State adPicture: string = ''
  // 储存滚动距离
  scrollY: number = 0
  @State bgColor: string = 'rgb(255,255,255,0)'
  @State fontColor: string = 'rgb(255,255,255)'
  // 处理滚动
  handleScroll = (xoffset: number, yoffset: number) => {
    console.log(`xoffset:${xoffset} yoffset:${yoffset}`)
    this.scrollY += yoffset;
    console.log(this.scrollY + '')
    if (this.scrollY < 0) {
      this.scrollY = 0
    }
    this.calcColor()
  }
  // // 处理颜色，无渐变
  calcColor = () => {
    // 当滚动距离超过10像素时
    if (this.scrollY > 10) {
      // 设置背景为不透明白色（rgba格式，透明度为1，1表示不透明，0表示完全透明。）
      this.bgColor = 'rgba(255,255,255,1)'
      // 设置字体颜色为黑色
      this.fontColor = 'rgb(0,0,0)' // 黑色字体
    } else {
      // 当滚动距离小于等于10像素时
      // 设置背景为完全透明白色（rgba格式，透明度为0，1表示不透明，0表示完全透明。）
      this.bgColor = 'rgba(255,255,255,0)'
      // 设置字体颜色为白色
      this.fontColor = 'rgb(255,255,255)' // 白色字体
    }
  }

  // // 处理颜色，带有渐变效果
  // calcColor = () => {
  //   // 定义最大滚动距离，超过此距离后颜色变化达到最大值
  //   const maxScroll = 100;
  //   // 计算渐变比例t：当前滚动距离与最大滚动距离的比值，限制在0到1之间
  //   // 当scrollY小于maxScroll时，t从0线性增加到1；超过maxScroll时，t保持为1
  //   const t = Math.min(this.scrollY / maxScroll, 1);
  //
  //   // 计算背景颜色的透明度alpha值
  //   // 透明度与滚动比例t成正比：滚动越多，背景越不透明
  //   const alpha = t;
  //   // 设置背景颜色为白色，透明度随滚动距离渐变（从完全透明到完全不透明）
  //   this.bgColor = `rgba(255,255,255,${alpha})`;
  //
  //   // 计算字体颜色：基于阈值进行切换（当滚动超过50%时切换颜色）
  //   // 当滚动比例t大于0.5（即滚动距离超过50px）时使用黑色，否则使用白色
  //   const fontColorValue = t > 0.5 ? 0 : 255; // 0代表黑色，255代表白色
  //   // 设置字体颜色（RGB值三个通道相同，生成灰度颜色）
  //   this.fontColor = `rgb(${fontColorValue}, ${fontColorValue}, ${fontColorValue})`;
  // }

  // 生命周期函数：初始化渲染时调用
  aboutToAppear(): void {
    this.getHomeData()
  }

  // 组件创建时调用
  async getHomeData() {
    const homeData = await getHomeDataApi() // 调用调用获取首页数据接口，await 表示等待数据接口返回数据
    console.log(JSON.stringify(homeData)) // 打印输出日志信息
    // this.bannerList = homeData.bannerList
    this.bannerList.setList(homeData.bannerList)
    this.navList = homeData.navList
    this.tileList = homeData.tileList
    this.planList = homeData.planList
    this.adPicture = homeData.adPicture
  }

  @Builder
  navBuilder($$: IColor) {
    // SearchBar({ bgColor: $$.bgColor, fontColor: $$.fontColor })
    SearchBar({ fontColor: $$.fontColor })
  }

  @Builder
  contentBuilder() {
    SwiperLayout({ bannerList: this.bannerList })
    Column() {
      NavList({ navList: this.navList })
      TileList({ tileList: this.tileList })
      PlanList({ planList: this.planList })
      Ad({ adPicture: this.adPicture })
    }.width('100%').padding({ left: rvp(PADDING), right: rvp(PADDING) })

    RoomRecommend()
  }

  build() {
    ScrollContainer({
      contentBuilderParam: () => {
        this.contentBuilder() // 箭头函数的this指向的是宿主对象
      },
      navBuilderParam: this.navBuilder // this 指向子组件实例
    })
    // Stack({ alignContent: Alignment.TopStart }) {
    //   Scroll() {
    //     Column() {
    //       SwiperLayout({ bannerList: this.bannerList })
    //       Column() {
    //         NavList({ navList: this.navList })
    //         TileList({ tileList: this.tileList })
    //         PlanList({ planList: this.planList })
    //         Ad({ adPicture: this.adPicture })
    //       }.width('100%').padding({ left: PADDING, right: PADDING })
    //
    //       RoomRecommend()
    //     }.width('100%')
    //   }
    //   .width('100%')
    //   .height('100%')
    //   .scrollBar(BarState.Off)
    //   .align(Alignment.TopStart)
    //   .onDidScroll(this.handleScroll)
    //
    //   // SearchBar()
    //   //   .width('100%')
    //   //   // .border({width: 1, color: Color.Pink})
    //   SearchBar({ bgColor: this.bgColor, fontColor: this.fontColor })
    // }

  }
}