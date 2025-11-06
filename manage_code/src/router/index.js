	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import guzhangbaoxiu from '@/views/guzhangbaoxiu/list'
	import yezhu from '@/views/yezhu/list'
	import xiaoqutongzhi from '@/views/xiaoqutongzhi/list'
	import shequxinwen from '@/views/shequxinwen/list'
	import fuwuxiangmu from '@/views/fuwuxiangmu/list'
	import shebeixinxi from '@/views/shebeixinxi/list'
	import shebeixunjian from '@/views/shebeixunjian/list'
	import storeup from '@/views/storeup/list'
	import feiyongjiaona from '@/views/feiyongjiaona/list'
	import users from '@/views/users/list'
	import cheweixinxi from '@/views/cheweixinxi/list'
	import weixiujindu from '@/views/weixiujindu/list'
	import discussxiaoqutongzhi from '@/views/discussxiaoqutongzhi/list'
	import discussshequxinwen from '@/views/discussshequxinwen/list'
	import fuwuyuyue from '@/views/fuwuyuyue/list'
	import cheweifenpei from '@/views/cheweifenpei/list'
	import config from '@/views/config/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/guzhangbaoxiu',
			name: '故障报修',
			component: guzhangbaoxiu
		}
		,{
			path: '/yezhu',
			name: '业主',
			component: yezhu
		}
		,{
			path: '/xiaoqutongzhi',
			name: '小区通知',
			component: xiaoqutongzhi
		}
		,{
			path: '/shequxinwen',
			name: '社区新闻',
			component: shequxinwen
		}
		,{
			path: '/fuwuxiangmu',
			name: '服务项目',
			component: fuwuxiangmu
		}
		,{
			path: '/shebeixinxi',
			name: '设备信息',
			component: shebeixinxi
		}
		,{
			path: '/shebeixunjian',
			name: '设备巡检',
			component: shebeixunjian
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/feiyongjiaona',
			name: '费用缴纳',
			component: feiyongjiaona
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		,{
			path: '/cheweixinxi',
			name: '车位信息',
			component: cheweixinxi
		}
		,{
			path: '/weixiujindu',
			name: '维修进度',
			component: weixiujindu
		}
		,{
			path: '/discussxiaoqutongzhi',
			name: '小区通知评论评论',
			component: discussxiaoqutongzhi
		}
		,{
			path: '/discussshequxinwen',
			name: '社区新闻评论评论',
			component: discussshequxinwen
		}
		,{
			path: '/fuwuyuyue',
			name: '服务预约',
			component: fuwuyuyue
		}
		,{
			path: '/cheweifenpei',
			name: '车位分配',
			component: cheweifenpei
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
