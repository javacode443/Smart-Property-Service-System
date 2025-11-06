<template>
	<div>
		<el-dialog v-model="formVisible" :title="formTitle" width="60%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" label-width="$template2.back.add.form.base.labelWidth" :rules="rules">
				<el-row>
					<el-col :span="12">
						<el-form-item label="缴费编号" prop="jiaofeibianhao">
							<el-input class="list_inp" v-model="form.jiaofeibianhao" :readonly="true" placeholder="缴费编号" />
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="业主账号" prop="yezhuzhanghao">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.yezhuzhanghao?true:false"
								v-model="form.yezhuzhanghao" 
								placeholder="请选择业主账号"
								@change="yezhuzhanghaoChange">
								<el-option v-for="(item,index) in yezhuzhanghaoLists" :label="item" :value="item">
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="业主姓名" prop="yezhuxingming">
							<el-input class="list_inp" v-model="form.yezhuxingming" placeholder="业主姓名"
								 type="text" 								:readonly="!isAdd||disabledForm.yezhuxingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="住址" prop="zhuzhi">
							<el-input class="list_inp" v-model="form.zhuzhi" placeholder="住址"
								 type="text" 								:readonly="!isAdd||disabledForm.zhuzhi?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="年月" prop="nianyue">
							<el-input class="list_inp" v-model="form.nianyue" placeholder="年月"
								 type="text" 								:readonly="!isAdd||disabledForm.nianyue?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="电费" prop="dianfei">
							<el-input class="list_inp" v-model.number="form.dianfei" placeholder="电费"
								 type="number" 								:readonly="!isAdd||disabledForm.dianfei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="水费" prop="shuifei">
							<el-input class="list_inp" v-model.number="form.shuifei" placeholder="水费"
								 type="number" 								:readonly="!isAdd||disabledForm.shuifei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="物业费" prop="wuyefei">
							<el-input class="list_inp" v-model.number="form.wuyefei" placeholder="物业费"
								 type="number" 								:readonly="!isAdd||disabledForm.wuyefei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="停车费" prop="tingchefei">
							<el-input class="list_inp" v-model.number="form.tingchefei" placeholder="停车费"
								 type="number" 								:readonly="!isAdd||disabledForm.tingchefei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="应付费用" prop="yingfufeiyong">
							<el-input class="list_inp" v-model="yingfufeiyong" :readonly="true" placeholder="应付费用" />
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
								placeholder="请选择缴费日期" />
						</el-form-item>
					</el-col>
				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="formModel_cancel" @click="closeClick">取消</el-button>
					<el-button class="formModel_confirm" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
	const context = getCurrentInstance()?.appContext.config.globalProperties;	
	const emit = defineEmits(['formModelChange'])
	//基础信息
	const tableName = 'feiyongjiaona'
	const formName = '费用缴纳'
	//基础信息
	//form表单
	const form = ref({})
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
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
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
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//业主账号列表
	const yezhuzhanghaoLists = ref([])
	const yingfufeiyong =computed(()=>{
		let c = form.value
		let a = c.dianfei+c.shuifei+c.wuyefei+c.tingchefei
		form.value.yingfufeiyong = a?a.toFixed(2) : 0
		return a?a.toFixed(2) : 0
	})
	//methods

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			jiaofeibianhao: getUUID(),
			yezhuzhanghao: '',
			yezhuxingming: '',
			zhuzhi: '',
			nianyue: '',
			dianfei: '',
			shuifei: '',
			wuyefei: '',
			tingchefei: '',
			yingfufeiyong: '',
			jiaofeiriqi: '',
			userid: '',
			ispay: '未支付',
		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
			form.value.jiaofeiriqi = context?.$toolUtil.getCurDate()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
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
			formVisible.value = true
		}

		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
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
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	const yezhuzhanghaoChange=()=>{
		context?.$http({
			url: `follow/yezhu/yezhuzhanghao?columnValue=` + form.value.yezhuzhanghao,
			method: 'get'
		}).then(res=>{
			if(res.data.data.yezhuxingming){
				form.value.yezhuxingming = res.data.data.yezhuxingming
			}
			if(res.data.data.zhuzhi){
				form.value.zhuzhi = res.data.data.zhuzhi
			}
		})
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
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
								emit('formModelChange')
								context?.$toolUtil.message(`操作成功`,'success',()=>{
									formVisible.value = false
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
						emit('formModelChange')
						context?.$toolUtil.message(`操作成功`,'success',()=>{
							formVisible.value = false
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
</script>
<style lang="scss" scoped>
	// 表单
	.formModel_form{
		border: 0px solid #ddd;
		border-radius: 4px;
		padding: 30px;
		margin: 0;
		background: #fff;
		// form item
		:deep(.el-form-item) {
			margin: 0 150px 20px 0;
			background: none;
			display: flex;
			//label
			.el-form-item__label {
			 background: none;
			 font-weight: 500;
			 display: block;
			 width: auto;
			 min-width: 130px;
			 text-align: right;
			}
			// 内容盒子
			.el-form-item__content {
				display: flex;
				width: calc(100% - 120px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					border: 4px solid #b9c8d2;
					border-radius: 0px;
					padding: 0 10px;
					background: #fff;
					width: auto;
					line-height: 32px;
					box-sizing: border-box;
					min-width: 200px;
					height: 40px;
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
					border: 4px solid #b9c8d2;
					border-radius: 0px;
					background: #fff;
					width: auto;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 200px;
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
					border: 4px solid #b9c8d2;
					border-radius: 0px;
					padding: 0 10px;
					background: #fff;
					width: auto;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 200px;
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
		padding: 20px 0 20px 150px;
		display: flex;
		width: 100%;
		justify-content: flex-start;
		align-items: center;
		.formModel_cancel {
			border: 0;
			cursor: pointer;
			border-radius: 20px;
			padding: 0 30px;
			margin: 0 20px 0 0;
			color: #fff;
			background: linear-gradient(180deg, rgba(255,198,201,1) 0%, rgba(190,105,109,1) 100%);
			width: auto;
			font-size: 16px;
			min-width: 120px;
			height: 45px;
		}
		.formModel_cancel:hover {
		}
		
		.formModel_confirm {
			border: 0;
			cursor: pointer;
			border-radius: 20px;
			padding: 0 30px;
			margin: 0 20px 0 0;
			color: #fff;
			background: linear-gradient(180deg, rgba(193,239,255,1) 0%, rgba(41,139,161,1) 100%);
			width: auto;
			font-size: 16px;
			min-width: 120px;
			height: 45px;
		}
		.formModel_confirm:hover {
		}
	}
</style>