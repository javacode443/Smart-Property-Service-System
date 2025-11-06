import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import yezhuList from '@/views/pages/yezhu/list'
import yezhuDetail from '@/views/pages/yezhu/formModel'
import yezhuAdd from '@/views/pages/yezhu/formAdd'
import yezhuRegister from '@/views/pages/yezhu/register'
import yezhuCenter from '@/views/pages/yezhu/center'
import shebeixinxiList from '@/views/pages/shebeixinxi/list'
import shebeixinxiDetail from '@/views/pages/shebeixinxi/formModel'
import shebeixinxiAdd from '@/views/pages/shebeixinxi/formAdd'
import shebeixunjianList from '@/views/pages/shebeixunjian/list'
import shebeixunjianDetail from '@/views/pages/shebeixunjian/formModel'
import shebeixunjianAdd from '@/views/pages/shebeixunjian/formAdd'
import guzhangbaoxiuList from '@/views/pages/guzhangbaoxiu/list'
import guzhangbaoxiuDetail from '@/views/pages/guzhangbaoxiu/formModel'
import guzhangbaoxiuAdd from '@/views/pages/guzhangbaoxiu/formAdd'
import feiyongjiaonaList from '@/views/pages/feiyongjiaona/list'
import feiyongjiaonaDetail from '@/views/pages/feiyongjiaona/formModel'
import feiyongjiaonaAdd from '@/views/pages/feiyongjiaona/formAdd'
import weixiujinduList from '@/views/pages/weixiujindu/list'
import weixiujinduDetail from '@/views/pages/weixiujindu/formModel'
import weixiujinduAdd from '@/views/pages/weixiujindu/formAdd'
import fuwuxiangmuList from '@/views/pages/fuwuxiangmu/list'
import fuwuxiangmuDetail from '@/views/pages/fuwuxiangmu/formModel'
import fuwuxiangmuAdd from '@/views/pages/fuwuxiangmu/formAdd'
import fuwuyuyueList from '@/views/pages/fuwuyuyue/list'
import fuwuyuyueDetail from '@/views/pages/fuwuyuyue/formModel'
import fuwuyuyueAdd from '@/views/pages/fuwuyuyue/formAdd'
import shequxinwenList from '@/views/pages/shequxinwen/list'
import shequxinwenDetail from '@/views/pages/shequxinwen/formModel'
import shequxinwenAdd from '@/views/pages/shequxinwen/formAdd'
import storeupList from '@/views/pages/storeup/list'
import xiaoqutongzhiList from '@/views/pages/xiaoqutongzhi/list'
import xiaoqutongzhiDetail from '@/views/pages/xiaoqutongzhi/formModel'
import xiaoqutongzhiAdd from '@/views/pages/xiaoqutongzhi/formAdd'
import cheweixinxiList from '@/views/pages/cheweixinxi/list'
import cheweixinxiDetail from '@/views/pages/cheweixinxi/formModel'
import cheweixinxiAdd from '@/views/pages/cheweixinxi/formAdd'
import cheweifenpeiList from '@/views/pages/cheweifenpei/list'
import cheweifenpeiDetail from '@/views/pages/cheweifenpei/formModel'
import cheweifenpeiAdd from '@/views/pages/cheweifenpei/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'yezhuList',
			component: yezhuList
		}, {
			path: 'yezhuDetail',
			component: yezhuDetail
		}, {
			path: 'yezhuAdd',
			component: yezhuAdd
		}
		, {
			path: 'yezhuCenter',
			component: yezhuCenter
		}
		, {
			path: 'shebeixinxiList',
			component: shebeixinxiList
		}, {
			path: 'shebeixinxiDetail',
			component: shebeixinxiDetail
		}, {
			path: 'shebeixinxiAdd',
			component: shebeixinxiAdd
		}
		, {
			path: 'shebeixunjianList',
			component: shebeixunjianList
		}, {
			path: 'shebeixunjianDetail',
			component: shebeixunjianDetail
		}, {
			path: 'shebeixunjianAdd',
			component: shebeixunjianAdd
		}
		, {
			path: 'guzhangbaoxiuList',
			component: guzhangbaoxiuList
		}, {
			path: 'guzhangbaoxiuDetail',
			component: guzhangbaoxiuDetail
		}, {
			path: 'guzhangbaoxiuAdd',
			component: guzhangbaoxiuAdd
		}
		, {
			path: 'feiyongjiaonaList',
			component: feiyongjiaonaList
		}, {
			path: 'feiyongjiaonaDetail',
			component: feiyongjiaonaDetail
		}, {
			path: 'feiyongjiaonaAdd',
			component: feiyongjiaonaAdd
		}
		, {
			path: 'weixiujinduList',
			component: weixiujinduList
		}, {
			path: 'weixiujinduDetail',
			component: weixiujinduDetail
		}, {
			path: 'weixiujinduAdd',
			component: weixiujinduAdd
		}
		, {
			path: 'fuwuxiangmuList',
			component: fuwuxiangmuList
		}, {
			path: 'fuwuxiangmuDetail',
			component: fuwuxiangmuDetail
		}, {
			path: 'fuwuxiangmuAdd',
			component: fuwuxiangmuAdd
		}
		, {
			path: 'fuwuyuyueList',
			component: fuwuyuyueList
		}, {
			path: 'fuwuyuyueDetail',
			component: fuwuyuyueDetail
		}, {
			path: 'fuwuyuyueAdd',
			component: fuwuyuyueAdd
		}
		, {
			path: 'shequxinwenList',
			component: shequxinwenList
		}, {
			path: 'shequxinwenDetail',
			component: shequxinwenDetail
		}, {
			path: 'shequxinwenAdd',
			component: shequxinwenAdd
		}
		, {
			path: 'storeupList',
			component: storeupList
		}
		, {
			path: 'xiaoqutongzhiList',
			component: xiaoqutongzhiList
		}, {
			path: 'xiaoqutongzhiDetail',
			component: xiaoqutongzhiDetail
		}, {
			path: 'xiaoqutongzhiAdd',
			component: xiaoqutongzhiAdd
		}
		, {
			path: 'cheweixinxiList',
			component: cheweixinxiList
		}, {
			path: 'cheweixinxiDetail',
			component: cheweixinxiDetail
		}, {
			path: 'cheweixinxiAdd',
			component: cheweixinxiAdd
		}
		, {
			path: 'cheweifenpeiList',
			component: cheweifenpeiList
		}, {
			path: 'cheweifenpeiDetail',
			component: cheweifenpeiDetail
		}, {
			path: 'cheweifenpeiAdd',
			component: cheweifenpeiAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/yezhuRegister',
		component: yezhuRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
