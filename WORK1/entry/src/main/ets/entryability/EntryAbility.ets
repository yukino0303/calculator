import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';

// 显式声明类型，适配检查规则
export default class EntryAbility extends UIAbility {
  onCreate(want: object, launchParam: object) {
    console.info('EntryAbility onCreate');
  }

  onDestroy() {
    console.info('EntryAbility onDestroy');
  }

  onWindowStageCreate(windowStage: object) {
    console.info('EntryAbility onWindowStageCreate');
    // 显式使用window模块（消除“未读取”提示）
    windowStage.loadContent('pages/Index', (err: object) => {
      if (err && 'code' in err) {
        console.error('Load content failed: ' + (err as { message?: string }).message);
        return;
      }
      console.info('Load content succeeded');
    });
  }

  onWindowStageDestroy() {
    console.info('EntryAbility onWindowStageDestroy');
  }

  onForeground() {
    console.info('EntryAbility onForeground');
  }

  onBackground() {
    console.info('EntryAbility onBackground');
  }
}