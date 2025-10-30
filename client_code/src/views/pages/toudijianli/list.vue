<template>
	<div class="app-contain" :style='{"width":"100%","padding":"0 7%","margin":"0","background":"#fff"}'>
		<div class="bread_view">
			<el-breadcrumb separator="Ξ" class="breadcrumb">
				<el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
				<el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
			</el-breadcrumb>
		</div>
		<div class="back_view" v-if="centerType">
			<el-button class="back_btn" @click="backClick" type="primary">返回</el-button>
		</div>
		<el-form :inline="true" :model="searchQuery" class="list_search">
			<div class="search_view">
				<div class="search_label">
					岗位名称：
				</div>
				<div class="search_box">
					<el-input class="search_inp" v-model="searchQuery.gangweimingcheng" placeholder="岗位名称"
						clearable>
					</el-input>
				</div>
			</div>
			<div class="search_btn_view">
				<el-button class="search_btn" type="primary" @click="searchClick">搜索</el-button>
				<el-button class="add_btn" type="success" v-if="btnAuth('toudijianli','新增')" @click="addClick">新增</el-button>
			</div>
		</el-form>
		<div class="list_bottom">
			<div class="data_box">
				<div class="data_view">
					<el-table v-loading="listLoading" class="data_table" :data="list" border :row-style="{'cursor':'pointer'}"
						@row-click="tableDetailClick" :stripe='false'>
						<el-table-column :resizable='true' align="left" header-align="left" type="selection" width="55" />
						<el-table-column label="序号" width="120" :resizable='true' align="left" header-align="left">
							<template #default="scope">{{ scope.$index + 1}}</template>
						</el-table-column>
						<el-table-column label="岗位名称" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.gangweimingcheng}}
							</template>
						</el-table-column>
						<el-table-column label="岗位类型" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.gangweileixing}}
							</template>
						</el-table-column>
						<el-table-column label="学历要求" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.xueliyaoqiu}}
							</template>
						</el-table-column>
						<el-table-column label="薪资待遇" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.xinzidaiyu}}
							</template>
						</el-table-column>
						<el-table-column label="工作时间" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.gongzuoshijian}}
							</template>
						</el-table-column>
						<el-table-column label="企业账号" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.qiyezhanghao}}
							</template>
						</el-table-column>
						<el-table-column label="企业名称" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.qiyemingcheng}}
							</template>
						</el-table-column>
						<el-table-column label="用户账号" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.yonghuzhanghao}}
							</template>
						</el-table-column>
						<el-table-column label="用户姓名" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.yonghuxingming}}
							</template>
						</el-table-column>
						<el-table-column label="个人简历" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								<el-button v-if="scope.row.gerenjianli" type="text" size="small" @click.stop="download(scope.row.gerenjianli)">下载</el-button>
								<el-button v-else disabled type="text" size="small">无</el-button>
							</template>
						</el-table-column>
						<el-table-column label="投递时间" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.toudishijian}}
							</template>
						</el-table-column>
						<el-table-column label="查阅状态" :resizable='true' align="left" header-align="left">
							<template #default="scope">
								{{scope.row.chayuezhuangtai}}
							</template>
						</el-table-column>
					</el-table>
				</div>
				<el-pagination
					background 
					:layout="layouts.join(',')"
					:total="total" 
					:page-size="listQuery.limit"
					prev-text="<"
					next-text=">"
					:hide-on-single-page="true"
					:style='{"border":"0px solid #eee","padding":"4px 0","margin":"10px 0 20px","whiteSpace":"nowrap","color":"#333","textAlign":"center","flexWrap":"wrap","background":"none","display":"flex","width":"100%","fontWeight":"500","justifyContent":"center"}'
					@size-change="sizeChange"
					@current-change="currentChange" 
					@prev-click="prevClick"
					@next-click="nextClick"  />
			</div>
		</div>
		<el-dialog v-model="preViewVisible" :title="'查看大图'" width="60%" destroy-on-close>
			<img :src="preViewUrl" style="width: 100%;" alt="">
		</el-dialog>
	</div>
</template>

