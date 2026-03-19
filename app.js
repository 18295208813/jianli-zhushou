// app.js
App({
  onLaunch() {
    // 小程序启动时执行
    console.log('监理助手小程序启动');
    
    // 检查本地存储中是否有用户信息
    const userInfo = wx.getStorageSync('userInfo');
    if (userInfo) {
      this.globalData.userInfo = userInfo;
    }
  },
  
  globalData: {
    userInfo: null,
    currentProject: '甬金衢上高速公路金华城区段穿越金温铁路立交工程',
    // 图片上传相关配置
    uploadConfig: {
      maxCount: 9, // 最多上传图片数量
      maxSize: 10 * 1024 * 1024, // 单张图片最大10MB
      allowedTypes: ['jpg', 'jpeg', 'png']
    }
  }
});