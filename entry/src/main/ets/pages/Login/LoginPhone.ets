import NavBar from '../../components/NavBar'
import { PHONE_REG } from '../../constants/reg'
import rvp from '../../responsive/responsive'
import showToast from '../../utils/showToast'

@Entry
@Component
struct LoginPhone {
  @StorageProp('windowTopHeight') windowTopHeight: number = 0
  // 手机号功能
  @State phone: string = ''
  @State isPhoneValid: boolean = false
  // 用户协议功能
  @State isAgree: boolean = false
  // 获取验证码按钮Button功能
  @State isBtnActive: boolean = false
  handleInputChange = (val: string) => {
    this.phone = val
    if (val.length === 11 && PHONE_REG.test(val)) {
      this.isPhoneValid = true
    } else {
      this.isPhoneValid = false
    }
    this.handleBtnActive()
  }
  handleAgree = () => {
    this.isAgree = !this.isAgree
    this.handleBtnActive()
  }
  handleBtnActive = () => {
    if (this.isAgree && this.phone) {
      this.isBtnActive = true
    } else {
      this.isBtnActive = false
    }
  }
  // 点击获取验证码按钮跳转到验证码登录LoginCode页面
  goLoginCode = () => {
    if (!this.isBtnActive) {
      showToast('请先同意《用户协议》和《隐私政策》')
      return
    }
    if (!this.isPhoneValid) {
      showToast('手机号格式错误')
      return
    }
    this.getUIContext().getRouter().pushUrl({ url: 'pages/Login/LoginCode', params: { phone: this.phone } })
  }

  @Builder
  LoginPhoneForm() {
    Column() {
      Stack() {
        TextInput({ placeholder: '请输入手机号' })
          .inputStyles()
          .onChange(this.handleInputChange)
        if (this.isPhoneValid) {
          Image($r('app.media.success'))
            .width(rvp(12))
            .height(rvp(8))
            .margin({ right: rvp(5) })
        }
      }.alignContent(Alignment.End)

      Divider().color('#C4EDCE')


      Row() {
        Image(this.isAgree ? $r('app.media.radio_active') : $r('app.media.radio'))
          .width(rvp(14))
          .height(rvp(14))
          .onClick(this.handleAgree)
        Text() {
          Span('同意').fontSize(rvp(14)).fontColor('#C1C1C1')
          Span('《用户协议》').fontSize(rvp(14)).fontColor($r('app.color.primary'))
          Span('和').fontSize(rvp(14)).fontColor('#C1C1C1')
          Span('《隐私政策》').fontSize(rvp(14)).fontColor($r('app.color.primary'))
        }.margin({ left: rvp(6) })
      }.margin({ top: rvp(16) }).width('100%')

      Button('获取验证码')
        .margin({ top: rvp(40) })
        .backgroundColor((this.isPhoneValid && this.isAgree) ? $r('app.color.primary') : '#F0F0F0')
        .fontColor((this.isPhoneValid && this.isAgree) ? $r('app.color.white') : '#C1C1C1')
        .fontSize(rvp(14))
        .padding({
          left: rvp(15),
          right: rvp(15),
          top: rvp(12),
          bottom: rvp(12)
        })
        .onClick(this.goLoginCode)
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
  .maxLength(11)
  .stateStyles({
    pressed: pressedStyles,
    clicked: pressedStyles
  })
}