<script setup>
	import {
		ref,
		getCurrentInstance,
		nextTick,
	} from 'vue';
	import {
		useRoute,
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const router = useRouter()
	const route = useRoute()
	//基础信息
	const tableName = 'toudijianli'
	const formName = '投递简历'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	const list = ref([])
	const listQuery = ref({
		page: 1,
		limit: 20,
	})
	const total = ref(0)
	const listLoading = ref(false)
	//权限验证
	const btnAuth = (e,a)=>{
		if(centerType.value){
			return context?.$toolUtil.isBackAuth(e,a)
		}else{
			return context?.$toolUtil.isAuth(e,a)
		}
	}
	const addClick = () => {
		router.push('/index/toudijianliAdd')
	}
	//判断是否从个人中心跳转
	const centerType = ref(false)
	//返回
	const backClick = () => {
		router.push(`/index/${context?.$toolUtil.storageGet('frontSessionTable')}Center`)
	}
	const init = () => {
		if(route.query.centerType){
			centerType.value = true
		}
		getList()
	}
	//搜索
	const searchQuery = ref({})
	//下拉列表
	const searchClick = () => {
		listQuery.value.page = 1
		getList()
	}
	//分页
	const layouts = ref(["total","prev","pager","next","sizes","jumper"])
	const sizeChange = (size) => {
		listQuery.value.limit = size
		getList()
	}
	const currentChange = (page) => {
		listQuery.value.page = page
		getList()
	}
	const prevClick = () => {
		listQuery.value.page = listQuery.value.page - 1
		getList()
	}
	const nextClick = () => {
		listQuery.value.page = listQuery.value.page + 1
		getList()
	}
	//分页
	//列表
	const getList = () => {
		listLoading.value = true
		let params = JSON.parse(JSON.stringify(listQuery.value))
		if(searchQuery.value.gangweimingcheng&&searchQuery.value.gangweimingcheng!=''){
			params.gangweimingcheng = '%' + searchQuery.value.gangweimingcheng + '%'
		}
		context?.$http({
			url: `${tableName}/${centerType.value?'page':'list'}`,
			method: 'get',
			params: params
		}).then(res => {
			listLoading.value = false
			list.value = res.data.data.list
			total.value = Number(res.data.data.total)
		})
	}
	const tableDetailClick = (row) => {
		router.push('toudijianliDetail?id=' + row.id + (centerType.value?'&&centerType=1':''))
	}
	//下载文件
	const download = (file) =>{
		if(!file){
			context?.$toolUtil.message('文件不存在','error')
		}
		const a = document.createElement('a');
		a.style.display = 'none';
		a.setAttribute('target', '_blank');
		file && a.setAttribute('download', file);
		a.href = context?.$config.url + file;
		document.body.appendChild(a);
		a.click();
		document.body.removeChild(a);
	}
	// 查看大图
	const preViewUrl = ref('')
	const preViewVisible = ref(false)
	const preViewClick = (url) =>{
		preViewUrl.value = url
		preViewVisible.value = true
	}
	init()
</script>
<style lang="scss" scoped>
	// 返回盒子
	.back_view {
		border-radius: 0px;
		padding: 0;
		margin: 10px auto;
		background: none;
		display: block;
		width: 100%;
		text-align: right;
		// 返回按钮
		.back_btn {
			border: 0;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 30px;
			outline: none;
			color: #fff;
			background: rgba(64, 158, 255, 1);
			width: auto;
			font-size: 14px;
			height: 32px;
		}
		// 返回按钮-悬浮
		.back_btn:hover {
			background: rgba(64,158,255,.5);
		}
	}
	.bread_view {
		border: 1px solid #eee;
		border-radius: 4px;
		padding: 12px 20px;
		margin: 0px auto 10px;
		background: #f8f8f8;
		width: 100%;
		position: relative;
		:deep(.breadcrumb) {
			font-size: 14px;
			line-height: 1;
			.el-breadcrumb__separator {
				margin: 0 9px;
				color: #ccc;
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
					color: #999;
					display: inline-block;
				}
			}
		}
	}
	// 分类盒子
	.category_view {
		border: 0px solid #eee;
		padding: 0 20px;
		margin: 40px 0;
		background: #fff;
		display: flex;
		width: 100%;
		justify-content: center;
		flex-wrap: wrap;
		// 分类item
		.category {
			cursor: pointer;
			border-radius: 10px;
			padding: 10px;
			margin: 0px 10px 10px;
			color: #000;
			background: url(http://codegen.caihongy.cn/20230904/e8a72c371d0e4ee8a2689c2f530432a0.png) no-repeat left center / auto 100%,url(http://codegen.caihongy.cn/20230904/045cf4720e98473583a6d7c7587fb4d4.png) no-repeat right center / auto 100%,url(http://codegen.caihongy.cn/20230904/160c7c22e4f74c3fb683d00718591ba3.png) repeat-x center center / auto 100%;
			width: 120px;
			box-sizing: border-box;
			opacity: 0.6;
			text-align: center;
		}
		// item-悬浮
		.category:hover {
			color: #333;
			background: url(http://codegen.caihongy.cn/20230904/e8a72c371d0e4ee8a2689c2f530432a0.png) no-repeat left center / auto 100%,url(http://codegen.caihongy.cn/20230904/045cf4720e98473583a6d7c7587fb4d4.png) no-repeat right center / auto 100%,url(http://codegen.caihongy.cn/20230904/160c7c22e4f74c3fb683d00718591ba3.png) repeat-x center center / auto 100%;
			opacity: 1;
		}
		// item-选中
		.categoryActive {
			color: #333;
			background: url(http://codegen.caihongy.cn/20230904/e8a72c371d0e4ee8a2689c2f530432a0.png) no-repeat left center / auto 100%,url(http://codegen.caihongy.cn/20230904/045cf4720e98473583a6d7c7587fb4d4.png) no-repeat right center / auto 100%,url(http://codegen.caihongy.cn/20230904/160c7c22e4f74c3fb683d00718591ba3.png) repeat-x center center / auto 100%;
			opacity: 1;
		}
	}

	//搜索
	.list_search {
		border: 1px solid #ddd;
		padding: 0 20px;
		margin: 20px auto;
		background: #f8f8f8;
		display: flex;
		justify-content: center;
		align-items: center;
		.search_view {
			margin: 0 10px 0 0;
			display: flex;
			align-items: center;
			.search_label {
				margin: 0 10px 0 0;
				color: #666;
				font-weight: 500;
				display: inline-block;
				font-size: 14px;
				line-height: 40px;
				height: 40px;
			}
			.search_box {
				display: flex;
				width: calc(100% - 100px);
				// 输入框
				:deep(.search_inp) {
					border: 1px solid #eee;
					box-shadow: 0 0 0px rgba(85, 255, 255, 0.5);
					padding: 0 10px;
					outline: 0px solid #efefef;
					background: #fff;
					width: 100%;
					outline-offset: 0px;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 200px;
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
		}
		.search_btn_view {
			margin: 20px 0;
			display: flex;
			// 搜索按钮
			.search_btn {
				border: 0;
				cursor: pointer;
				border-radius: 4px;
				padding: 0 30px;
				outline: none;
				margin: 0 10px 0 0;
				color: #fff;
				background: radial-gradient(circle, rgba(22,152,214,1) 35%, rgba(0,107,158,1) 100%);
				width: auto;
				font-size: 14px;
				height: 36px;
			}
			// 搜索按钮-悬浮
			.search_btn:hover {
				background: radial-gradient(circle, rgba(22,152,214,.8) 35%, rgba(0,107,158,.8) 100%);
			}
			// 新增按钮
			.add_btn {
				border: 0;
				cursor: pointer;
				border-radius: 4px;
				padding: 0 30px;
				margin: 0 10px 0 0;
				outline: none;
				color: #fff;
				background: radial-gradient(circle, rgba(245,159,9,1) 0%, rgba(221,156,44,1) 100%);
				width: auto;
				font-size: 14px;
				height: 36px;
			}
			// 新增按钮-悬浮
			.add_btn:hover {
				background: radial-gradient(circle, rgba(245,159,9,.8) 0%, rgba(221,156,44,.8) 100%);
			}
		}
	}

	// 数据盒子
	.list_bottom {
		padding: 0px;
		background: #fff;
		display: flex;
		width: calc(100% - 0px);
		align-items: flex-start;
		flex-wrap: wrap;
		//列表
		.data_box {
			border: 1px solid #ddd;
			padding: 2%;
			background: #f8f8f8;
			width: 100%;
			.data_view {
				border: 0px solid #eee;
				padding: 0px;
				background: none;
				display: flex;
				width: 100%;
				flex-wrap: wrap;
				// 表格样式
				.el-table {
					padding: 0;
					background: #fff;
					width: 100%;
					border-color: #eee;
					border-width: 1px 0 0 1px;
					border-style: solid;
					:deep(.el-table__header-wrapper) {
						thead {
							color: #999;
							background: #f6f6f6;
							font-weight: 500;
							width: 100%;
							tr {
								background: none;
								th {
									padding: 12px 0;
									background: none;
									border-color: #eee;
									border-width: 0 1px 1px 0;
									border-style: solid;
									text-align: left;
									.cell {
										padding: 0 10px;
										word-wrap: normal;
										color: #666;
										word-break: break-all;
										white-space: normal;
										font-weight: bold;
										display: inline-block;
										vertical-align: middle;
										width: 100%;
										line-height: 24px;
										position: relative;
										text-overflow: ellipsis;
										//未选中样式
										.el-checkbox {
											//复选框
											.el-checkbox__inner {
												background: #fff;
												border-color: #ccc;
											}
										}
										//选中样式
										.is-checked {
											//复选框
											.el-checkbox__inner {
												background: #55ffff;
												border-color: #55ffff;
											}
										}
									}
								}
							}
						}
					}
					:deep(.el-table__body-wrapper) {
						tbody {
							width: 100%;
							tr {
								background: #fff;
								td {
									padding: 12px 0;
									color: #666;
									background: #fff;
									border-color: #eee;
									border-width: 0 1px 1px 0;
									border-style: solid;
									text-align: left;
									.cell {
										padding: 0 10px;
										overflow: hidden;
										word-break: break-all;
										white-space: normal;
										line-height: 24px;
										text-overflow: ellipsis;
										//未选中样式
										.el-checkbox {
											//复选框
											.el-checkbox__inner {
												background: #fff;
												border-color: #ccc;
											}
										}
										//选中样式
										.is-checked {
											//复选框
											.el-checkbox__inner {
												background: #55ffff;
												border-color: #55ffff;
											}
										}
									}
								}
							}
							tr:hover {
								td {
									padding: 12px 0;
									color: #333;
									background: #f8f8f8;
									border-color: #eee;
									border-width: 0 1px 1px 0;
									border-style: solid;
									text-align: left;
								}
							}
						}
					}
				}
			}
		}
	}

	// animation
	.animation_box {
		transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
		z-index: initial;
	}
	.animation_box:hover {
		transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, -10px, 0px);
		-webkit-perspective: 1000px;
		perspective: 1000px;
		transition: 0.3s;
	}
	.animation_box img {
		transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
		z-index: initial;
	}
	.animation_box img:hover {
		transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
		-webkit-perspective: 1000px;
		perspective: 1000px;
		transition: 0.3s;
	}
	// animation

	// 分页器
	.el-pagination {
		// 总页码
		:deep(.el-pagination__total) {
			margin: 0 10px 0 0;
			color: #666;
			font-weight: 400;
			display: inline-block;
			vertical-align: top;
			font-size: 13px;
			line-height: 24px;
			height: 24px;
		}
		// 上一页
		:deep(.btn-prev) {
			border: none;
			border-radius: 2px;
			padding: 0;
			margin: 0 5px;
			color: #666;
			background: #f4f4f5;
			display: inline-block;
			vertical-align: top;
			font-size: 13px;
			line-height: 24px;
			min-width: 35px;
			height: 24px;
		}
		// 下一页
		:deep(.btn-next) {
			border: none;
			border-radius: 2px;
			padding: 0;
			margin: 0 5px;
			color: #666;
			background: #f4f4f5;
			display: inline-block;
			vertical-align: top;
			font-size: 13px;
			line-height: 24px;
			min-width: 35px;
			height: 24px;
		}
		// 上一页禁用
		:deep(.btn-prev:disabled) {
			border: none;
			cursor: not-allowed;
			border-radius: 2px;
			padding: 0;
			margin: 0 5px;
			color: #C0C4CC;
			background: #f4f4f5;
			display: inline-block;
			vertical-align: top;
			font-size: 13px;
			line-height: 24px;
			height: 24px;
		}
		// 下一页禁用
		:deep(.btn-next:disabled) {
			border: none;
			cursor: not-allowed;
			border-radius: 2px;
			padding: 0;
			margin: 0 5px;
			color: #C0C4CC;
			background: #f4f4f5;
			display: inline-block;
			vertical-align: top;
			font-size: 13px;
			line-height: 24px;
			height: 24px;
		}
		// 页码
		:deep(.el-pager) {
			padding: 0;
			margin: 0;
			display: inline-block;
			vertical-align: top;
			// 数字
			.number {
				cursor: pointer;
				padding: 0 4px;
				margin: 0 5px;
				color: #666;
				display: inline-block;
				vertical-align: top;
				font-size: 13px;
				line-height: 24px;
				border-radius: 2px;
				background: #f4f4f5;
				text-align: center;
				min-width: 30px;
				height: 24px;
			}
			// 数字悬浮
			.number:hover {
				cursor: pointer;
				padding: 0 4px;
				margin: 0 5px;
				color: #fff;
				display: inline-block;
				vertical-align: top;
				font-size: 13px;
				line-height: 24px;
				border-radius: 2px;
				background: #409EFF;
				text-align: center;
				min-width: 30px;
				height: 24px;
			}
			// 选中
			.number.is-active {
				cursor: default;
				padding: 0 4px;
				margin: 0 5px;
				color: #fff;
				display: inline-block;
				vertical-align: top;
				font-size: 13px;
				line-height: 24px;
				border-radius: 2px;
				background: #409EFF;
				text-align: center;
				min-width: 30px;
				height: 24px;
			}
		}
		// sizes
		:deep(.el-pagination__sizes) {
			box-shadow: none;
			display: inline-block;
			vertical-align: top;
			font-size: 13px;
			line-height: 24px;
			height: 24px;
			.el-select {
				border: 1px solid #DCDFE6;
				cursor: pointer;
				padding: 0;
				color: #606266;
				display: inline-block;
				font-size: 13px;
				line-height: 24px;
				border-radius: 0px;
				outline: 0;
				background: #fff;
				width: 100%;
				text-align: center;
				height: 24px;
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
		// 跳页
		:deep(.el-pagination__jump) {
			margin: 0 0 0 24px;
			color: #606266;
			display: inline-block;
			vertical-align: top;
			font-size: 13px;
			line-height: 28px;
			height: 28px;
			// 输入框
			.el-input {
				border: 1px solid #DCDFE6;
				cursor: pointer;
				padding: 0 3px;
				margin: 0 6px;
				color: #606266;
				display: inline-block;
				font-size: 14px;
				line-height: 24px;
				border-radius: 3px;
				outline: 0;
				background: #FFF;
				width: 38px;
				text-align: center;
				height: 24px;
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
	}
	
	// 热门信息盒子
	.hot_view {
		border: 1px solid #ddd;
		padding: 0;
		margin: 30px auto;
		background: #f8f8f8;
		width: 100%;
		// 标题
		.hot_title {
			margin: 40px auto;
			color: #0266b5;
			background: url(http://codegen.caihongy.cn/20230901/896ea88b0b4446da8dd83c4590e274c3.png) no-repeat left center,url(http://codegen.caihongy.cn/20230901/65df95aed83a4ac6aad345ac24edd952.png) no-repeat right center;
			font-weight: 600;
			width: 550px;
			font-size: 30px;
			text-align: center;
		}

		.hot_list {
			padding: 0 0 0 2%;
			margin: 30px 0 0;
			display: flex;
			width: 100%;
			flex-wrap: wrap;
			// item
			.hot {
				cursor: pointer;
				border: 1px solid #eee;
				padding: 10px 20px 0;
				box-shadow: 0px 22px 0px -16px #eee;
				margin: 0 2% 30px 0;
				background: #fff;
				width: 23%;
				box-sizing: border-box;
				//图片盒子
				.hot_img_view {
					margin: 0 0 10px 0;
					width: 100%;
					font-size: 0;
					height: 240px;
					// 图片
					.hot_img {
						clip-path: polygon(50% 0%, 80% 10%, 100% 35%, 100% 70%, 80% 90%, 50% 100%, 20% 90%, 0% 70%, 0% 35%, 20% 10%);
						object-fit: cover;
						width: 100%;
						height: 100%;
					}
				}
				// 内容盒子
				.hot_content {
					// 名称
					.hot_text {
					padding: 0 16px;
					margin: 0 0 10px;
					overflow: hidden;
					clip-path: polygon(2% 0, 98% 0, 100% 100%, 0% 100%);
					color: #333;
					white-space: nowrap;
					background: #0266b520;
					font-size: 14px;
					line-height: 40px;
					text-overflow: ellipsis;
					text-align: center;
					height: 40px;
					}
				}
			}
		}
	}
</style>