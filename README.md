# 华为租房App技术报告
## 一、项目概述
项目名称 : 华为租房App (com.example.renroomhj)
 项目版本 : 1.0.0
 技术框架 : 鸿蒙应用 (HarmonyOS) + ArkTS + ArkUI
 目标设备 : 手机、平板、2合1设备、可穿戴设备

## 二、技术栈分析
### 2.1 核心技术框架
技术类别 技术选型 说明 应用框架 ArkTS + ArkUI 鸿蒙原生声明式UI开发框架 语言 TypeScript (ArkTS) 类型安全的开发语言 网络请求 Axios (@ohos/axios) 基于Promise的HTTP客户端 状态管理 @State + @StorageProp + @Link ArkUI响应式状态管理 数据持久化 PersistentStorage + AppStorage 应用级数据存储 响应式布局 rvp() 自定义函数 基于设计稿的屏幕适配方案

### 2.2 项目依赖配置
```
{
  "dependencies": {
    "@ohos/axios": "网络请求库",
    "@kit.AbilityKit": " Ability开发
    框架",
    "@kit.PerformanceAnalysisKit": "
    性能分析工具",
    "@kit.ArkUI": " ArkUI组件库"
  }
}
```
### 2.3 网络配置
- 基础URL : http://192.168.231.167:6060/
- 超时时间 : 20秒
- 请求权限 : ohos.permission.INTERNET
## 三、系统架构设计
### 3.1 整体架构
```
┌───────────────────────────────────
──────────────────────────┐
│                      表现层 (UI 
Layer)                        │
│  ┌─────────┐ ┌─────────┐ 
┌─────────┐ ┌─────────┐ ┌─────────┐ 
│
│  │  Home   │ │   See   │ │ 
Service │ │Discover │ │   My    │ │
│  └─────────┘ └─────────┘ 
└─────────┘ └─────────┘ └─────────┘ 
│
├───────────────────────────────────
──────────────────────────┤
│                      视图层 
(Views Layer)                     │
│  ┌──────────┐ ┌──────────┐ 
┌──────────┐ ┌──────────┐        │
│  │SwiperLayout│ │RoomList  │ │  
Book    │ │  Ad      │        │
│  └──────────┘ └──────────┘ 
└──────────┘ └──────────┘        │
├───────────────────────────────────
──────────────────────────┤
│                      组件层 
(Components Layer)               │
│  ┌────────────┐ ┌────────────┐ 
┌────────────┐                │
│  │ScrollContainer│ │  NavBar   │ 
│  Avatar   │                │
│  └────────────┘ └────────────┘ 
└────────────┘                │
├───────────────────────────────────
──────────────────────────┤
│                      API层 (API 
Layer)                       │
│  ┌────────┐ ┌────────┐ ┌────────┐ 
┌────────┐ ┌────────┐      │
│  │ home   │ │user    │ │service │ 
│discover│ │rentRoom│     │
│  └────────┘ └────────┘ └────────┘ 
└────────┘ └────────┘      │
├───────────────────────────────────
──────────────────────────┤
│                      模型层 
(Model Layer)                     │
│  ┌──────────┐ ┌──────────┐ 
┌──────────┐ ┌──────────┐         │
│  │HomeData  │ │UserData  │ 
│ServiceData│ │RentRoomDetail│   │
│  └──────────┘ └──────────┘ 
└──────────┘ └──────────┘         │
├───────────────────────────────────
──────────────────────────┤
│                      工具层 
(Utils Layer)                     │
│  ┌────────┐ ┌────────┐ ┌────────┐ 
┌────────┐               │
│  │  http  │ │ emitter │ 
│showToast│ │calendar 
│               │
│  └────────┘ └────────┘ └────────┘ 
└────────┘               │
├───────────────────────────────────
──────────────────────────┤
│                    响应式适配层 
(Responsive)                  │
│  
┌───────────────────────────────────
───┐                   │
│  │         responsive.ets (rvp函
数)       │                   │
│  
└───────────────────────────────────
───┘                   │
└───────────────────────────────────
──────────────────────────┘
```
### 3.2 项目目录结构
```
entry/src/main/ets/
├── api/                    # API接
口层
│   ├── home.ets           # 首页数据
接口
│   ├── user.ets           # 用户接口
│   ├── service.ets        # 服务接口
│   ├── discover.ets       # 发现接口
│   ├── rentRoomDetail.ets # 房源详情
接口
│   ├── rentRoomList.ets   # 房源列表
接口
│   └── book.ets            # 预约接
口
├── components/             # 通用组
件
│   ├── ScrollContainer.ets # 滚动容
器(封装导航栏颜色渐变)
│   ├── NavBar.ets          # 导航栏
│   ├── Avatar.ets          # 头像组
件
│   ├── Drawer.ets          # 抽屉组
件
│   └── Card/               # 卡片组
件
├── constants/              # 常量配
置
│   ├── reg.ets            # 正则表达
式
│   └── size.ets            # 尺寸常
量
├── model/                   # 数据
模型
│   ├── HomeData.ets        # 首页数
据模型
│   ├── UserData.ets        # 用户数
据模型
│   ├── ServiceData.ets     # 服务数
据模型
│   └── RentRoomDetailData.ets # 房
源详情模型
├── pages/                   # 页面
│   ├── Index.ets           # 主入口
(TabBar)
│   ├── Home.ets             # 首页
│   ├── See.ets              # 想看
页面
│   ├── Service.ets          # 服务
页面
│   ├── Discover.ets          # 发现
页面
│   ├── My.ets               # 我的
页面
│   ├── BookRentRoom.ets     # 预约
页面
│   ├── Login/               # 登录
模块
│   └── RentRoom/            # 租房
模块
├── views/                   # 视图
组件(按功能域划分)
│   ├── Home/               # 首页视
图
│   ├── See/                # 想看视
图
│   ├── Service/            # 服务视
图
│   ├── Discover/           # 发现视
图
│   ├── My/                 # 我的视
图
│   ├── RentRoomDetail/     # 房源详
情视图
│   └── RentRoomList/       # 房源列
表视图
├── utils/                   # 工具
函数
│   ├── http/               # HTTP请
求封装
│   ├── emitter.ts          # 事件总
线
│   ├── showToast.ets       # 轻提示
│   └── calendar.ets         # 日历
工具
└── responsive/              # 响应
式适配
    └── responsive.ets       # rvp屏
    幕适配函数
```
## 四、核心功能模块分析
### 4.1 首页模块 (Home)
功能描述 : 展示租房App的首页内容，包括轮播图、导航列表、房源推荐等。

