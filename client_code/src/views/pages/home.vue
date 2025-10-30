<template>
	<div>
		<div class="home_box">
			<!-- 招聘信息推荐 -->
			<div class="recomList_view">
				<div class="recomList_title">招聘信息推荐</div>
				<div class="recommend_list_one">
					<div class="recommend_item animation_box" v-for="(item,index) in zhaopinxinxiRecomList" :key="index" @click="detailClick('zhaopinxinxi',item.id)">
						<div class="recommend_img_box">
							<img class="recommend_img" v-if="isHttp(item.fengmian)" :src="item.fengmian.split(',')[0]" alt="">
							<img class="recommend_img" v-else :src="item.fengmian?$config.url + item.fengmian.split(',')[0]:''" alt="">
						</div>
						<div class="recommend_content">
							<div class="recommend_title">
								{{item.gangweimingcheng}}
							</div>
							<div class="recommend_title">
								薪资待遇：{{item.xinzidaiyu}}
							</div>
							<div class="recommend_title">
								企业名称：{{item.qiyemingcheng}}
							</div>
							<div class="recommend_one_bottom">
								<div class="recommend_like" v-if="item.thumbsupnum">
									<span class="iconfont icon-thumb-up-line1 like_icon"></span>
									<div class="like_num">{{item.thumbsupnum}}</div>
								</div>
								<div class="recommend_collect" v-if="item.storeupnum">
									<el-icon><StarFilled /></el-icon>
									<div class="collect_num">{{item.storeupnum}}</div>
								</div>
								<div class="recommend_clickNum" v-if="item.clicknum">
									<el-icon><View /></el-icon>
									<div class="clickNum_num">{{item.clicknum}}</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="recommend_more_view" @click="moreClick('zhaopinxinxi')">
					<span class="recommend_more_text">更多</span>
					<el-icon><DArrowRight /></el-icon>
				</div>
			</div>
			<!-- 招聘信息首页展示 -->
			<div class="homeList_view">
				<div class="homeList_title">招聘信息展示</div>
				<div class="home_list_three">
					<div class="home_item1">
						<div class="item1_top animation_box" v-if="zhaopinxinxiHomeList.length>0" @click="detailClick('zhaopinxinxi',zhaopinxinxiHomeList[0].id)">
							<div class="home_img_box">
								<img class="home_img" v-if="isHttp(zhaopinxinxiHomeList[0].fengmian)" :src="zhaopinxinxiHomeList[0].fengmian.split(',')[0]" alt="">
								<img class="home_img" v-else :src="zhaopinxinxiHomeList[0].fengmian?$config.url + zhaopinxinxiHomeList[0].fengmian.split(',')[0]:''" alt="">
							</div>
							<div class="home_content">
								<div class='home_title'>
									{{zhaopinxinxiHomeList[0].gangweimingcheng}}
								</div>
								<div class='home_title'>
									薪资待遇：{{zhaopinxinxiHomeList[0].xinzidaiyu}}
								</div>
								<div class='home_title'>
									企业名称：{{zhaopinxinxiHomeList[0].qiyemingcheng}}
								</div>
							</div>
						</div>
						<div class="item1_bottom">
							<div class="item1_bottom_left animation_box" v-if="zhaopinxinxiHomeList.length>1" @click="detailClick('zhaopinxinxi',zhaopinxinxiHomeList[1].id)">
								<div class="home_img_box">
									<img class="home_img" v-if="isHttp(zhaopinxinxiHomeList[1].fengmian)" :src="zhaopinxinxiHomeList[1].fengmian.split(',')[0]" alt="">
									<img class="home_img" v-else :src="zhaopinxinxiHomeList[1].fengmian?$config.url + zhaopinxinxiHomeList[1].fengmian.split(',')[0]:''" alt="">
								</div>
								<div class="home_content">
									<div class='home_title'>
										{{zhaopinxinxiHomeList[1].gangweimingcheng}}
									</div>
									<div class='home_title'>
										薪资待遇：{{zhaopinxinxiHomeList[1].xinzidaiyu}}
									</div>
									<div class='home_title'>
										企业名称：{{zhaopinxinxiHomeList[1].qiyemingcheng}}
									</div>
								</div>
							</div>
							<div class="item1_bottom_right animation_box" v-if="zhaopinxinxiHomeList.length>2" @click="detailClick('zhaopinxinxi',zhaopinxinxiHomeList[2].id)">
								<div class="home_img_box">
									<img class="home_img" v-if="isHttp(zhaopinxinxiHomeList[2].fengmian)" :src="zhaopinxinxiHomeList[2].fengmian.split(',')[0]" alt="">
									<img class="home_img" v-else :src="zhaopinxinxiHomeList[2].fengmian?$config.url + zhaopinxinxiHomeList[2].fengmian.split(',')[0]:''" alt="">
								</div>
								<div class="home_content">
									<div class='home_title'>
										{{zhaopinxinxiHomeList[2].gangweimingcheng}}
									</div>
									<div class='home_title'>
										薪资待遇：{{zhaopinxinxiHomeList[2].xinzidaiyu}}
									</div>
									<div class='home_title'>
										企业名称：{{zhaopinxinxiHomeList[2].qiyemingcheng}}
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="home_item2">
						<div class="item2_top">
							<div class="item2_top_left animation_box" v-if="zhaopinxinxiHomeList.length>3" @click="detailClick('zhaopinxinxi',zhaopinxinxiHomeList[3].id)">
								<div class="home_img_box">
									<img class="home_img" v-if="isHttp(zhaopinxinxiHomeList[3].fengmian)" :src="zhaopinxinxiHomeList[3].fengmian.split(',')[0]" alt="">
									<img class="home_img" v-else :src="zhaopinxinxiHomeList[3].fengmian?$config.url + zhaopinxinxiHomeList[3].fengmian.split(',')[0]:''" alt="">
								</div>
								<div class="home_content">
									<div class='home_title'>
										{{zhaopinxinxiHomeList[3].gangweimingcheng}}
									</div>
									<div class='home_title'>
										薪资待遇：{{zhaopinxinxiHomeList[3].xinzidaiyu}}
									</div>
									<div class='home_title'>
										企业名称：{{zhaopinxinxiHomeList[3].qiyemingcheng}}
									</div>
								</div>
							</div>
							<div class="item2_top_right animation_box" v-if="zhaopinxinxiHomeList.length>4" @click="detailClick('zhaopinxinxi',zhaopinxinxiHomeList[4].id)">
								<div class="home_img_box">
									<img class="home_img" v-if="isHttp(zhaopinxinxiHomeList[4].fengmian)" :src="zhaopinxinxiHomeList[4].fengmian.split(',')[0]" alt="">
									<img class="home_img" v-else :src="zhaopinxinxiHomeList[4].fengmian?$config.url + zhaopinxinxiHomeList[4].fengmian.split(',')[0]:''" alt="">
								</div>
								<div class="home_content">
									<div class='home_title'>
										{{zhaopinxinxiHomeList[4].gangweimingcheng}}
									</div>
									<div class='home_title'>
										薪资待遇：{{zhaopinxinxiHomeList[4].xinzidaiyu}}
									</div>
									<div class='home_title'>
										企业名称：{{zhaopinxinxiHomeList[4].qiyemingcheng}}
									</div>
								</div>
							</div>
						</div>
						<div class="item2_bottom animation_box" v-if="zhaopinxinxiHomeList.length>5" @click="detailClick('zhaopinxinxi',zhaopinxinxiHomeList[5].id)">
							<div class="home_img_box">
								<img class="home_img" v-if="isHttp(zhaopinxinxiHomeList[5].fengmian)" :src="zhaopinxinxiHomeList[5].fengmian.split(',')[0]" alt="">
								<img class="home_img" v-else :src="zhaopinxinxiHomeList[5].fengmian?$config.url + zhaopinxinxiHomeList[5].fengmian.split(',')[0]:''" alt="">
							</div>
							<div class="home_content">
								<div class='home_title'>
									{{zhaopinxinxiHomeList[5].gangweimingcheng}}
								</div>
								<div class='home_title'>
									薪资待遇：{{zhaopinxinxiHomeList[5].xinzidaiyu}}
								</div>
								<div class='home_title'>
									企业名称：{{zhaopinxinxiHomeList[5].qiyemingcheng}}
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="homeList_more_view" @click="moreClick('zhaopinxinxi')">
					<span class="homeList_more_text">更多</span>
					<el-icon><DArrowRight /></el-icon>
				</div>
			</div>
			<!-- 公告信息 -->
			<div class="newsList_view">
				<div class="default_box_view">
					<div class="box1"></div>
					<div class="box2"></div>
					<div class="box3"></div>
					<div class="box4"></div>
					<div class="box5"></div>
					<div class="box6"></div>
					<div class="box7"></div>
					<div class="box8"></div>
					<div class="box9"></div>
					<div class="box10"></div>
				</div>
				<div class="newsList_title">公告信息</div>
				<div class="news_list_three">
					<div class="news_left animation_box" v-if="newsList.length>0" @click="newsDetailClick(newsList[0].id)">
						<div class='news_img_box'>
							<img class="news_img" v-if="isHttp(newsList[0].picture)" :src="newsList[0].picture.split(',')[0]" alt="">
							<img class="news_img" v-else :src="newsList[0].picture?$config.url + newsList[0].picture.split(',')[0]:''" alt="">
						</div>
						<div class="news_content">
							<div class="news_title">{{newsList[0].title}}</div>
							<div class="news_text">{{newsList[0].introduction}}</div>
							<div class="news_time">{{newsList[0].addtime.split(' ')[0]}}</div>
						</div>
					</div>
					<div class="news_right">
						<template v-for="(item,index) in newsList" :key="index">
							<div class="news_right_item animation_box" v-if="index>0" @click="newsDetailClick(item.id)">
								<div class='news_img_box'>
									<img class="news_img" v-if="isHttp(item.picture)" :src="item.picture.split(',')[0]" alt="">
									<img class="news_img" v-else :src="item.picture?$config.url + item.picture.split(',')[0]:''" alt="">
								</div>
								<div class="news_content">
									<div class="news_title">{{item.title}}</div>
									<div class="news_text">{{item.introduction}}</div>
									<div class="news_time">{{item.addtime.split(' ')[0]}}</div>
								</div>
							</div>
						</template>
					</div>
				</div>
				<div class="news_more_view" @click="moreClick('news')">
					<span class="news_more_text">更多</span>
					<el-icon><DArrowRight /></el-icon>
				</div>
			</div>
		</div>
		<formModel ref="newsFormModelRef"></formModel>
	</div>
