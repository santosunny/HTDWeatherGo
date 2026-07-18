@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .onClick(() => {
          this.message = 'Welcome';
        })
        .margin('30vp')

      Button('start')
        .width('80%')
        .height('40vp')
        .onClick(() => {
          let router = this.getUIContext().getRouter();
          router.pushUrl({ url: 'pages/Second' }).catch(() => {
            // TODO: Implement error handling.
          })
        })

    }
    .height('100%')
    .width('100%')
  }
}