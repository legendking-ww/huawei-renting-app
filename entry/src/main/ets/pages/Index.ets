import rvp from '../responsive/responsive';
import Discover from './Discover';
import Home from './Home';
import My from './My';
import See from './See';
import Service from './Service';
import { window } from '@kit.ArkUI';

// 必须放在入口页面
// https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-persiststorage#从appstorage中访问persistentstorage初始化的属性
PersistentStorage.persistProp('token', '')

interface IState {
  currentIndex: number
}

@Entry
@Component
struct Index {
  @StorageProp('windowBottomHeight') windowBottomHeight: number = 0
  @State currentIndex: number = 0;
  // 设置 window 状态栏颜色
  setWindowStatusColor = async (color: string) => {
    const windowClass = await window.getLastWindow(getContext())
    windowClass.setWindowSystemBarProperties({
      statusBarContentColor: color
    })
  }

  aboutToAppear(): void {
    this.setWindowStatusColor('#000000')
    const params = this.getUIContext().getRouter().getParams() as IState
    if (params) {
      this.currentIndex = params.currentIndex
    }
  }

  @Builder
  TabBuilder(index: number, text: string, icon: Resource, activeIcon: Resource) {
    Column() {
      Image(this.currentIndex == index ? activeIcon : icon).width(rvp(28))
      Text(text).height(rvp(15)).fontSize(rvp(10))
    }.width('100%').height('100%').justifyContent(FlexAlign.Center)
  }

  build() {
    Column() {
      Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) {

        TabContent() {
          Home()
        }.tabBar(this.TabBuilder(0, '首页', $r('app.media.tabbar_home'), $r('app.media.tabbar_home_active')))


        TabContent() {
          See()
        }.tabBar(this.TabBuilder(1, '想看', $r('app.media.tabbar_see'), $r('app.media.tabbar_see_active')))

        TabContent() {
          Service()
        }.tabBar(this.TabBuilder(2, '服务', $r('app.media.tabbar_service'), $r('app.media.tabbar_service_active')))

        TabContent() {
          Discover()
        }.tabBar(this.TabBuilder(3, '发现', $r('app.media.tabbar_discover'), $r('app.media.tabbar_discover_active')))

        TabContent() {
          My()
        }.tabBar(this.TabBuilder(4, '我的', $r('app.media.tabbar_my'), $r('app.media.tabbar_my_active')))

      }
      .barHeight(rvp(50) + this.windowBottomHeight) // 设置导航栏的高度
      .scrollable(false) // 禁用滚动
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.white'))
      // onChange事件：当标签页切换时触发，更新currentIndex的值
      .onChange((index) => {
        this.currentIndex = index
        this.setWindowStatusColor(index == 0 ? '#ffffff' : '#000000')
        // if (index === 0) {
        //   this.setWindowStatusColor("#ffffff") // 首页的状态栏颜色设置为白色
        // } else {
        //   this.setWindowStatusColor("#000000") // 想看页面的状态栏颜色设置为黑色
        // }

      })
    }.height('100%')

  }
}
