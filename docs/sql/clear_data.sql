-- 清除博客系统数据脚本（保留admin表）
-- 执行前请备份数据库！

SET FOREIGN_KEY_CHECKS = 0;

-- 清空文章标签关联表
TRUNCATE TABLE `article_tag`;

-- 清空点赞表
TRUNCATE TABLE `article_like`;

-- 清空评论表
TRUNCATE TABLE `comment`;

-- 清空文章表
TRUNCATE TABLE `article`;

-- 清空照片表
TRUNCATE TABLE `photo`;

-- 清空相册表
TRUNCATE TABLE `album`;

-- 清空标签表
TRUNCATE TABLE `tag`;

-- 清空分类表
TRUNCATE TABLE `category`;

-- 清空留言表
TRUNCATE TABLE `leave_word`;

-- 清空项目表
TRUNCATE TABLE `project`;

-- 清空友链表
TRUNCATE TABLE `link`;

-- 清空配置表
TRUNCATE TABLE `setting`;

-- 清空访客记录表
TRUNCATE TABLE `visitor_log`;

-- 清空访问统计表
TRUNCATE TABLE `visit_statistic`;

-- 清空图片管理表
TRUNCATE TABLE `image`;

SET FOREIGN_KEY_CHECKS = 1;
