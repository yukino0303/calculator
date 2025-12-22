@Entry
@Component
struct Index {
  // 显示文本
  @State displayText: string = '0';
  // 上一个操作数
  @State previousOperand: string = '';
  // 当前操作数
  @State currentOperand: string = '0';
  // 运算符
  @State operator: string = '';
  // 等待新操作数
  @State waitingForOperand: boolean = false;
  // 计算结果
  @State result: string = '';
  // 历史记录
  @State history: string[] = [];
  // 是否显示科学计算功能
  @State showScientific: boolean = false;

  // 清除所有
  clearAll() {
    this.displayText = '0';
    this.previousOperand = '';
    this.currentOperand = '0';
    this.operator = '';
    this.waitingForOperand = false;
    this.result = '';
  }

  // 清除当前输入
  clearEntry() {
    this.currentOperand = '0';
    this.displayText = '0';
    this.waitingForOperand = false;
  }

  // 删除最后一位
  deleteLast() {
    if (this.currentOperand.length > 1) {
      this.currentOperand = this.currentOperand.slice(0, -1);
      this.displayText = this.currentOperand;
    } else {
      this.currentOperand = '0';
      this.displayText = '0';
    }
  }

  // 数字输入
  inputNumber(num: string) {
    if (this.waitingForOperand) {
      this.currentOperand = num;
      this.waitingForOperand = false;
    } else {
      this.currentOperand = this.currentOperand === '0' ? num : this.currentOperand + num;
    }
    this.displayText = this.currentOperand;
  }

  // 小数点
  inputDecimal() {
    if (this.waitingForOperand) {
      this.currentOperand = '0.';
      this.waitingForOperand = false;
    } else if (this.currentOperand.indexOf('.') === -1) {
      this.currentOperand += '.';
    }
    this.displayText = this.currentOperand;
  }

  // 设置运算符
  setOperator(op: string) {
    if (this.operator && !this.waitingForOperand) {
      this.calculate();
    }

    this.operator = op;
    this.previousOperand = this.currentOperand;
    this.waitingForOperand = true;
  }

  // 执行计算
  calculate() {
    if (!this.previousOperand || !this.operator) {
      return;
    }

    let prev = parseFloat(this.previousOperand);
    let current = parseFloat(this.currentOperand);
    let calculationResult = 0;
    let operation = '';

    switch (this.operator) {
      case '+':
        calculationResult = prev + current;
        operation = `${prev} + ${current} = ${calculationResult}`;
        break;
      case '-':
        calculationResult = prev - current;
        operation = `${prev} - ${current} = ${calculationResult}`;
        break;
      case '×':
        calculationResult = prev * current;
        operation = `${prev} × ${current} = ${calculationResult}`;
        break;
      case '÷':
        if (current === 0) {
          this.displayText = '错误';
          this.currentOperand = '0';
          this.previousOperand = '';
          this.operator = '';
          this.waitingForOperand = true;
          return;
        }
        calculationResult = prev / current;
        operation = `${prev} ÷ ${current} = ${calculationResult}`;
        break;
      default:
        return;
    }

    // 保留最多10位小数
    this.result = calculationResult.toString();
    if (this.result.indexOf('.') !== -1) {
      let parts = this.result.split('.');
      if (parts[1].length > 10) {
        calculationResult = parseFloat(calculationResult.toFixed(10));
        this.result = calculationResult.toString();
      }
    }

    this.currentOperand = this.result;
    this.displayText = this.result;

    // 添加到历史记录
    this.history.unshift(operation);
    if (this.history.length > 10) {
      this.history.pop();
    }

    this.previousOperand = '';
    this.operator = '';
    this.waitingForOperand = true;
  }

  // 百分比
  percentage() {
    let value = parseFloat(this.currentOperand);
    this.currentOperand = (value / 100).toString();
    this.displayText = this.currentOperand;
    this.history.unshift(`${value}% = ${this.currentOperand}`);
  }

