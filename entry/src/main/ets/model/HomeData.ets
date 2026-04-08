// BasicDataSource实现了IDataSource接口，用于管理listener监听，以及通知LazyForEach数据更新
// https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-rendering-control-lazyforeach#basicdatasource示例代码
@Observed
export default class BannerListDataSource implements IDataSource {
  listeners: DataChangeListener[] = [];
  // originDataArray: string[] = []
  bannerList: IBannerList = []

  // 获取数据源中数据的总长度
  totalCount(): number {
    return this.bannerList.length;
  }

  // 读取对应下标的数据
  getData(index: number): IBannerItem {
    return this.bannerList[index];
  }

  // 保存单个数据
  setData(item: IBannerItem) {
    // 只会更新数据源，但不会通知LazyForEach组件数据更新
    this.bannerList.push(item);
    // 通知LazyForEach组件数据更新。触发UI更新
    this.notifyDataAdd(this.bannerList.length - 1);
  }

  // 更新所有数据
  setList(list: IBannerList) {
    // 更新数据源，但不会通知LazyForEach组件数据更新
    this.bannerList = list;
    // 触发UI更新
    this.notifyDataReload();
  }

  // 该方法为框架侧调用，为LazyForEach组件向其数据源处添加listener监听
  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      console.info('add listener');
      this.listeners.push(listener);
    }
  }

  // 该方法为框架侧调用，为对应的LazyForEach组件在数据源处去除listener监听
  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this.listeners.indexOf(listener);
    if (pos >= 0) {
      console.info('remove listener');
      this.listeners.splice(pos, 1);
    }
  }

  // 通知LazyForEach组件需要重载所有子组件
  notifyDataReload(): void {
    this.listeners.forEach(listener => {
      listener.onDataReloaded();
    });
  }

  // 通知LazyForEach组件需要在index对应索引处添加子组件
  notifyDataAdd(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataAdd(index);
      // 写法2：listener.onDatasetChange([{type: DataOperationType.ADD, index: index}]);
    });
  }

  // 通知LazyForEach组件在index对应索引处数据有变化，需要重建该子组件
  notifyDataChange(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataChange(index);
      // 写法2：listener.onDatasetChange([{type: DataOperationType.CHANGE, index: index}]);
    });
  }

  // 通知LazyForEach组件需要在index对应索引处删除该子组件
  notifyDataDelete(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataDelete(index);
      // 写法2：listener.onDatasetChange([{type: DataOperationType.DELETE, index: index}]);
    });
  }

  // 通知LazyForEach组件将from索引和to索引处的子组件进行交换
  notifyDataMove(from: number, to: number): void {
    this.listeners.forEach(listener => {
      listener.onDataMove(from, to);
      // 写法2：listener.onDatasetChange(
      //         [{type: DataOperationType.EXCHANGE, index: {start: from, end: to}}]);
    });
  }

  notifyDatasetChange(operations: DataOperation[]): void {
    this.listeners.forEach(listener => {
      listener.onDatasetChange(operations);
    });
  }
}

export interface IHomeData {
  "bannerList": IBannerList
  "navList": INavList
  "tileList": ITileList
  "planList": IPlanList
  "adPicture": string
}

export interface IBannerItem {
  "id": number
  "name": string
  "imageURL": string
}

export interface INavItem {
  "id": number
  "title": string
  "imageURL": string
}

export interface ITileItem {
  "id": number
  "title": string
  "imageURL": string
  "sub_title": string
}

export interface IPlanItem {
  "id": number
  "imageURL": string
}

export type IBannerList = IBannerItem[]

export type INavList = INavItem[]

export type ITileList = ITileItem[]

export type IPlanList = IPlanItem[]

export interface ITagItem {
  "name": string
}

export type ITagList = ITagItem[]

export interface IRoomRecommendItem {
  "id": string
  "housePicture": string
  "tags": ITagList
  "houseTitle": string
  "address": string
  "rentPriceUnit": string
  "rentPriceListing": string
  "rentArea": string
}

export type IRoomRecommendList = IRoomRecommendItem[]

export class RoomRecommendDataSource implements IDataSource {
  listeners: DataChangeListener[] = [];
  // originDataArray: string[] = []
  roomRecommendList: IRoomRecommendList = []

  // 获取数据源中数据的总长度
  totalCount(): number {
    return this.roomRecommendList.length;
  }

  // 读取对应下标的数据
  getData(index: number): IRoomRecommendItem {
    return this.roomRecommendList[index];
  }

  // 保存单个数据
  setData(item: IRoomRecommendItem) {
    // 只会更新数据源，但不会通知LazyForEach组件数据更新
    this.roomRecommendList.push(item);
    // 通知LazyForEach组件数据更新。触发UI更新
    this.notifyDataAdd(this.roomRecommendList.length - 1);
  }

  // 更新所有数据
  setList(list: IRoomRecommendList) {
    // 更新数据源，但不会通知LazyForEach组件数据更新
    this.roomRecommendList = list;
    // 触发UI更新
    this.notifyDataReload();
  }

  // 该方法为框架侧调用，为LazyForEach组件向其数据源处添加listener监听
  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      console.info('add listener');
      this.listeners.push(listener);
    }
  }

  // 该方法为框架侧调用，为对应的LazyForEach组件在数据源处去除listener监听
  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this.listeners.indexOf(listener);
    if (pos >= 0) {
      console.info('remove listener');
      this.listeners.splice(pos, 1);
    }
  }

  // 通知LazyForEach组件需要重载所有子组件
  notifyDataReload(): void {
    this.listeners.forEach(listener => {
      listener.onDataReloaded();
    });
  }

  // 通知LazyForEach组件需要在index对应索引处添加子组件
  notifyDataAdd(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataAdd(index);
      // 写法2：listener.onDatasetChange([{type: DataOperationType.ADD, index: index}]);
    });
  }

  // 通知LazyForEach组件在index对应索引处数据有变化，需要重建该子组件
  notifyDataChange(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataChange(index);
      // 写法2：listener.onDatasetChange([{type: DataOperationType.CHANGE, index: index}]);
    });
  }

  // 通知LazyForEach组件需要在index对应索引处删除该子组件
  notifyDataDelete(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataDelete(index);
      // 写法2：listener.onDatasetChange([{type: DataOperationType.DELETE, index: index}]);
    });
  }

  // 通知LazyForEach组件将from索引和to索引处的子组件进行交换
  notifyDataMove(from: number, to: number): void {
    this.listeners.forEach(listener => {
      listener.onDataMove(from, to);
      // 写法2：listener.onDatasetChange(
      //         [{type: DataOperationType.EXCHANGE, index: {start: from, end: to}}]);
    });
  }

  notifyDatasetChange(operations: DataOperation[]): void {
    this.listeners.forEach(listener => {
      listener.onDatasetChange(operations);
    });
  }
}


// { bgColor: this.bgColor, fontColor: this.fontColor }
export interface IColor {
  // bgColor: string;
  fontColor: string;
}