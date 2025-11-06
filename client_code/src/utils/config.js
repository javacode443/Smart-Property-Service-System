const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '社区新闻',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'社区新闻',
							url:'/index/shequxinwenList'
						},
					]
				},
				{
					name: '小区通知',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'小区通知',
							url:'/index/xiaoqutongzhiList'
						},
					]
				},
				{
					name: '设备信息',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'设备信息',
							url:'/index/shebeixinxiList'
						},
					]
				},
				{
					name: '服务项目',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'服务项目',
							url:'/index/fuwuxiangmuList'
						},
					]
				},
				{
					name: '车位信息',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'车位信息',
							url:'/index/cheweixinxiList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "基于springboot的智慧物业服务系统"
        } 
    }
}
export default config