  // 正负号切换
  toggleSign() {
    let value = parseFloat(this.currentOperand);
    this.currentOperand = (-value).toString();
    this.displayText = this.currentOperand;
  }

  // 科学计算函数
  scientificFunction(func: string) {
    let value = parseFloat(this.currentOperand);
    let result = 0;
    let operation = '';

    switch (func) {
      case 'sqrt':
        if (value < 0) {
          this.displayText = '错误';
          return;
        }
        result = Math.sqrt(value);
        operation = `√${value} = ${result}`;
        break;
      case 'square':
        result = value * value;
        operation = `${value}² = ${result}`;
        break;
      case 'sin':
        result = Math.sin(value * Math.PI / 180);
        operation = `sin(${value}°) = ${result.toFixed(6)}`;
        break;
      case 'cos':
        result = Math.cos(value * Math.PI / 180);
        operation = `cos(${value}°) = ${result.toFixed(6)}`;
        break;
      case 'tan':
        result = Math.tan(value * Math.PI / 180);
        operation = `tan(${value}°) = ${result.toFixed(6)}`;
        break;
      case 'log':
        if (value <= 0) {
          this.displayText = '错误';
          return;
        }
        result = Math.log10(value);
        operation = `log(${value}) = ${result.toFixed(6)}`;
        break;
      case 'ln':
        if (value <= 0) {
          this.displayText = '错误';
          return;
        }
        result = Math.log(value);
        operation = `ln(${value}) = ${result.toFixed(6)}`;
        break;
      case 'pi':
        this.currentOperand = Math.PI.toString();
        this.displayText = this.currentOperand;
        operation = `π = ${Math.PI}`;
        break;
      case 'e':
        this.currentOperand = Math.E.toString();
        this.displayText = this.currentOperand;
        operation = `e = ${Math.E}`;
        break;
    }

    if (func !== 'pi' && func !== 'e') {
      this.currentOperand = result.toString();
      this.displayText = this.currentOperand;
    }

    // 添加到历史记录
    if (operation) {
      this.history.unshift(operation);
      if (this.history.length > 10) {
        this.history.pop();
      }
    }
  }

  build() {
    Column({ space: 0 }) {
      // 标题栏
      Row({ space: 10 }) {
        Text('计算器')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333')

        Button(this.showScientific ? '标准' : '科学')
          .width(60)
          .height(30)
          .fontSize(12)
          .backgroundColor('#4CAF50')
          .fontColor(Color.White)
          .onClick(() => {
            this.showScientific = !this.showScientific;
          })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 10, bottom: 10 })
      .backgroundColor('#F0F0F0')

      // 显示区域
      Column({ space: 5 }) {
        // 历史记录
        Scroll() {
          Column({ space: 5 }) {
            ForEach(this.history, (item: string) => {
              Text(item)
                .fontSize(12)
                .fontColor('#666')
                .width('100%')
                .textAlign(TextAlign.End)
            })
          }
        }
        .height(60)
        .width('100%')
        .padding({ right: 20 })

        // 主显示
        Text(this.displayText)
          .fontSize(48)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333')
          .width('100%')
          .textAlign(TextAlign.End)
          .padding({ right: 20 })
          .minFontSize(20)
          .maxLines(1)
      }
      .height(150)
      .backgroundColor('#FFFFFF')
      .border({ width: 1, color: '#E0E0E0' })

      // 操作按钮区域
      Column({ space: 10 }) {
        // 第一行：清除按钮
        Row({ space: 10 }) {
          Button('CE')
            .layoutWeight(1)
            .height(60)
            .fontSize(20)
            .backgroundColor('#FF5722')
            .fontColor(Color.White)
            .onClick(() => this.clearEntry())

          Button('C')
            .layoutWeight(1)
            .height(60)
            .fontSize(20)
            .backgroundColor('#FF5722')
            .fontColor(Color.White)
            .onClick(() => this.clearAll())

          Button('⌫')
            .layoutWeight(1)
            .height(60)
            .fontSize(20)
            .backgroundColor('#607D8B')
            .fontColor(Color.White)
            .onClick(() => this.deleteLast())

          Button('÷')
            .layoutWeight(1)
            .height(60)
            .fontSize(20)
            .backgroundColor('#FF9800')
            .fontColor(Color.White)
            .onClick(() => this.setOperator('÷'))
        }

        // 第二行：数字7-9和乘号
        Row({ space: 10 }) {
          Button('7')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('7'))

          Button('8')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('8'))

          Button('9')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('9'))

