<template>
	<div>
		<div class="register_view">
			<div class="outTitle_view">
				<div class="outTilte">{{projectName}}注册</div>
			</div>
			<el-form :model="registerForm" class="register_form">
				<div class="list_item">
					<div class="list_label">企业账号：</div>
					<input class="list_inp"
					 v-model="registerForm.qiyezhanghao" 
					 placeholder="请输入企业账号"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">密码：</div>
					<input class="list_inp"
					 v-model="registerForm.mima" 
					 placeholder="请输入密码"
					 type="password"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">确认密码：</div>
					<input class="list_inp" v-model="registerForm.mima2" type="password" placeholder="请输入确认密码" />
				</div>
				<div class="list_item">
					<div class="list_label">企业名称：</div>
					<input class="list_inp"
					 v-model="registerForm.qiyemingcheng" 
					 placeholder="请输入企业名称"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">封面：</div>
					<div class="list_file_list">
						<uploads
							action="file/upload" 
							tip="请上传封面" 
							:limit="3" 
							style="width: 100%;text-align: left;"
							:fileUrls="registerForm.fengmian?registerForm.fengmian:''" 
							@change="fengmianUploadSuccess">
						</uploads>
					</div>
				</div>
				<div class="list_item">
					<div class="list_label">联系人：</div>
					<input class="list_inp"
					 v-model="registerForm.lianxiren" 
					 placeholder="请输入联系人"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">联系电话：</div>
					<input class="list_inp"
					 v-model="registerForm.lianxidianhua" 
					 placeholder="请输入联系电话"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">企业地址：</div>
					<input class="list_inp"
					 v-model="registerForm.qiyedizhi" 
					 placeholder="请输入企业地址"
					 type="text"
					 />
				</div>
				<div class="list_item">
					<div class="list_label">工作环境：</div>
					<input class="list_inp"
					 v-model="registerForm.gongzuohuanjing" 
					 placeholder="请输入工作环境"
					 type="text"
					 />
				</div>
				<div class="list_btn">
					<el-button class="register" type="success" @click="handleRegister">注册</el-button>
					<div class="r-login" @click="close">已有账号，直接登录</div>
				</div>
			</el-form>	
		</div>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		nextTick,
	} from 'vue';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context?.$project.projectName
	//获取注册类型
	import { useRoute } from 'vue-router';
	const route = useRoute()
	const tableName = ref('qiye')
	
	
	const registerForm = ref({
         sfsh: '待审核',
	})
	const init=()=>{
	}
    const fengmianUploadSuccess=(fileUrls)=> {
        registerForm.value.fengmian = fileUrls;
    }
	// 多级联动参数
	//注册按钮
	const handleRegister = () => {
		let url = tableName.value +"/register";
		if((!registerForm.value.qiyezhanghao)){
			context?.$toolUtil.message(`企业账号不能为空`,'error')
			return false
		}
		if((!registerForm.value.mima)){
			context?.$toolUtil.message(`密码不能为空`,'error')
			return false
		}
		if(registerForm.value.mima!=registerForm.value.mima2){
			context?.$toolUtil.message('两次密码输入不一致','error')
			return false
		}
		if((!registerForm.value.qiyemingcheng)){
			context?.$toolUtil.message(`企业名称不能为空`,'error')
			return false
		}
		if(registerForm.value.fengmian!=null){
			registerForm.value.fengmian = registerForm.value.fengmian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		if(registerForm.value.lianxidianhua&&(!context?.$toolUtil.isMobile(registerForm.value.lianxidianhua))){
			context?.$toolUtil.message(`联系电话应输入手机格式`,'error')
			return false
		}
		
		context?.$http({
			url:url,
			method:'post',
			data:registerForm.value
		}).then(res=>{
			context?.$toolUtil.message('注册成功','success', obj=>{
				context?.$router.push({
					path: "/login"
				});
			})
		})
	}
	//公共方法
	const getUUID=()=> {
		return new Date().getTime();
	}
	//返回登录
	const close = () => {
		context?.$router.push({
			path: "/login"
		});
	}
	init()
</script>
<style lang="scss" scoped>
	.register_view {
		background-repeat: no-repeat;
		flex-direction: column;
		background-size: cover;
		background: url(http://codegen.caihongy.cn/20230831/33e611d504bf4e0090716c4c5b1fc17c.jpg);
		display: flex;
		min-height: 100vh;
		justify-content: center;
		align-items: center;
		position: relative;
		background-position: center center;
		// 标题盒子
		.outTitle_view {
			padding: 0px;
			margin: 20px 0 0;
			display: flex;
			align-items: center;
			.outTilte {
				border: 4px solid #fff;
				border-radius: 0px;
				padding: 10px 20px;
				color: #fff;
				font-size: 30px;
			}
		}
		// 表单盒子
		.register_form {
			border-radius: 0;
			padding: 50px 50px 50px;
			margin: 20px 0;
			clip-path: polygon(0 7%, 7% 7%, 7% 0, 93% 0, 93% 7%, 100% 7%, 100% 93%, 93% 93%, 93% 100%, 7% 100%, 7% 93%, 0 93%);
			background: url(http://codegen.caihongy.cn/20230831/64507a05f4174300a6d43b9a26db9ea0.png) no-repeat center center / 80% auto,#fff;
			display: flex;
			width: 800px;
			justify-content: center;
			flex-wrap: wrap;
		}
		// item盒子
		.list_item {
			margin: 0 0 12px;
			display: flex;
			width: 80%;
			justify-content: flex-start;
			align-items: center;
			// label
			.list_label {
				width: 100px;
				font-size: 14px;
				box-sizing: border-box;
				text-align: right;
			}
			// 输入框
			:deep(.list_inp) {
				border: 1px solid #ddd;
				border-radius: 4px;
				box-shadow: 0 2px 6px #e3e2e8;
				padding: 0 10px;
				width: calc(100% - 120px);
				line-height: 36px;
				box-sizing: border-box;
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
		}
		//图片上传样式
		.list_file_list  {
			//提示语
			:deep(.el-upload__tip){
				margin: 7px 0 0;
				color: #999;
				display: flex;
				font-size: 14px;
				justify-content: flex-start;
				align-items: center;
			}
			//外部盒子
			:deep(.el-upload--picture-card){
				border: 1px solid #ddd;
				cursor: pointer;
				background-color: #fff;
				border-radius: 4px;
				box-shadow: 0 2px 6px #e3e2e8;
				width: 160px;
				line-height: 70px;
				text-align: center;
				height: 60px;
				//图标
				.el-icon{
					color: #bbb;
					font-size: 32px;
				}
			}
			:deep(.el-upload-list__item) {
				border: 1px solid #ddd;
				cursor: pointer;
				background-color: #fff;
				border-radius: 4px;
				box-shadow: 0 2px 6px #e3e2e8;
				width: 160px;
				line-height: 70px;
				text-align: center;
				height: 60px;
			}
		}
		//按钮盒子
		.list_btn {
			margin: 20px 0 0;
			display: flex;
			width: 100%;
			justify-content: center;
			align-items: center;
			flex-wrap: wrap;
			//注册按钮
			.register {
					border: none;
					border-radius: 6px;
					color: #fff;
					background: #006b9e;
					width: 250px;
					font-size: 20px;
					height: 40px;
			}
			//注册按钮悬浮样式
			.register:hover {
				border: none;
				border-radius: 6px;
				background: #006b9e;
				width: 250px;
				font-size: 20px;
				opacity: 0.8;
				height: 40px;
			}
			//已有账号
			.r-login {
				cursor: pointer;
				padding: 10px 0 0;
				color: #999;
				width: 80%;
				font-size: 14px;
				text-align: right;
			}
		}
	}
</style>