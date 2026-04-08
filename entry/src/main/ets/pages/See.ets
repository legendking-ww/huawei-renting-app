import FindRoom from '../views/See/FindRoom'
import NavBar from '../views/See/NavBar'

@Component
export default struct See {
  // // 设置 window 状态栏颜色
  // setWindowStatusColor = async (color: string) => {
  //   const windowClass = await window.getLastWindow(getContext())
  //   windowClass.setWindowSystemBarProperties({
  //     statusBarContentColor: color
  //   })
  // }
  //
  // aboutToAppear(): void {
  //   this.setWindowStatusColor('#000000')
  // }

  build() {
    Column() {
      // Text("See");
      NavBar()
      FindRoom()
    }.width('100%').height('100%')
    .linearGradient({
      direction: GradientDirection.Bottom,
      colors: [['#DEFBE5', 0], ['#FFFFFF', 0.3]]
    })
  }
}