          Button('×')
            .layoutWeight(1)
            .height(60)
            .fontSize(20)
            .backgroundColor('#FF9800')
            .fontColor(Color.White)
            .onClick(() => this.setOperator('×'))
        }

        // 第三行：数字4-6和减号
        Row({ space: 10 }) {
          Button('4')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('4'))

          Button('5')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('5'))

          Button('6')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('6'))

          Button('-')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#FF9800')
            .fontColor(Color.White)
            .onClick(() => this.setOperator('-'))
        }

        // 第四行：数字1-3和加号
        Row({ space: 10 }) {
          Button('1')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('1'))

          Button('2')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('2'))

          Button('3')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('3'))

          Button('+')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#FF9800')
            .fontColor(Color.White)
            .onClick(() => this.setOperator('+'))
        }

        // 第五行：特殊功能和等号
        Row({ space: 10 }) {
          Button('0')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputNumber('0'))

          Button('.')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#E0E0E0')
            .fontColor('#333')
            .onClick(() => this.inputDecimal())

          Button('±')
            .layoutWeight(1)
            .height(60)
            .fontSize(20)
            .backgroundColor('#607D8B')
            .fontColor(Color.White)
            .onClick(() => this.toggleSign())

          Button('=')
            .layoutWeight(1)
            .height(60)
            .fontSize(24)
            .backgroundColor('#4CAF50')
            .fontColor(Color.White)
            .onClick(() => this.calculate())
        }

        // 百分比按钮
        Row({ space: 10 }) {
          Button('%')
            .layoutWeight(1)
            .height(50)
            .fontSize(18)
            .backgroundColor('#607D8B')
            .fontColor(Color.White)
            .onClick(() => this.percentage())
        }

        // 科学计算功能（可选显示）
        if (this.showScientific) {
          Column({ space: 10 }) {
            // 第一行科学函数
            Row({ space: 10 }) {
              Button('√')
                .layoutWeight(1)
                .height(50)
                .fontSize(16)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('sqrt'))

              Button('x²')
                .layoutWeight(1)
                .height(50)
                .fontSize(16)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('square'))

              Button('sin')
                .layoutWeight(1)
                .height(50)
                .fontSize(14)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('sin'))

              Button('cos')
                .layoutWeight(1)
                .height(50)
                .fontSize(14)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('cos'))
            }

            // 第二行科学函数
            Row({ space: 10 }) {
              Button('tan')
                .layoutWeight(1)
                .height(50)
                .fontSize(14)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('tan'))

              Button('log')
                .layoutWeight(1)
                .height(50)
                .fontSize(14)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('log'))

              Button('ln')
                .layoutWeight(1)
                .height(50)
                .fontSize(14)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('ln'))

              Button('π')
                .layoutWeight(1)
                .height(50)
                .fontSize(16)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('pi'))

              Button('e')
                .layoutWeight(1)
                .height(50)
                .fontSize(16)
                .backgroundColor('#2196F3')
                .fontColor(Color.White)
                .onClick(() => this.scientificFunction('e'))
            }
          }
          .margin({ top: 10 })
        }
      }
      .padding(10)
      .backgroundColor('#FFFFFF')

      // 底部信息
      Text('OpenHarmony 计算器 v1.0')
        .fontSize(12)
        .fontColor('#999')
        .margin({ top: 10, bottom: 10 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}