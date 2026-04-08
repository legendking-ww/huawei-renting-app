import { promptAction } from '@kit.ArkUI'

function getHalfHeight() {
  // 2340是预览器默认的屏幕高度
  const windowHeight = AppStorage.get<number>('windowHeight') || 2340
  const toastHeight = 40
  return (px2vp(windowHeight) + toastHeight) / 2
}

function showToast(message: string, duration: number = 3000) {
  promptAction.showToast({
    message,
    duration,
    bottom: getHalfHeight(),
  })
}

export default showToast