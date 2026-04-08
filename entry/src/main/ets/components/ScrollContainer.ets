import { IColor } from '../model/HomeData'
import { window } from '@kit.ArkUI'

@Component
export default struct ScrollContainer {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  @BuilderParam navBuilderParam: ($$: IColor) => void = this.defaultBuilder
  // 使用@BuilderParam 装饰器声明内容区域，构建函数参数
  // 允许父组件传入自定义的内容区域构建逻辑
  // 使用自定义函数构建函数初始化
  @BuilderParam contentBuilderParam: () => void = this.defaultBuilder
  // 储存滚动距离
  scrollY: number = 0
  @State bgColor: string = 'rgb(255,255,255,0)'
  @State fontColor: string = 'rgb(255,255,255)'
  // 设置 window 状态栏颜色
  setWindowStatusColor = async () => {
    // 获取当前窗口实例
    const windowClass = await window.getLastWindow(getContext())
    // 设置系统状态栏和导航栏的颜色属性
    windowClass.setWindowSystemBarProperties({
      statusBarContentColor: this.fontColor, // 设置状态栏文字颜色
      navigationBarContentColor: this.fontColor  // 设置导航栏文字颜色
    })
  }

  @Builder
  defaultBuilder() {
  }

  // 处理滚动
  handleScroll = (xoffset: number, yoffset: number) => {
    console.log(`xoffset:${xoffset} yoffset:${yoffset}`)
    this.scrollY += yoffset;
    console.log(this.scrollY + '')
    if (this.scrollY < 0) {
      this.scrollY = 0
    }
    this.calcColor()
    this.setWindowStatusColor()
  }
  // // 处理颜色，无渐变
  calcColor = () => {
    // 当滚动距离超过10像素时
    if (this.scrollY > 10) {
      // 设置背景为不透明白色（rgba格式，透明度为1，1表示不透明，0表示完全透明。）
      this.bgColor = 'rgba(255,255,255,1)'
      // 设置字体颜色为黑色
      // this.fontColor = 'rgb(0,0,0)' // 黑色字体
      this.fontColor = '#000000'
    } else {
      // 当滚动距离小于等于10像素时
      // 设置背景为完全透明白色（rgba格式，透明度为0，1表示不透明，0表示完全透明。）
      this.bgColor = 'rgba(255,255,255,0)'
      // 设置字体颜色为白色
      // this.fontColor = 'rgb(255,255,255)' // 白色字体
      this.fontColor = '#ffffff'
    }
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Scroll() {
        Column() {
          // SwiperLayout({bannerList:this.bannerList})
          // Column(){
          //   NavList({navList:this.navList})
          //   TileList({tileList:this.tileList})
          //   PlanList({planList:this.planList})
          //   Ad({adPicture:this.adPicture})
          // }.width('100%').padding({left: PADDING, right: PADDING})
          // RoomRecommend()
          this.contentBuilderParam()
        }.width('100%')
      }
      .width('100%')
      .height('100%')
      .scrollBar(BarState.Off)
      .align(Alignment.TopStart)
      .onDidScroll(this.handleScroll)

      // .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: true }) // ✅ 使用 edgeEffect 实现橡皮筋回弹
      // SearchBar()
      //   .width('100%')
      //   // .border({width: 1, color: Color.Pink})
      // SearchBar({ bgColor: this.bgColor, fontColor: this.fontColor })
      Column() {
        // 渲染头部导航
        // 调用导航看构建函数，传递颜色参数
        // 这里传递的参数是单个对象参数，所以使用{}包裹
        // this.navBuilderParam({ bgColor: this.bgColor, fontColor: this.fontColor })
        this.navBuilderParam({ fontColor: this.fontColor })
      }.backgroundColor(this.bgColor).padding({ top: this.windowTopHeight })
    }
  }
}