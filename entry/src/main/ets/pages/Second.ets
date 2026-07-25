import { WeatherInfo } from '../WeatherInfo';
import { ClockInfo } from '../ClockInfo';
import { LifeIndexInfo } from '../LifeIndexInfo';

// Second.ets
@Entry
@Component
struct Second {
  @State message: string = 'Hi there';
  @State weathers: WeatherInfo[] = [
    new WeatherInfo(23, "晴朗"),
    new WeatherInfo(25, "阴天"),
    new WeatherInfo(41, "暴晒"),
    new WeatherInfo(32, "阵雨"),
    new WeatherInfo(30, "多云"),
    new WeatherInfo(19, "台风"),
  ];
  @State clockWeathers: ClockInfo[] = [
    new ClockInfo(16, '00:00'),
    new ClockInfo(16, '01:00'),
    new ClockInfo(16, '02:00'),
    new ClockInfo(16, '03:00'),
    new ClockInfo(16, '04:00'),
    new ClockInfo(16, '05:00'),
    new ClockInfo(16, '06:00'),
    new ClockInfo(16, '07:00'),
    new ClockInfo(16, '08:00'),
    new ClockInfo(16, '09:00'),
    new ClockInfo(16, '10:00'),
    new ClockInfo(16, '11:00'),
    new ClockInfo(16, '12:00'),
  ];
  @State lifeIndexes: LifeIndexInfo[] = [
    new LifeIndexInfo("穿衣指数", "短袖"),
    new LifeIndexInfo("外出指数", "适宜"),
    new LifeIndexInfo("防晒指数", "UVA"),
    new LifeIndexInfo("洗车指数", "适宜"),
  ];

  build() {
    Row() {
      Stack() {

        Image($r('app.media.weather_bg'))
          .width('100%')
          .height('100%')

        Scroll() {
          Column() {
            Text('北京')
              .width('100%')
              .height('20vp')
              .fontColor(Color.White)
              .margin({ top: 200 })

            Text('23℃')
              .width('100%')
              .height('40vp')
              .fontSize('40vp')
              .fontColor(Color.White)
              .margin(10)

            List() {
              ForEach(this.clockWeathers, (clockInfo: ClockInfo) => {
                ListItem() {
                  Column({ space: 8 }) {
                    Text(clockInfo.mTemperature.toString())
                      .fontColor(Color.White)

                    Text(clockInfo.mTime.toString())
                      .fontColor("#aaa")
                      .margin({ top: 10 })
                  }
                }
                .width('80vp')
                .height('100vp')
              })
            }
            .listDirection(Axis.Horizontal)
            .width('100%')
            .height('100vp')
            .backgroundColor("#66000000")
            .borderRadius(15)

            List() {
              ForEach(this.weathers, (weather: WeatherInfo) => {
                ListItem() {
                  Row() {
                    Text(weather.mTemperature.toString())
                      .height('50vp')
                      .width('100%')
                      .layoutWeight(1)
                      .fontColor(Color.White)
                      .margin({ left: 16 })
                    Text(weather.mCondition)
                      .fontColor(Color.White)
                      .margin({ right: 16 })
                  }
                }
              })
            }
            .width('100%')
            //不设置高度，同时搭配在Scroll里嵌套layoutWeight(0)撑开布局
            // .height('100%')
            .layoutWeight(0)
            .backgroundColor("#66000000")
            .borderRadius(15)
            .margin({top:16})

            List({ space: 16 }) {
              ForEach(this.lifeIndexes, (lifeIndex: LifeIndexInfo) => {
                ListItem() {
                  Column() {
                    Text(lifeIndex.mName)
                      .fontColor(Color.White)
                    Text(lifeIndex.mValue)
                      .fontColor(Color.White)
                      .margin({ top: 16 })
                  }
                  .width('100%')
                  .height(80)
                  .backgroundColor("#66000000")
                  .borderRadius(15)
                  .justifyContent(FlexAlign.Center)
                }
              })
            }
            .width('100%')
            .height(200)
            // .backgroundColor(Color.Blue)
            .lanes(2, 16)
            .padding({ top: 16 })
          }
          .padding({ left: 16, right: 16 })
        }
      }
      .width('100%')
    }
    .backgroundColor('#000')
    .width('100%')
    .height('100%')
  }
}