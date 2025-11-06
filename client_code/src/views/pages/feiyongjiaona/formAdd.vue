
<template>
	<div class="app-contain" :style='{"minHeight":"100vh","padding":"0","margin":"20px auto 60px","borderRadius":"20px","background":"none","width":"1200px","position":"relative","height":"100%"}'>
		<div class="bread_view">
			<el-breadcrumb separator="/" class="breadcrumb">
				<el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
				<el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
			</el-breadcrumb>
		</div>
		<el-form ref="formRef" :model="form" class="add_form" label-width="120px" :rules="rules">
			<el-row>
				<el-col :span="24">
					<el-form-item label="缴费编号" prop="jiaofeibianhao">
						<el-input class="list_inp" v-model="form.jiaofeibianhao" placeholder="请输入缴费编号" readonly></el-input>
					</el-form-item>
				</el-col>
				<el-col :span="24">
					<el-form-item label="业主账号" prop="yezhuzhanghao">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.yezhuzhanghao?true:false"
							v-model="form.yezhuzhanghao" 
							placeholder="请选择业主账号"
							style="width:100%;"
							@change="yezhuzhanghaoChange">
							<el-option v-for="(item,index) in yezhuzhanghaoLists" :label="item" :value="item">
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="24">
					<el-form-item label="业主姓名" prop="yezhuxingming">
						<el-input class="list_inp" v-model="form.yezhuxingming" placeholder="业主姓名"
							 type="text" 							:readonly="!isAdd||disabledForm.yezhuxingming?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="住址" prop="zhuzhi">
						<el-input class="list_inp" v-model="form.zhuzhi" placeholder="住址"
							 type="text" 							:readonly="!isAdd||disabledForm.zhuzhi?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="年月" prop="nianyue">
						<el-input class="list_inp" v-model="form.nianyue" placeholder="年月"
							 type="text" 							:readonly="!isAdd||disabledForm.nianyue?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="电费" prop="dianfei">
						<el-input class="list_inp" v-model.number="form.dianfei" placeholder="电费"
							 type="number" 							:readonly="!isAdd||disabledForm.dianfei?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="水费" prop="shuifei">
						<el-input class="list_inp" v-model.number="form.shuifei" placeholder="水费"
							 type="number" 							:readonly="!isAdd||disabledForm.shuifei?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="物业费" prop="wuyefei">
						<el-input class="list_inp" v-model.number="form.wuyefei" placeholder="物业费"
							 type="number" 							:readonly="!isAdd||disabledForm.wuyefei?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="停车费" prop="tingchefei">
						<el-input class="list_inp" v-model.number="form.tingchefei" placeholder="停车费"
							 type="number" 							:readonly="!isAdd||disabledForm.tingchefei?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="应付费用" prop="yingfufeiyong">
						<el-input class="list_inp" v-model="yingfufeiyong" placeholder="应付费用" readonly></el-input>
					</el-form-item>
				</el-col>
				<el-col :span="24">
					<el-form-item label="缴费日期" prop="jiaofeiriqi">
						<el-date-picker
							class="list_date"
							v-model="form.jiaofeiriqi"
							format="YYYY 年 MM 月 DD 日"
							value-format="YYYY-MM-DD"
							type="datetime"
							:readonly="!isAdd||disabledForm.jiaofeiriqi?true:false"
							placeholder="请选择缴费日期"
							style="width: 100%;" />
					</el-form-item>
				</el-col>
			</el-row>
			<div class="formModel_btn_box">
				<el-button class="formModel_cancel" @click="backClick">取消</el-button>
				<el-button class="formModel_confirm" @click="save"
					type="success"
					>
					保存
				</el-button>
			</div>
		</el-form>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		watch,
		onUnmounted,
		onMounted,
		nextTick,
		computed
	} from 'vue';
	import {
		useRoute,
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const route = useRoute()
	const router = useRouter()
	//基础信息
	const tableName = 'feiyongjiaona'
	const formName = '费用缴纳'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//form表单
	const form = ref({
		jiaofeibianhao: getUUID(),
		yezhuzhanghao: '',
		yezhuxingming: '',
		zhuzhi: '',
		nianyue: '',
		dianfei: 0,
		shuifei: 0,
		wuyefei: 0,
		tingchefei: 0,
		yingfufeiyong: 0,
		jiaofeiriqi: '',
		userid: '',
		ispay: '未支付',
	})
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	const disabledForm = ref({
		jiaofeibianhao : false,
		yezhuzhanghao : false,
		yezhuxingming : false,
		zhuzhi : false,
		nianyue : false,
		dianfei : false,
		shuifei : false,
		wuyefei : false,
		tingchefei : false,
		yingfufeiyong : false,
		jiaofeiriqi : false,
		userid : false,
		ispay : false,
	})
	const isAdd = ref(false)
	//表单验证
	//匹配整数
	const validateIntNumber = (rule, value, callback) => {
		if (!value) {
			callback();
		} else if (!context?.$toolUtil.isIntNumer(value)) {
			callback(new Error("请输入整数"));
		} else {
			callback();
		}
	}
	//匹配数字
	const validateNumber = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isNumber(value)) {
			callback(new Error("请输入数字"));
		} else {
			callback();
		}
	}
	//匹配手机号码
	const validateMobile = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isMobile(value)) {
			callback(new Error("请输入正确的手机号码"));
		} else {
			callback();
		}
	}
	//匹配电话号码
	const validatePhone = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isPhone(value)) {
			callback(new Error("请输入正确的电话号码"));
		} else {
			callback();
		}
	}
	//匹配邮箱
	const validateEmail = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isEmail(value)) {
			callback(new Error("请输入正确的邮箱地址"));
		} else {
			callback();
		}
	}
	//匹配身份证
	const validateIdCard = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.checkIdCard(value)) {
			callback(new Error("请输入正确的身份证号码"));
		} else {
			callback();
		}
	}
	//匹配网站地址
	const validateUrl = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isURL(value)) {
			callback(new Error("请输入正确的URL地址"));
		} else {
			callback();
		}
	}
	const rules = ref({
		jiaofeibianhao: [
		],
		yezhuzhanghao: [
		],
		yezhuxingming: [
		],
		zhuzhi: [
		],
		nianyue: [
		],
		dianfei: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		shuifei: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		wuyefei: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		tingchefei: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		yingfufeiyong: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		jiaofeiriqi: [
		],
		userid: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		ispay: [
		],
	})
	//业主账号列表
	const yezhuzhanghaoLists = ref([])
	const yingfufeiyong =computed(()=>{
		let c = form.value
		let a = Number(c.dianfei)+Number(c.shuifei)+Number(c.wuyefei)+Number(c.tingchefei)
		form.value.yingfufeiyong = a?a.toFixed(2):0
		return a?a.toFixed(2):0
	})
	//methods

	//methods
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init = (formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null) => {
			form.value.jiaofeiriqi = context?.$toolUtil.getCurDate()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			// getInfo()
			for(let x in row){
				if(x=='jiaofeibianhao'){
					form.value.jiaofeibianhao = row[x];
					disabledForm.value.jiaofeibianhao = true;
					continue;
				}
				if(x=='yezhuzhanghao'){
					form.value.yezhuzhanghao = row[x];
					disabledForm.value.yezhuzhanghao = true;
					continue;
				}
				if(x=='yezhuxingming'){
					form.value.yezhuxingming = row[x];
					disabledForm.value.yezhuxingming = true;
					continue;
				}
				if(x=='zhuzhi'){
					form.value.zhuzhi = row[x];
					disabledForm.value.zhuzhi = true;
					continue;
				}
				if(x=='nianyue'){
					form.value.nianyue = row[x];
					disabledForm.value.nianyue = true;
					continue;
				}
				if(x=='dianfei'){
					form.value.dianfei = row[x];
					disabledForm.value.dianfei = true;
					continue;
				}
				if(x=='shuifei'){
					form.value.shuifei = row[x];
					disabledForm.value.shuifei = true;
					continue;
				}
				if(x=='wuyefei'){
					form.value.wuyefei = row[x];
					disabledForm.value.wuyefei = true;
					continue;
				}
				if(x=='tingchefei'){
					form.value.tingchefei = row[x];
					disabledForm.value.tingchefei = true;
					continue;
				}
				if(x=='yingfufeiyong'){
					form.value.yingfufeiyong = row[x];
					disabledForm.value.yingfufeiyong = true;
					continue;
				}
				if(x=='jiaofeiriqi'){
					form.value.jiaofeiriqi = row[x];
					disabledForm.value.jiaofeiriqi = true;
					continue;
				}
				if(x=='userid'){
					form.value.userid = row[x];
					disabledForm.value.userid = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			form.value.ispay='未支付'
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('frontSessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
		})
		context?.$http({
			url: `option/yezhu/yezhuzhanghao`,
			method: 'get'
		}).then(res=>{
			yezhuzhanghaoLists.value = res.data.data
		})
		//由上级字段带出不可改
		disabledForm.value.yezhuxingming = true;
		//由上级字段带出不可改
		disabledForm.value.zhuzhi = true;
	}
	//初始化
	//取消
	const backClick = () => {
		history.back()
	}
	//业主账号回调
	const yezhuzhanghaoChange=()=>{
		context?.$http({
			url: `follow/yezhu/yezhuzhanghao?columnValue=` + form.value.yezhuzhanghao,
			method: 'get'
		}).then(res=>{
			//带出业主姓名字段
			if(res.data.data.yezhuxingming){
				form.value.yezhuxingming = res.data.data.yezhuxingming
			}
			//带出住址字段
			if(res.data.data.zhuzhi){
				form.value.zhuzhi = res.data.data.zhuzhi
			}
		})
	}
	//提交
	const save=()=>{
		form.value.userid = context?.$toolUtil.storageGet('userid')
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = context?.$toolUtil.storageGet('userid')
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(res=>{
								context?.$toolUtil.message(`操作成功`,'success',()=>{
									history.back()
								})
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
						context?.$toolUtil.message(`操作成功`,'success',()=>{
							history.back()
						})
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
		context?.$http({
			url: `${crossTable.value}/update`,
			method: 'post',
			data: row
		}).then(res=>{})
	}
	onMounted(()=>{
		type.value = route.query.type?route.query.type:'add'
		let row = null
		let table = null
		let statusColumnName = null
		let tips = null
		let statusColumnValue = null
		if(type.value == 'cross'){
			row = context?.$toolUtil.storageGet('crossObj')?JSON.parse(context?.$toolUtil.storageGet('crossObj')):{}
			table = context?.$toolUtil.storageGet('crossTable')
			statusColumnName = context?.$toolUtil.storageGet('crossStatusColumnName')
			tips = context?.$toolUtil.storageGet('crossTips')
			statusColumnValue = context?.$toolUtil.storageGet('crossStatusColumnValue')
		}
		init(route.query.id?route.query.id:null, type.value,'', row, table, statusColumnName, tips, statusColumnValue)
	})
	
</script>
<style lang="scss" scoped>
	// 面包屑盒子
	.bread_view {
		border-radius: 0px;
		padding: 0px 20px 10px;
		margin: 0px auto;
		background: none;
		width: calc(100% - 0px);
		border-color: #66666650;
		border-width: 0 0 1px;
		position: relative;
		border-style: solid;
		:deep(.breadcrumb) {
			font-size: 14px;
			line-height: 1;
			.el-breadcrumb__separator {
				margin: 0 9px;
				color: #333;
				font-weight: 500;
			}
			.first_breadcrumb {
				.el-breadcrumb__inner {
					color: #333;
					display: inline-block;
				}
			}
			.second_breadcrumb {
				.el-breadcrumb__inner {
					color: #333;
					display: inline-block;
				}
			}
		}
	}
	// 表单
	.add_form{
		border: 0px solid #27bacc30;
		border-radius: 0px;
		padding: 30px 7%;
		background: none;
		// form item
		:deep(.el-form-item) {
			border: 0px solid #eee;
			padding: 6px 0;
			margin: 0 0 20px 0;
			background: none;
			display: flex;
			//label
			.el-form-item__label {
			 background: none;
			 display: block;
			 width: auto;
			 min-width: 150px;
			 text-align: right;
			}
			// 内容盒子
			.el-form-item__content {
				display: flex;
				width: calc(100% - 150px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					padding: 0 10px;
					background: #fff;
					width: 50%;
					border-color: #ddd;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 350px;
					height: 36px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
						padding: 0;
					}
					.is-focus {
						box-shadow: none !important;
					}
				}
				//日期选择器
				.list_date {
					border-radius: 0px;
					background: #fff;
					width: 50%;
					border-color: #ddd;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 300px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
					}
				}
				// 下拉框
				.list_sel {
					border-radius: 0px;
					padding: 0 10px;
					background: #fff;
					width: 50%;
					border-color: #ddd;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 300px;
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
							.el-input__wrapper{
								border: none;
								box-shadow: none;
								background: none;
								border-radius: 0;
								height: 100%;
								padding: 0;
							}
							.is-focus {
								box-shadow: none !important;
							}
						}
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		padding: 0 150px;
		display: flex;
		width: 100%;
		justify-content: center;
		align-items: center;
		.formModel_cancel {
			border: 0px solid #ccc;
			cursor: pointer;
			border-radius: 2px;
			padding: 0 40px;
			margin: 0 20px 0 0;
			color: #333;
			background: linear-gradient(270deg, rgba(242,242,242,1) 0%, rgba(210,210,210,1) 100%);
			width: auto;
			font-size: 14px;
			line-height: 40px;
			height: 40px;
		}
		.formModel_cancel:hover {
		}
		
		.formModel_confirm {
			border: 0;
			cursor: pointer;
			border-radius: 2px;
			padding: 0 40px;
			margin: 0 20px 0 0;
			color: #333;
			background: linear-gradient(270deg, rgba(206,236,255,1) 0%, rgba(135,206,250,1) 100%);
			width: auto;
			font-size: 14px;
			line-height: 40px;
			height: 40px;
		}
		.formModel_confirm:hover {
		}
	}
</style>