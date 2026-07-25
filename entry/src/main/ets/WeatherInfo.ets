export class WeatherInfo {
  mTemperature: number = 0;
  mCondition: string = '';

  constructor(temperature: number, condition: string) {
    this.mTemperature = temperature
    this.mCondition = condition;
  }
}