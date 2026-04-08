import { getServiceDataApi } from '../api/service';
import ScrollContainer from '../components/ScrollContainer';
import { PADDING } from '../constants/size';
import { IColor } from '../model/HomeData';
import { ICleaningServiceInfoList, IHomeServiceList, IServiceActivity, IVipServiceList } from '../model/ServiceData';
import rvp from '../responsive/responsive';
import Bg from '../views/Service/Bg';
import DomesticService from '../views/Service/DomesticService';
import NavBar from '../views/Service/NavBar';
import ServiceCalendar from '../views/Service/ServiceCalendar';
import ServiceTabs from '../views/Service/ServiceTabs';
import VIP from '../views/Service/VIP';

@Component
export default struct Service {
  @State vipServiceList: IVipServiceList = []
  @State homeServiceList: IHomeServiceList = []
  @State serviceActivity: IServiceActivity = {
    "name": '',
    "img": '',
    "title": '',
    "subTitle": '',
  }
  @State newcomerZone: string = ''
  @State cleaningServiceInfo: ICleaningServiceInfoList = []

  // 生命周期函数：初始化渲染时调用
  aboutToAppear(): void {
    this.getServiceData();
  }

  async getServiceData() {
    const serviceData = await getServiceDataApi()
    console.log(JSON.stringify(serviceData) + '4545')
    this.vipServiceList = serviceData.vipServiceList
    this.homeServiceList = serviceData.homeServiceList
    this.serviceActivity = serviceData.serviceActivity
    this.newcomerZone = serviceData.newcomerZone.img
    this.cleaningServiceInfo = serviceData.cleaningServiceInfo
  }

  // @Builder
  // navBuilder() {
  //   NavBar()
  // }
  @Builder
  navBuilder($$: IColor) {
    NavBar({ fontColor: $$.fontColor })
  }

  @Builder
  contentBuilder() {
    Stack() {
      Bg()
      Column() {
        VIP({ vipServiceList: this.vipServiceList })
        // 家庭服务
        DomesticService({ homeServiceList: this.homeServiceList })
        // 服务日历
        ServiceCalendar({ serviceActivity: this.serviceActivity })
        // 会员精选 居家保洁 深层清洗 新居乔迁
        ServiceTabs({ newcomerZone: this.newcomerZone, cleaningServiceInfo: this.cleaningServiceInfo })
      }
      .width('100%')
      .padding({ left: rvp(PADDING), right: rvp(PADDING) })
    }
    .width('100%')
    .backgroundColor($r('app.color.bg_gray_second'))
    .alignContent(Alignment.TopStart)

    // .height('100%')  // 不能设置，否则不能滚动
  }

  build() {
    ScrollContainer({
      contentBuilderParam: () => {
        this.contentBuilder() // 箭头函数的this指向的是宿主对象
      },
      navBuilderParam: this.navBuilder // this 指向子组件实例
    })
  }
}
