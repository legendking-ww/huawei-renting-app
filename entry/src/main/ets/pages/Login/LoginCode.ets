import { getUserInfoApi, loginApi, sendSMSCodeApi } from '../../api/user'
import NavBar from '../../components/NavBar'
import { CODE_REG } from '../../constants/reg'
import rvp from '../../responsive/responsive'
import showToast from '../../utils/showToast'

interface IProps {
  phone: string
}

@Entry
@Component
struct LoginPhone {
  @StorageProp('token') token: string = ''
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  @State isBtnActive: boolean = false
  @State phone: string = ''
  // 倒计时
  @State isSendCode: boolean = false
  @State time: number = 61
  timeID = 0
  @State code: string = ''
  // 发送验证码
  sendSMSCode = async () => {
    const code = await sendSMSCodeApi(this.phone)
    this.startCountDown()
    this.isSendCode = true
    showToast(code)
  }
  login = async () => {
    try {
      const result = await loginApi(this.phone, this.code)
      // 持久化存储 token
      this.token = result.token
      AppStorage.setOrCreate('token', this.token)
      console.log('token:', this.token)
      const userData = await getUserInfoApi()
      console.log(JSON.stringify(userData))
      // 持久化存储 userData
      AppStorage.setOrCreate('userInfo', userData)
      // 跳转回去
      this.getUIContext().getRouter().pushUrl({ url: 'pages/Index', params: { currentIndex: 4 } })
    } catch {
      showToast('验证码错误')
    }
  }

  startCountDown() {
    this.time-- // 减1 time = 60
    this.timeID = setInterval(() => {
      this.time--
      if (this.time <= 0) {
        this.time = 61
        clearInterval(this.timeID)
      }
    }, 100)
  }

  // 确认按钮高亮
  handleInputChange = (val: string) => {
    this.code = val
    if (this.code.length === 6 && CODE_REG.test(val)) {
      this.isBtnActive = true
    } else {
      this.isBtnActive = false
    }
  }

  aboutToAppear(): void {
    const params = this.getUIContext().getRouter().getParams() as IProps
    this.phone = params.phone
    this.sendSMSCode()
  }

  aboutToDisappear(): void {
    clearInterval(this.timeID)
  }

  @Builder
  LoginPhoneForm() {
    Column() {
      Stack() {
        TextInput({ placeholder: '请输入验证码' })
          .inputStyles()
          .onChange(this.handleInputChange)
        // Text('30s').fontSize(rvp(16)).fontColor($r('app.color.primary')).fontWeight(500)
        if (this.time <= 60) {
          // Text(this.time + 's').fontSize(rvp(16)).fontColor($r('app.color.primary')).fontWeight(500)
          Text(`${this.time}s`).fontSize(rvp(16)).fontColor($r('app.color.primary')).fontWeight(500)
        } else if (this.isSendCode) {
          Text('重新发送').fontSize(rvp(14)).fontColor($r('app.color.primary')).onClick(this.sendSMSCode)
        }
      }.alignContent(Alignment.End)

      Divider().color('#C4EDCE')

      Button('确认')
        .margin({ top: rvp(40) })
        .backgroundColor(this.isBtnActive ? $r('app.color.primary') : '#F0F0F0')
        .fontColor(this.isBtnActive ? $r('app.color.white') : '#C1C1C1')
        .fontSize(rvp(14))
        .width(rvp(100))
        .padding({
          left: rvp(15),
          right: rvp(15),
          top: rvp(12),
          bottom: rvp(12)
        })
        .onClick(this.login)
    }.margin({ top: rvp(47) })
    .padding({ left: rvp(37), right: rvp(37) })
    .alignItems(HorizontalAlign.End)
  }

  build() {
    Column() {
      NavBar({ title: '验证码登录' })
        .padding({ top: this.windowTopHeight })
      this.LoginPhoneForm()
    }.width('100%').height('100%')
    .linearGradient({
      angle: 180,
      colors: [
        ['#DEFBE5', 0],
        ['#FFFFFF', 0.3],
        ['#FFFFFF', 1]
      ],
    })
  }
}

@Styles
function pressedStyles() {
  // 无法实现点击时，完全透明
  .backgroundColor('rgba(255,255,255,0)')
  .borderRadius(0)
}

@Extend(TextInput)
function inputStyles() {
  .padding({
    left: rvp(0),
    right: rvp(0),
    top: rvp(0),
    bottom: rvp(8)
  })
  .backgroundColor(Color.Transparent)
  .placeholderColor('#C1C1C1')
  .placeholderFont({ size: rvp(16) })
  .caretColor('#C1C1C1')
  .type(InputType.PhoneNumber)
  .maxLength(6)
  .stateStyles({
    pressed: pressedStyles,
    clicked: pressedStyles
  })
}