核心组件 :

- SwiperLayout.ets - 轮播图组件
- NavList.ets - 导航列表
- SearchBar.ets - 搜索栏
- RoomRecommend.ets - 房源推荐
技术实现 :

```
// 使用LazyForEach实现轮播图懒加载
LazyForEach(this.bannerList, 
(banner: IBannerItem) => {
  Image(banner.imageURL).width
  ('100%').height('100%').objectFit
  (ImageFit.Fill)
}, (banner: IBannerItem) => banner.
id + '')

// 使用BannerListDataSource管理数据源
@Observed
export default class 
BannerListDataSource implements 
IDataSource {
  listeners: DataChangeListener[] = 
  [];
  bannerList: IBannerList = []
  
  setList(list: IBannerList) {
    this.bannerList = list;
    this.notifyDataReload();  // 触
    发UI更新
  }
}
```
### 4.2 房源详情模块 (RentRoomDetail)
功能描述 : 展示房源详细信息，包括图片轮播、租金信息、配套设施、预订功能等。

核心组件 :

- NavSwiper.ets - 顶部图片导航
- RentPrice.ets - 租金信息
- SupportList.ets - 配套服务
- Book.ets - 预订组件
技术亮点 :

```
// Tab导航与图片联动滚动
const total = this.roomNameList.
reduce((p: number, c, i) => 
  i < index ? p + c.total : p, 0)
this.scrollerForRoomPicture.
scrollToIndex(total, true)

// Link双向绑定实现弹窗控制
@Link visible: boolean  // 父组件控制
子组件显隐
```
### 4.3 登录模块 (Login)
功能流程 :

```
手机号输入 → 验证码发送 → 验证码输入 → 登
录验证 → Token存储
```
核心文件 :

- LoginPhone.ets - 手机号登录页
- LoginCode.ets - 验证码登录页
- UserDetail.ets - 用户信息页
安全机制 :

