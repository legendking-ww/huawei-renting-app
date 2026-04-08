import { ITagItem, ITagList } from '../../model/HomeData';
import rvp from '../../responsive/responsive';

@Component
export default struct TagList {
  @Prop tagList: ITagList

  build() {
    Row({ space: rvp(14) }) {
      ForEach(this.tagList.slice(0, 4), (tag: ITagItem) => {
        Text(tag.name)
          .fontSize(rvp(10))
          .backgroundColor('#F8F9FC')
          .padding({
            top: rvp(4),
            bottom: rvp(4),
            left: rvp(8),
            right: rvp(8)
          })
      }, (tag: ITagItem) => tag.name)
    }.width('100%').margin({ top: rvp(8) })
  }
}