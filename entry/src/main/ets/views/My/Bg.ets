import rvp from '../../responsive/responsive';

@Component
export default struct Bg {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0

  build() {
    Column() {
    }.width('100%')
    .height(rvp(211 - 36) + this.windowTopHeight)
    .linearGradient({
      angle: 180,
      colors: [['#6DC782', 0], ['#8FE1A2', 0.43], ['#8FE1A2', 1]]
    })
  }
}