```
// 正则验证手机号格式
const PHONE_REG = /^1[3-9]\d{9}$/

// Token持久化存储
PersistentStorage.persistProp
('token', '')

// 请求拦截器添加Token
request.interceptors.request.use
((config) => {
  const token = AppStorage.get
  ('token') as string
  if (token) {
    config.headers.token = token
  }
  return config;
})
```
### 4.4 滚动导航渐变效果 (ScrollContainer)
技术实现 : 这是一个封装了滚动导航栏颜色渐变逻辑的核心组件。

```
// 滚动监听处理颜色变化
handleScroll = (xoffset: number, 
yoffset: number) => {
  this.scrollY += yoffset;
  this.calcColor()
  this.setWindowStatusColor()
}

// 颜色计算逻辑
calcColor = () => {
  if (this.scrollY > 10) {
    this.bgColor = 'rgba(255,255,
    255,1)'    // 滚动后背景不透明
    this.fontColor = 
    '#000000'              // 字体变
    黑
  } else {
    this.bgColor = 'rgba(255,255,
    255,0)'    // 初始背景透明
    this.fontColor = 
    '#ffffff'              // 字体白
    色
  }
}
```
## 五、操作流程分析
### 5.1 应用启动流程
```
EntryAbility.onCreate()
    ↓
EntryAbility.onWindowStageCreate()
    ↓
加载 'pages/Index' 页面
    ↓
设置全屏模式 → 获取状态栏高度 → 设置状态
栏颜色 → 获取屏幕尺寸
    ↓
Index.ets 页面渲染 → Tabs组件加载5个
Tab页
```
关键代码 ( EntryAbility.ets ):

```
// 1. 设置全屏
windowClass.
setWindowLayoutFullScreen(true)

// 2. 存储状态栏高度
const aviodArea = windowClass.
getWindowAvoidArea(window.
AvoidAreaType.TYPE_SYSTEM);
AppStorage.setOrCreate
('windowTopHeight', px2vp(aviodArea.
topRect.height))
AppStorage.setOrCreate
('windowBottomHeight', px2vp
(aviodArea.bottomRect.height))

// 3. 设置状态栏文字颜色
windowClass.
setWindowSystemBarProperties({
  statusBarContentColor: '#FFFFFF',
})
```
### 5.2 用户登录流程
```
LoginPhone页面 → 输入手机号 → 勾选协议 
→ 点击获取验证码
    ↓
跳转到LoginCode页面 → 输入验证码 → 调用
loginApi
    ↓
获取Token → 存储Token到
PersistentStorage → 跳转首页
```
### 5.3 房源浏览流程
```
首页RoomRecommend → 点击房源卡片 → 
RentRoomList页面
    ↓
浏览筛选条件 → 点击房源 → 
RentRoomDetail页面
    ↓
查看图片(可切换房间类型) → 查看租金/配套
信息 → 点击预订/看房
    ↓
未登录则跳转登录 → 已登录则显示预订确认
```
## 六、数据模型设计
### 6.1 首页数据模型
```
interface IHomeData {
  "bannerList": 
  IBannerList        // 轮播图列表
  "navList": 
  INavList              // 导航列表
  "tileList": 
  ITileList             // 瓦片列表
  "planList": 
  IPlanList            // 计划列表
  "adPicture": 
  string              // 广告图
}

interface IBannerItem {
  "id": string
  "imageURL": string
}
```
### 6.2 房源详情数据模型
```
interface IRentRoomDetail {
  "houseTitle": 
  string            // 房源标题
  "address": 
  string                // 地址
  "rentPriceUnit": 
  string          // 租金单位
  "housePicture": 
  IHousePictureList // 房间图片
  "tags": 
  ITagList                 // 标签
  "distanceInfo": 
  IDistanceInfo    // 距离信息(地铁)
  "rentTerm": 
  IRentTerm            // 租房条款
  "metaInfo": 
  IMetaInfoList        // 元信息
  "discounts": 
  IDiscountsList      // 优惠信息
  "householdItem": 
  IHouseholdList  // 房屋配套
  "support": 
  ISupportList          // 支持服务
  "rentInfo": 
  IRentInfoList        // 租房信息
}
```
### 6.3 用户数据模型
```
interface IUserInfo {
  "avatar": 
  string                 // 头像
  "userName": 
  string               // 用户名
  "phone": 
  string                  // 手机号
  "vip": 
  boolean                   // 是否
  VIP
}
```
## 七、网络请求封装
### 7.1 HTTP工具类设计
基于Axios封装的HTTP工具类 ( http.ts ):

