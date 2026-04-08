import { AbilityConstant, ConfigurationConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { KeyboardAvoidMode, window } from '@kit.ArkUI';

const DOMAIN = 0x0000;

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    this.context.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_NOT_SET);
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onCreate');
  }

  onDestroy(): void {
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  async onWindowStageCreate(windowStage: window.WindowStage): Promise<void> {
    // Main window is created, set main page for this ability
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    windowStage.loadContent('pages/Index', (err) => {
      let keyboardAvoidMode = windowStage.getMainWindowSync().getUIContext().getKeyboardAvoidMode();
      // 设置虚拟键盘抬起时压缩页面大小为减去键盘的高度
      windowStage.getMainWindowSync().getUIContext().setKeyboardAvoidMode(KeyboardAvoidMode.RESIZE);
      if (err.code) {
        hilog.error(DOMAIN, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err));
        return;
      }
      hilog.info(DOMAIN, 'testTag', 'Succeeded in loading the content.');
    });
    /*Promise 是异步操作的基础对象
    async 函数总是返回一个 Promise
    await 只能在 async 函数中使用，用于等待 Promise 完成
    window.WindowStage.getMainWindow() 返回 Promise<window.Window>，所以可以用 await 等待结果
    使用 async/await 可以让异步代码更易读，避免回调地狱*/
    const windowClass = await windowStage.getMainWindow();
    // 1.设置全屏
    windowClass.setWindowLayoutFullScreen(true)
    // 2.获取状态栏高度并存储起来
    const aviodArea = windowClass.getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM);
    hilog.info(DOMAIN, 'tiaoshi', JSON.stringify(aviodArea))
    AppStorage.setOrCreate('windowTopHeight', px2vp(aviodArea.topRect.height))
    AppStorage.setOrCreate('windowBottomHeight', px2vp(aviodArea.bottomRect.height))
    // 3.设置状态栏的颜色
    windowClass.setWindowSystemBarProperties({
      statusBarContentColor: '#FFFFFF',
    })
    // 4.获取屏幕的宽高并存储起来
    const properties = windowClass.getWindowProperties()
    hilog.info(DOMAIN, 'gaokuan', JSON.stringify(properties))
    AppStorage.setOrCreate('windowWidth', px2vp(properties.windowRect.width))
    AppStorage.setOrCreate('windowHeight', px2vp(properties.windowRect.height))


  }

  onWindowStageDestroy(): void {
    // Main window is destroyed, release UI related resources
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {
    // Ability has brought to foreground
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onForeground');
  }

  onBackground(): void {
    // Ability has back to background
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onBackground');
  }
}