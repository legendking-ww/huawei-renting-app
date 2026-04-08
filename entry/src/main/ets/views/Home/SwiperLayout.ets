import BannerListDataSource, { IBannerItem } from '../../model/HomeData';
import rvp from '../../responsive/responsive';

@Component
export default struct SwiperLayout {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  // @Prop bannerList: IBannerList = []
  // @Prop bannerList: BannerListDataSource;
  @ObjectLink bannerList: BannerListDataSource;

  build() {
    Swiper() {
      LazyForEach(this.bannerList, (banner: IBannerItem) => {
        Image(banner.imageURL).width('100%').height('100%').objectFit(ImageFit.Fill)
      }, (banner: IBannerItem) => banner.id + '')
    }
    .height(rvp(211 - 36) + this.windowTopHeight)
    // .border({width: 1,color: 'blue'})
    .autoPlay(true)
    .loop(true)
    .interval(1000)
    .indicator(
      Indicator.dot() // 设置指示器样式
        .color('#CCCBCB')
        .selectedColor('#479559')
    )
  }
}