```
// 创建axios实例
const request = axios.create({
  baseURL: 'http://192.168.231.
  167:6060/',
  timeout: 20000
})

// 请求拦截器 - 自动添加Token
request.interceptors.request.use
((config) => {
  const token = AppStorage.get
  ('token') as string
  if (token) {
    config.headers.token = token
  }
  return config;
})

// 响应拦截器 - 统一处理返回
request.interceptors.response.use
((response) => {
  if (response.data.code === 200) {
    return response.data.data;
  } else {
    return Promise.reject(response.
    data.message)
  }
}, (error: AxiosError) => {
  return Promise.reject(error.
  message)
})

// 封装HTTP方法
export default class Http {
  get<T>(url: string, params?: 
  Object): Promise<T>
  post<T>(url: string, data?: 
  Object): Promise<T>
  delete<T>(url: string, params?: 
  Object): Promise<T>
  put<T>(url: string, data?: Object)
  : Promise<T>
}
```
### 7.2 API调用示例
```
// 获取首页数据
export const getHomeDataApi = (): 
Promise<IHomeData> => {
  return http.get<IHomeData>('/home/
  info')
}

// 获取房源详情
export const getRoomDetailApi = 
(id: string): 
Promise<IRentRoomDetail> => {
  return http.get<IRentRoomDetail>
  ('/house/detail', { id })
}

// 用户登录
export const loginApi = (phone: 
string, code: string): 
Promise<IResponse> => {
  return http.post<IResponse>('/
  login', { phone, code })
}
```
## 八、响应式适配方案
### 8.1 rvp屏幕适配函数
```
const DRAFT_WIDTH = 360  // 设计稿宽
度
const windowWidth = (AppStorage.get
('windowWidth') as number) || 360

export default function rvp(val: 
number) {
  // 计算公式：元素在真机上的大小 = (设计
  稿元素大小 / 设计稿宽度) × 真机宽度
  return val / DRAFT_WIDTH * 
  windowWidth
}
```
使用方式 :

```
// 所有尺寸使用rvp函数进行转换
Text().fontSize(rvp(14))
Column().padding({ left: rvp(16), 
right: rvp(16) })
Image().width(rvp(28)).height(rvp
(28))
```
## 九、状态管理机制
### 9.1 ArkUI状态管理装饰器
装饰器 作用域 用途 @State 组件内部 组件私有状态，修改触发UI更新 @Prop 父→子单向 父组件传递给子组件，单向数据流 @Link 父↔子双向 父子组件双向绑定 @StorageProp 应用级 从AppStorage读取属性 @StorageLink 应用级 与AppStorage双向绑定 @Observed 类级别 标记类需要深度观察

### 9.2 数据持久化
```
// 在Index.ets入口处初始化持久化存储
PersistentStorage.persistProp
('token', '')

// 在EntryAbility中存储屏幕尺寸
AppStorage.setOrCreate
('windowWidth', px2vp(properties.
windowRect.width))
AppStorage.setOrCreate
('windowHeight', px2vp(properties.
windowRect.height))
AppStorage.setOrCreate
('windowTopHeight', px2vp(aviodArea.
topRect.height))
```
## 十、关键技术创新点
### 10.1 滚动导航栏渐变效果
通过 ScrollContainer 组件封装，实现滚动时导航栏背景色和文字颜色的平滑过渡，提升用户体验。

### 10.2 LazyForEach性能优化
使用 BannerListDataSource 实现 IDataSource 接口，支持数据变化的精准通知，避免全量刷新。

### 10.3 房间图片Tab联动
房源详情页支持按房间类型(客厅、卧室、厨房等)切换图片展示，并支持横向滑动联动Tab指示器。

### 10.4 统一的HTTP请求封装
通过Axios拦截器实现Token自动注入、响应统一处理、错误自动提示等功能。

## 十一、总结
本项目是一个基于HarmonyOS ArkUI框架开发的租房类应用，采用标准的MVVM分层架构，具有以下特点：

1. 技术栈现代化 : 使用ArkTS语言、声明式UI、响应式状态管理
2. 架构清晰 : 严格分层 (API → Model → View → Page)
3. 性能优化 : LazyForEach懒加载、ScrollContainer滚动优化
4. 用户体验 : 导航栏渐变效果、平滑过渡动画
5. 适配方案 : rvp函数实现多设备屏幕适配
