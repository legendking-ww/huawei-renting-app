import NavBar from '../../components/NavBar'
import RoomList from '../../views/RentRoomList/RoomList'
import SearchFilter from '../../views/RentRoomList/SearchFilter'

@Entry
@Component
struct RentRoomList {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0

  //   build() {
  //     Stack() {
  //       Column() {
  //         NavBar({ title: '房源推荐' })
  //         SearchFilter()
  //         RoomList()
  //       }.height('100%').padding({ top: this.windowTopHeight })
  //     }.height('100%').alignContent(Alignment.TopStart)
  //   }
  // }

  build() {
    Stack() {
      RoomList()
      SearchFilter()
      Row() {
        NavBar({ title: '房源推荐' })
      }.backgroundColor(Color.White)
    }.width('100%').height('100%').alignContent(Alignment.TopStart).padding({ top: this.windowTopHeight })

  }
}