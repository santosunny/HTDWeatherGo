export class ClockInfo {
  mTemperature: number = 0;
  mTime: string = '00:00';

  constructor(temp: number, time: string) {
    this.mTemperature = temp;
    this.mTime = time;
  }
}