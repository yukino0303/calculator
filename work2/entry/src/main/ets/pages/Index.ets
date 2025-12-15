@Entry
@Component
struct Calculator {
  @State input: string = '';
  @State result: string = '';
  @State operator: string = '';

  clickNum(num: string) {
    if (num === '.' && this.input.includes('.')) return;
    this.input += num;
  }

  clickOp(op: string) {
    if (this.input === '') return;
    this.operator = op;
    this.result = this.input;
    this.input = '';
  }

  calculate() {
    if (this.result === '' || this.input === '' || this.operator === '') return;
    const num1 = Number(this.result);
    const num2 = Number(this.input);
    let res = 0;
    switch (this.operator) {
      case '+': res = num1 + num2; break;
      case '-': res = num1 - num2; break;
      case '*': res = num1 * num2; break;
      case '/': res = num1 / num2; break;
    }
    this.result = res.toString();
    this.input = '';
    this.operator = '';
  }

  clear() {
    this.input = '';
    this.result = '';
    this.operator = '';
  }

  build() {
    Column() {
      // 显示区域：用数字2表示右对齐（无任何导入依赖）
      Text(this.input || this.result || '0')
        .fontSize(30)
        .textAlign(2) // 2是TextAlign.Right的数字枚举值，全版本兼容
        .width('100%')
        .padding(10)
        .backgroundColor('#f5f5f5');

      // 按钮区域：固定宽高，无布局冲突
      Column() {
        Row() {
          Button('C').onClick(() => this.clear()).width(90).height(60)
          Button('').visibility(2).width(90).height(60) // 2是Visibility.Hidden的数字值
          Button('').visibility(2).width(90).height(60)
          Button('÷').onClick(() => this.clickOp('/')).width(90).height(60)
        }
        Row() {
          Button('7').onClick(() => this.clickNum('7')).width(90).height(60)
          Button('8').onClick(() => this.clickNum('8')).width(90).height(60)
          Button('9').onClick(() => this.clickNum('9')).width(90).height(60)
          Button('×').onClick(() => this.clickOp('*')).width(90).height(60)
        }
        Row() {
          Button('4').onClick(() => this.clickNum('4')).width(90).height(60)
          Button('5').onClick(() => this.clickNum('5')).width(90).height(60)
          Button('6').onClick(() => this.clickNum('6')).width(90).height(60)
          Button('-').onClick(() => this.clickOp('-')).width(90).height(60)
        }
        Row() {
          Button('1').onClick(() => this.clickNum('1')).width(90).height(60)
          Button('2').onClick(() => this.clickNum('2')).width(90).height(60)
          Button('3').onClick(() => this.clickNum('3')).width(90).height(60)
          Button('+').onClick(() => this.clickOp('+')).width(90).height(60)
        }
        Row() {
          Button('0').onClick(() => this.clickNum('0')).width(180).height(60)
          Button('.').onClick(() => this.clickNum('.')).width(90).height(60)
          Button('=').onClick(() => this.calculate()).width(90).height(60)
        }
      }
      .margin({ top: 10 })
    }
    .padding(10)
    .width('100%')
    .height('100%')
    .backgroundColor('#ffffff');
  }
}