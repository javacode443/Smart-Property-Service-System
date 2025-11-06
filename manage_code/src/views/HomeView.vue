<template>
	<div class="home_view">
		<div class="projectTitle">欢迎使用 {{projectName}}</div>
		<div class="count_list">
			<el-collapse-transition v-if="btnAuth('guzhangbaoxiu','首页总数')">
				<el-card v-show="countTypeList.closeguzhangbaoxiuCountType" class="card_view">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								故障报修
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenguzhangbaoxiuCountType')" class="showIcons"
									:class="countTypeList.hiddenguzhangbaoxiuCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closeguzhangbaoxiuCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
							
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenguzhangbaoxiuCountType">
							<div class="count_title">故障报修总数</div>
							<div class="count_num">{{guzhangbaoxiuCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('feiyongjiaona','首页总数')">
				<el-card v-show="countTypeList.closefeiyongjiaonaCountType" class="card_view">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								费用缴纳
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenfeiyongjiaonaCountType')" class="showIcons"
									:class="countTypeList.hiddenfeiyongjiaonaCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closefeiyongjiaonaCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
							
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenfeiyongjiaonaCountType">
							<div class="count_title">费用缴纳总数</div>
							<div class="count_num">{{feiyongjiaonaCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('fuwuyuyue','首页总数')">
				<el-card v-show="countTypeList.closefuwuyuyueCountType" class="card_view">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								服务预约
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenfuwuyuyueCountType')" class="showIcons"
									:class="countTypeList.hiddenfuwuyuyueCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closefuwuyuyueCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
							
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenfuwuyuyueCountType">
							<div class="count_title">服务预约总数</div>
							<div class="count_num">{{fuwuyuyueCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
		</div>
	</div>
</template>

<script setup>
	import {
		inject,
		nextTick,
		ref,
		getCurrentInstance
	} from 'vue';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context.$project.projectName
	const countTypeList = ref({
	})
	const getCountList=()=>{
		countTypeList.value.closeguzhangbaoxiuCountType = true
		countTypeList.value.hiddenguzhangbaoxiuCountType = true
		if(btnAuth('guzhangbaoxiu','首页总数')){
			getguzhangbaoxiuCount()
		}
		countTypeList.value.closefeiyongjiaonaCountType = true
		countTypeList.value.hiddenfeiyongjiaonaCountType = true
		if(btnAuth('feiyongjiaona','首页总数')){
			getfeiyongjiaonaCount()
		}
		countTypeList.value.closefuwuyuyueCountType = true
		countTypeList.value.hiddenfuwuyuyueCountType = true
		if(btnAuth('fuwuyuyue','首页总数')){
			getfuwuyuyueCount()
		}
	}
	const guzhangbaoxiuCount = ref(0)
	const getguzhangbaoxiuCount = () => {
		context?.$http({
			url:'guzhangbaoxiu/count',
			method: 'get'
		}).then(res=>{
			guzhangbaoxiuCount.value = res.data.data
		})
	}
	const feiyongjiaonaCount = ref(0)
	const getfeiyongjiaonaCount = () => {
		context?.$http({
			url:'feiyongjiaona/count',
			method: 'get'
		}).then(res=>{
			feiyongjiaonaCount.value = res.data.data
		})
	}
	const fuwuyuyueCount = ref(0)
	const getfuwuyuyueCount = () => {
		context?.$http({
			url:'fuwuyuyue/count',
			method: 'get'
		}).then(res=>{
			fuwuyuyueCount.value = res.data.data
		})
	}
	const countTypeClick = (e) => {
		countTypeList.value[e] = !countTypeList.value[e]
	}
	const init=()=>{
		getCountList()
	}
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	init()
</script>
<style lang="scss">
	.projectTitle{
		padding: 20px 0;
		margin: 20px 0 20px;
		color: #333;
		font-weight: bold;
		display: flex;
		width: 100%;
		font-size: 30px;
		justify-content: center;
		align-items: center;
		height: auto;
	}

	.showIcons {
		transition: transform 0.3s;
		margin-right: 10px;
	}

	.showIcons1 {
		transform: rotate(-180deg);
	}
	
	// 总数盒子
	.count_list{
		padding: 0 0 20px;
		display: flex;
		width: 100%;
		justify-content: center;
		align-items: flex-start;
		flex-wrap: wrap;
		// 总数card
		.card_view {
			border: 0px solid #fccb8250;
			border-radius: 0;
			box-shadow: 0px 0px 0px rgba(0,0,0,.12);
			margin: 0 1% 20px;
			width: 23%;
			box-sizing: border-box;
			height: auto;
			// card头部
			.el-card__header {
				border: 0px solid #eee;
				background: linear-gradient(180deg, rgba(193,239,255,1) 0%, rgba(41,139,161,1) 100%);
				width: 100%;
				border-width: 0 0 0px;
				// 头部盒子
				.index_card_head {
					display: flex;
					width: 100%;
					justify-content: space-between;
					align-items: center;
					height: 10px;
					// 标题
					.card_head_title {
						color: #333;
						font-size: 14px;
					}
					// 按钮盒子
					.card_head_right {
						display: flex;
						align-items: center;
						// 按钮
						.el-icon {
							cursor: pointer;
							color: #333;
							font-size: 20px;
						}
					}
				}
			}
			// body
			.el-card__body {
				padding: 0;
				background: #fff;
				border-color: #eee;
				border-width: 0 1px 1px;
				border-style: solid;
				// body盒子
				.count_item{
					padding: 30px;
					display: flex;
					justify-content: center;
					align-items: center;
					text-align: center;
					// 总数标题
					.count_title{
						margin: 0 10px 0 0;
						color: #666;
						font-weight: 500;
						display: inline-block;
						font-size: 16px;
						line-height: 1.5;
					}
					// 总数数字
					.count_num{
						color: #c00;
						font-weight: 600;
						display: inline-block;
						font-size: 26px;
						line-height: 1.5;
					}
				}
			}
		}
	}
	// 首页盒子
	.home_view {
		padding: 0px 20px;
		margin: 0;
		background: url(http://clfile.zggen.cn/20240418/c852d42abf3c4bbc873ed4c1350dccce.png) no-repeat center top / 100% 100% !important;
		width: 100%;
		min-height: 100vh;
		height: auto;
	}
	// 统计图盒子
	.card_list {
		padding: 0 0 20px;
		display: flex;
		width: 100%;
		justify-content: space-between;
		align-items: flex-start;
		flex-wrap: wrap;
		// 统计图card
		.card_view {
			border: 0px solid #fccb8250;
			border-radius: 0;
			box-shadow: 0px 0px 0px rgba(0,0,0,.12);
			margin: 10px;
			width: calc(33.33% - 20px);
			box-sizing: border-box;
			height: auto;
			// 头部
			.el-card__header {
				border: 0px solid #eee;
				background: linear-gradient(180deg, rgba(193,239,255,1) 0%, rgba(41,139,161,1) 100%);
				width: 100%;
				border-width: 0 0 0px;
				// 头部盒子
				.index_card_head {
					display: flex;
					width: 100%;
					justify-content: space-between;
					align-items: center;
					height: 10px;
					// 标题
					.card_head_title {
						color: #333;
						font-size: 14px;
					}
					// 按钮盒子
					.card_head_right {
						display: flex;
						align-items: center;
						// 按钮
						.el-icon{
							cursor: pointer;
							color: #333;
							font-size: 20px;
						}
					}
				}
			}
			// body
			.el-card__body {
				padding: 0;
				background: #fff;
				border-color: #eee;
				border-width: 0 1px 1px;
				border-style: solid;
				// body盒子
				.card_item{
					padding: 10px;
					text-align: center;
				}
			}
		}
	}
</style>
