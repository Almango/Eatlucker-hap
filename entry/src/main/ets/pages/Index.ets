
function RandomSelect(time:number):string{

  const Food:string[][] = [
    ["白粥","小米粥","南瓜粥","皮蛋瘦肉粥","青菜瘦肉粥","八宝粥",
      "黑米粥","豆浆","甜豆浆","咸豆浆","豆腐脑","油条","麻团","葱油饼","鸡蛋灌饼","手抓饼","煎饼果子",
      "韭菜盒子","烧麦","小笼包","肉包","菜包","豆沙包","奶黄包","馒头", "花卷","红糖馒头","蒸饺","水饺",
      "馄饨","牛肉粉","羊肉粉","桂林米粉","热干面","清汤面","葱油拌面", "鸡蛋面","蒸红薯","玉米","水煮鸡蛋",
      "茶叶蛋","煎蛋","三明治","吐司面包","牛奶","酸奶","蒸山药","锅贴","萝卜糕","肠粉"],

    ["番茄炒蛋盖饭","鱼香肉丝盖饭","宫保鸡丁盖饭","青椒肉丝盖饭","土豆牛肉盖饭",
      "红烧排骨盖饭","麻婆豆腐盖饭","酸辣土豆丝盖饭","小炒黄牛肉","辣子鸡","水煮肉片","酸菜鱼","毛血旺","干锅牛蛙",
      "回锅肉","梅菜扣肉","红烧鱼块","清炒时蔬","蒜蓉油麦菜","手撕包菜","香菇青菜","西红柿鸡蛋汤","紫菜蛋花汤",
      "冬瓜排骨汤","牛肉面","杂酱面","红烧牛肉面","肥肠面","牛肉炒饭","蛋炒饭","扬州炒饭","腊肉炒饭","土豆丝炒饭",
      "炒米粉","炒河粉","黄焖鸡米饭","卤肉饭","叉烧饭","糖醋里脊","可乐鸡翅","清蒸鲈鱼","小炒藕片","干煸豆角","酸辣粉",
      "牛肉水饺","猪肉大葱水饺","三鲜馄饨","土豆炖鸡","豆角炖肉","冬瓜丸子汤"],

    ["蒜蓉粉丝蒸虾","啤酒鸭","香辣小龙虾","烧烤拼盘","锡纸金针菇","烤五花肉","烤鸡翅","清蒸大闸蟹",
      "小炒鸡杂","地三鲜","萝卜炖牛腩","香菇炖鸡","白菜炖粉条","凉拌黄瓜","凉拌木耳","凉拌牛肉","拍蒜茄子","葱油鸡",
      "红烧猪蹄","椒盐排骨","奶油蘑菇意面","黑椒牛柳意面","番茄意面","韩式石锅拌饭","泡菜豆腐汤","部队火锅","麻辣烫","麻辣香锅",
      "清汤火锅","番茄火锅","羊肉卷火锅","皮蛋豆腐","炸酥肉","蒸水蛋","韭菜炒鸡蛋","莴笋炒肉","芹菜炒香干","炒花甲","香辣蟹", "冬瓜炒虾仁",
      "玉米排骨汤","萝卜丝汤","菌菇汤","鸡蛋炒粉","牛肉炒面","腊肠煲仔饭","滑蛋牛肉饭","清蒸武昌鱼","白灼菜心","爆炒花甲"]
  ]

  const x = Food[time][Math.floor(Math.random() * Food[time].length)]
  console.log(x)
  return x
}
@Entry
@Component
struct Index {
  @State message: string = '今天吃啥？'
  @State InitValue: string = '什么'
  @State SelectData: number = 0
  @State Switch: boolean = false
  @State Running: number | null = null
  build() {
    Column() {
      Column({space:40}){
        Row(){
          Text('今天').fontSize(40).fontWeight(FontWeight.Bold)
          Text(this.SelectData === 0 ? '早餐' : this.SelectData === 1 ? '午餐' : '晚餐')
            .fontSize(40)
            .fontWeight(FontWeight.Bold)
            .fontColor('#ff047efa')
          Text('吃').fontSize(30)
            .rotate({ angle: -16 })
            .fontWeight(FontWeight.Bold)
            .fontColor('#ff00ac60')
        }.alignItems(VerticalAlign.Bottom)
        Text(this.InitValue).fontSize(40).fontColor('#ffff8400').fontWeight(FontWeight.Bold)
        Button(!this.Switch ? '开始选择' : '停止').width(210).height(50).fontSize(20).borderRadius(50)
          .backgroundColor(!this.Switch ? '#ff26c379' : '#999')
          .onClick(()=>{
            if (!this.Switch) {
              this.Switch = true
              this.Running = setInterval(()=>{
                this.InitValue = RandomSelect(this.SelectData)
              },10)} else {
              this.Switch = false
              clearInterval(this.Running)
            }})

        Row({space:14}){
          Text('早上')
            .backgroundColor(this.SelectData == 0 ? '#ff019aff' : '')
            .padding({left:12, right:12, top:4, bottom:4})
            .borderRadius(50)
            .fontColor(this.SelectData == 0 ? '#fff':'#999')
            .onClick(()=>{
              this.SelectData = 0
            })
          Text('中午').backgroundColor(this.SelectData == 1 ? '#ff019aff' : '').padding({left:12, right:12, top:4, bottom:4}).borderRadius(50).fontColor(this.SelectData == 1 ? '#fff':'#999')
            .onClick(()=>{
              this.SelectData = 1
            })
          Text('晚上').backgroundColor(this.SelectData == 2 ? '#ff019aff' : '').padding({left:12, right:12, top:4, bottom:4}).borderRadius(50).fontColor(this.SelectData == 2 ? '#fff':'#999')
            .onClick(()=>{
              this.SelectData = 2
            })
        }.padding({left:8, right:8, top:6, bottom:6}).backgroundColor('#ffefefef').borderRadius(50)
      }.height('100%').width('100%').justifyContent(FlexAlign.Center).zIndex(10)
    }
    .height('100%')
    .width('100%')
    .padding(24)
    .backgroundImage($r('app.media.bg1'))
    .backgroundImageSize(ImageSize.Cover)
    .backgroundImagePosition(Alignment.Center)

  }
}