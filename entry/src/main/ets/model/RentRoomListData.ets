import { IRoomRecommendItem } from './HomeData'

export interface ISearchRoomListParams {
  "page": number
  "limit": number
  "provinceCode"?: string
  "cityCode"?: string
  "districtCode"?: string
  "minRent"?: string
  "maxRent"?: string
  "paymentType"?: string
  "orderBy"?: string
  "orderType"?: string
}

export interface ISearchRoomListResponse {
  // "record": IRoomList
  // "total": number
  records: IRoomList
  total: number
}

export interface IActivity {
  "title": string,
  "textColor": string,
  "textBackGroundColor": string,
  "#text": string,
  "icon": string
}

export interface IRoomItem extends IRoomRecommendItem {
  "activity"?: IActivity
}

export type IRoomList = IRoomItem[]


export class RoomDataSource implements IDataSource {
  // 内部用来触发UI更新对象
  listeners: DataChangeListener[] = [];
  roomList: IRoomList = [];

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

  getData(index: number) {
    return this.roomList[index];
  }

  totalCount(): number {
    return this.roomList.length;
  }

  // 更新整个数据列表
  setList(list: IRoomList) {
    // 触发UI更新
    this.roomList = list;
    this.notifyDataReload();
  }

  // // 增加数据
  // public pushData(item: IRoomItem) {
  //   this.roomList.push(item);
  //   this.notifyDataAdd(this.roomList.length - 1)
  // }
  //
  // // 增加数据列表
  // public pushDataList(list: IRoomList) {
  //   list.forEach(item => {
  //     this.pushData(item);
  //   })
  // }

  // 批量增加数据
  pushList(list: IRoomList) {
    list.forEach(item => {
      this.roomList.push(item);
      this.notifyDataAdd(this.roomList.length - 1);
    })
  }

  // 通知LazyForEach组件需要在index对应索引处添加子组件
  notifyDataAdd(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataAdd(index);
    })
  }

  // 通知LazyForEach组件在index对应索引处数据有变化，需要重建该子组件
  notifyDataChange(index: number): void {
    this.listeners.forEach(listener => {
      listener.onDataChange(index);
      // 写法2：listener.onDatasetChange([{type: DataOperationType.CHANGE, index: index}]);
    });
  }

  // 通知LazyForEach组件需要重载所有子组件
  notifyDataReload(): void {
    this.listeners.forEach(listener => {
      listener.onDataReloaded();
    });
  }
}


export interface IProvinceItem {
  code: string;
  name: string;
}

export type IProvinceList = IProvinceItem[];

// export interface ICityItem {
//   code: string;
//   name: string;
//   provinceCode: string;
// }

export interface ICityItem extends IProvinceItem {
  // code: string;
  // name: string;
  provinceCode: string;
}

export type ICityList = ICityItem[];

export interface IDistrictItem extends ICityItem {
  cityCode: string;
}

export type IDistrictList = IDistrictItem[];

// 租金数据定义
export interface IRentPriceItem {
  "id": number
  "minRent": string
  "maxRent": string
  "text": string
}

export type IRentPriceList = IRentPriceItem[];

// 排序数据定义
export interface ISortItem {
  "icon": Resource
  "text": string
  "orderBy": string
  "orderType": string
}

export type ISortList = ISortItem[];