</template>

<script setup>
	import {
		ref,
		getCurrentInstance
	} from 'vue';
	import {
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const router = useRouter()
	//招聘信息推荐
	const zhaopinxinxiRecomList = ref([])
	const getzhaopinxinxiRecomList = () => {
		let autoSortUrl = 'zhaopinxinxi/autoSort'
		if(context?.$toolUtil.storageGet('frontToken')){
			autoSortUrl = "zhaopinxinxi/autoSort2"
		}
		context?.$http({
			url: autoSortUrl,
			method: 'get',
			params: {
				page: 1,
				limit: 4
			}
		}).then(res => {
			zhaopinxinxiRecomList.value = res.data.data.list
		})
	}
	//招聘信息首页展示
	const zhaopinxinxiHomeList = ref([])
	const getzhaopinxinxiHomeList = () => {
		context?.$http({
			url: 'zhaopinxinxi/list',
			method: 'get',
			params: {
				page: 1,
				limit: 6
			}
		}).then(res => {
			zhaopinxinxiHomeList.value = res.data.data.list
		})
	}
	//公告信息弹窗
	import formModel from './news/formModel'
	const newsFormModelRef = ref(null)
	//公告信息
	const newsList = ref([])
	const getNewsList = () => {
		context?.$http({
			url: 'news/list',
			method: 'get',
			params:{
				page:1,
				limit: 5
			}
		}).then(res=>{
			newsList.value = res.data.data.list
		})
	}
	const newsDetailClick = (id=null) => {
		if (id){
			newsFormModelRef.value.init(id)
		}
	}
	//判断图片链接是否带http
	const isHttp = (str) => {
        return str && str.substr(0,4)=='http';
    }
	//跳转详情
	const detailClick = (table,id) => {
		router.push(`/index/${table}Detail?id=${id}`)
	}
	const moreClick = (table) => {
		router.push(`/index/${table}List`)
	}
	const init = () => {
		//招聘信息推荐
		getzhaopinxinxiRecomList()
		//招聘信息首页展示
		getzhaopinxinxiHomeList()
		//公告信息
		getNewsList()
	}
	init()
</script>

<style lang="scss">
	.home_box {
		padding: 0;
		margin: 0 auto;
		display: flex;
		width: 100%;
		justify-content: space-between;
		align-items: flex-start;
		flex-wrap: wrap;
	}
	
	// 推荐
	.recomList_view {
		padding: 0 7%;
		margin: 20px 0 0;
		width: 100%;
		order: 0;
		.recomList_title {
			margin: 0 auto 20px;
			color: #0266b5;
			background: url(http://codegen.caihongy.cn/20230901/896ea88b0b4446da8dd83c4590e274c3.png) no-repeat left center,url(http://codegen.caihongy.cn/20230901/65df95aed83a4ac6aad345ac24edd952.png) no-repeat right center;
			font-weight: 600;
			width: 550px;
			font-size: 30px;
			text-align: center;
		}
		// list
		.recommend_list_one {
			margin: 60px 0 0;
			display: flex;
			width: 100%;
			justify-content: space-between;
			flex-wrap: wrap;
			.recommend_item {
				cursor: pointer;
				box-shadow: 0 0px 0px rgba(0,0,0,.2);
				margin: 0 0px 20px;
				background: #fff;
				width: 23%;
			}
			.recommend_img_box {
				margin: 0 0 10px;
				width: 100%;
				font-size: 0;
				.recommend_img {
					clip-path: polygon(0 7%, 7% 7%, 7% 0, 93% 0, 93% 7%, 100% 7%, 100% 93%, 93% 93%, 93% 100%, 7% 100%, 7% 93%, 0 93%);
					width: 100%;
				}
			}
			.recommend_content {
				display: flex;
				justify-content: space-between;
				flex-wrap: wrap;
				.recommend_title {
					padding: 0 16px;
					margin: 0 0 10px;
					color: #333;
					white-space: nowrap;
					font-weight: 500;
					font-size: 14px;
					line-height: 40px;
					text-overflow: ellipsis;
					clip-path: polygon(5% 0, 95% 0, 100% 100%, 0% 100%);
					overflow: hidden;
					background: #0266b520;
					width: 100%;
					text-align: center;
					height: 40px;
				}
				.recommend_price {
					color: #d46f6f;
					width: auto;
					font-size: 16px;
					line-height: 40px;
					text-align: right;
					order: 2;
				}
				.recommend_one_bottom {
					padding: 0 0px;
					flex: 1;
					display: flex;
					width: auto;
					justify-content: center;
					align-items: center;
					.recommend_like {
						margin: 0 10px 0 0;
						color: inherit;
						display: flex;
						font-size: 16px;
						align-items: center;
						.like_icon {
							margin: 0 4px 0 0;
							color: #0266b5;
						}
						.like_num {
							color: #999;
						}
					}
					.recommend_collect {
						margin: 0 10px 0 0;
						color: #999;
						display: flex;
						font-size: 16px;
						align-items: center;
						.el-icon {
							margin: 0 4px 0 0;
							color: #ee7810;
						}
						.collect_num {
							color: inherit;
						}
					}
					.recommend_clickNum {
						margin: 0 10px 0 0;
						color: #999;
						display: flex;
						font-size: 16px;
						align-items: center;
						.el-icon {
							margin: 0 4px 0 0;
							color: #4aac26;
						}
						.clickNum_num {
							color: inherit;
						}
					}
				}
			}
		}
		// list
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
		// 更多
		.recommend_more_view {
			cursor: pointer;
			border-radius: 0px;
			padding: 12px 0;
			margin: 0px auto;
			color: #fff;
			background: linear-gradient(90deg, rgba(102,179,240,1) 0%, rgba(2,102,181,1) 100%),#0266b5;
			width: 150px;
			text-align: center;
			.recommend_more_text {
			}
			.el-icon {
			}
		}
	}
	// 推荐
	// 新闻资讯
	.newsList_view {
		padding: 0 7%;
		margin: 40px auto 0;
		width: 100%;
		order: 1;

		// 自定义盒子
		.default_box_view {
			padding: 10px 0;
			margin: 40px auto;
			background: none;
			display: flex;
			justify-content: space-between;
			flex-wrap: wrap;
			.box1 {
				background: #0266b5;
				width: 20%;
				height: 40px;
			}
			.box2 {
				background: #0266b5;
				width: 20%;
				height: 40px;
			}
			.box3 {
				background: rgba(245,159,9,1);
				width: 20%;
				height: 40px;
			}
			.box4 {
				background: rgba(245,159,9,1);
				width: 20%;
				height: 40px;
			}
			.box5 {
				background: #fff;
				display: none;
				width: 20%;
				height: 40px;
			}
			.box6 {
				background: #fff;
				display: none;
				width: 20%;
				height: 80px;
			}
			.box7 {
				background: #fff;
				display: none;
				width: 20%;
				height: 80px;
			}
			.box8 {
				background: #fff;
				display: none;
				width: 20%;
				height: 80px;
			}
			.box9 {
				background: #fff;
				display: none;
				width: 20%;
				height: 80px;
			}
			.box10 {
				background: #fff;
				display: none;
				width: 20%;
				height: 80px;
			}
		}
		.newsList_title {
			margin: 0 auto 20px;
			color: #0266b5;
			background: url(http://codegen.caihongy.cn/20230901/896ea88b0b4446da8dd83c4590e274c3.png) no-repeat left center,url(http://codegen.caihongy.cn/20230901/65df95aed83a4ac6aad345ac24edd952.png) no-repeat right center;
			font-weight: 600;
			width: 550px;
			font-size: 32px;
			text-align: center;
		}
		// list
		.news_list_three {
			padding: 0;
			margin: 40px 0 0;
			display: flex;
			width: 100%;
			justify-content: space-between;
			.news_left {
				cursor: pointer;
				background: #fff;
				width: 45%;
				.news_img_box {
					width: 100%;
					font-size: 0;
					.news_img {
						padding: 10px;
						background: #0266b5;
						object-fit: cover;
						width: 100%;
						height: 500px;
					}
				}
				.news_content {
					position: relative;
					.news_title {
						overflow: hidden;
						color: #000;
						white-space: nowrap;
						font-weight: 500;
						width: calc(100% - 140px);
						font-size: 16px;
						line-height: 48px;
						text-overflow: ellipsis;
						height: 48px;
					}
					.news_text {
						border: 1px solid #eee;
						padding: 20px;
						overflow: hidden;
						text-indent: 2em;
						background: #f8f8f8;
						font-size: 14px;
						line-height: 24px;
						height: 112px;
					}
					.news_time {
						color: #999;
						top: 16px;
						width: 100%;
						font-size: 14px;
						position: absolute;
						right: 0;
						text-align: right;
					}
				}
			}
			.news_right {
				margin: 0 0 0 20px;
				width: calc(50% - 20px);
				.news_right_item {
					cursor: pointer;
					border: 1px solid #eee;
					margin: 0 0 20px;
					overflow: hidden;
					background: #f8f8f8;
					display: flex;
					width: 100%;
					justify-content: space-between;
					height: 150px;
					.news_img_box {
						width: 30%;
						height: 100%;
						.news_img {
							object-fit: cover;
							width: 100%;
							height: 100%;
						}
					}
					.news_content {
						padding: 0 20px;
						margin: 0;
						width: calc(70% - 0px);
						position: relative;
						.news_title {
							overflow: hidden;
							color: #000;
							font-weight: 500;
							width: calc(100% - 140px);
							font-size: 16px;
							line-height: 40px;
							height: 40px;
						}
						.news_text {
							overflow: hidden;
							color: #999;
							text-indent: 2em;
							font-size: 14px;
							line-height: 24px;
							height: 48px;
						}
						.news_time {
							color: #999;
							top: 10px;
							width: 100%;
							position: absolute;
							right: 20px;
							text-align: right;
						}
					}
				}
			}
		}
		// list
		// animation
		.animation_box {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(10px, 0px, 0px);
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
		// 更多
		.news_more_view {
			cursor: pointer;
			border-radius: 0px;
			padding: 12px 0;
			margin: 20px auto;
			color: #fff;
			background: linear-gradient(270deg, rgba(102,179,240,1) 0%, rgba(2,102,181,1) 100%),#0266b5;
			width: 150px;
			text-align: center;
			.news_more_text {
			}
			.el-icon {
			}
		}
	}
	// 新闻资讯
	// 首页展示
	.homeList_view {
		padding: 0 7%;
		margin: 40px 0 0;
		flex: 1;
		width: 50%;
		order: 3;

		.homeList_title {
			margin: 0px auto 20px;
			color: #0266b5;
			background: url(http://codegen.caihongy.cn/20230901/896ea88b0b4446da8dd83c4590e274c3.png) no-repeat left center,url(http://codegen.caihongy.cn/20230901/65df95aed83a4ac6aad345ac24edd952.png) no-repeat right center;
			width: 550px;
			font-size: 32px;
			text-align: center;
		}
		// list
		.home_list_three {
			padding: 0 0%;
			margin: 40px 0;
			display: flex;
			width: 100%;
			.home_item1 {
				margin: 0 5px 0 0;
				width: calc(50% - 5px);
				.item1_top{
					margin: 0 0 10px;
					width: 100%;
					position: relative;
					.home_img_box {
						width: 100%;
						.home_img {
							object-fit: cover;
							width: 100%;
							height: 250px;
						}
					}
					.home_content {
						color: #fff;
						left: 0;
						bottom: 0;
						background: rgba(0,0,0,.3);
						width: 100%;
						line-height: 3;
						position: absolute;
						text-align: center;
						.home_title {
							font-size: 16px;
						}
					}
				}
				.item1_bottom {
					display: flex;
					align-items: center;
					.item1_bottom_left {
					margin: 0 5px 0 0;
					width: calc(50% - 5px);
					position: relative;
						.home_img_box {
							width: 100%;
							.home_img {
								object-fit: cover;
								width: 100%;
								height: 250px;
							}
						}
						.home_content {
							color: #fff;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							line-height: 3;
							position: absolute;
							text-align: center;
							.home_title {
								font-size: 16px;
							}
						}
					}
					.item1_bottom_right {
					margin: 0 0 0 5px;
					width: calc(50% - 5px);
					position: relative;
						.home_img_box {
							width: 100%;
							.home_img {
								object-fit: cover;
								width: 100%;
								height: 250px;
							}
						}
						.home_content {
							color: #fff;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							line-height: 3;
							position: absolute;
							text-align: center;
							.home_title {
								font-size: 16px;
							}
						}
					}
				}
			}
			.home_item2 {
				margin: 0 0 0 5px;
				width: calc(50% - 5px);
				.item2_top {
					margin: 0 0 10px;
					display: flex;
					width: 100%;
					align-items: center;
					.item2_top_left {
					margin: 0 5px 0 0;
					width: calc(50% - 5px);
					position: relative;
						.home_img_box {
							width: 100%;
							.home_img {
								object-fit: cover;
								width: 100%;
								height: 250px;
							}
						}
						.home_content {
							color: #fff;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							line-height: 3;
							position: absolute;
							text-align: center;
							.home_title {
								font-size: 16px;
							}
						}
					}
					.item2_top_right {
					margin: 0 0 0 5px;
					width: calc(50% - 5px);
					position: relative;
						.home_img_box {
							width: 100%;
							.home_img {
								object-fit: cover;
								width: 100%;
								height: 250px;
							}
						}
						.home_content {
							color: #fff;
							left: 0;
							bottom: 0;
							background: rgba(0,0,0,.3);
							width: 100%;
							line-height: 3;
							position: absolute;
							text-align: center;
							.home_title {
								font-size: 16px;
							}
						}
					}
				}
				.item2_bottom{
					width: 100%;
					position: relative;
					.home_img_box {
						width: 100%;
						.home_img {
							object-fit: cover;
							width: 100%;
							height: 250px;
						}
					}
					.home_content {
						color: #fff;
						left: 0;
						bottom: 0;
						background: rgba(0,0,0,.3);
						width: 100%;
						line-height: 3;
						position: absolute;
						text-align: center;
						.home_title {
							font-size: 16px;
						}
					}
				}
			}
		}
		// list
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
		// 更多
		.homeList_more_view {
			cursor: pointer;
			border-radius: 0px;
			padding: 12px 0;
			margin: 20px auto 40px;
			color: #fff;
			background: linear-gradient(90deg, rgba(102,179,240,1) 0%, rgba(2,102,181,1) 100%),#0266b5;
			width: 150px;
			text-align: center;
			.homeList_more_text {
			}
			.el-icon {
			}
		}
	}
	// 首页展示
</style>