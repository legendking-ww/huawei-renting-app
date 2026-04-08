import ScrollContainer from '../components/ScrollContainer'
import { PADDING } from '../constants/size'
import { IColor } from '../model/HomeData'
import rvp from '../responsive/responsive'
import PlanList from '../views/My/PlanList'
import Bg from '../views/My/Bg'
import NavBar from '../views/My/NavBar'
import Order from '../views/My/Order'
import TimePlan from '../views/My/TimePlan'
import UserInfo from '../views/My/UserInfo'

@Component
export default struct My {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0

  @Builder
  navBuilder($$: IColor) {
    NavBar({ fontColor: $$.fontColor })
  }

  @Builder
  contentBuilder() {
    Stack() {
      Bg()
      Column() {
        UserInfo()
        TimePlan()
        Order()
        PlanList()
      }.padding({ left: rvp(PADDING), right: rvp(PADDING), top: rvp(44) + this.windowTopHeight })

      // .border({ width: 1, color: Color.Red })

    }.width('100%').align(Alignment.TopStart)
    .backgroundColor($r('app.color.bg_gray_second'))


    // .border({ width: 1, color: Color.Red })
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