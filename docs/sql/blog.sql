CREATE DATABASE IF NOT EXISTS blog
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE blog;

CREATE TABLE `article` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `title` VARCHAR(255) NOT NULL COMMENT '文章标题',
        `content` LONGTEXT NOT NULL COMMENT '文章内容',
        `category_id` INT UNSIGNED NOT NULL COMMENT '关联分类ID',
        `cover_image` VARCHAR(255) DEFAULT NULL COMMENT '文章封面图url',
        `is_visible` TINYINT(1) DEFAULT 1 COMMENT '是否展示(1:展示,0:隐藏)',
        `view_count` INT UNSIGNED DEFAULT 0 COMMENT '浏览数',
        `like_count` INT UNSIGNED DEFAULT 0 COMMENT '点赞数',
        `comment_count` INT UNSIGNED DEFAULT 0 COMMENT '评论数',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        `updated_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
        PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章表';

CREATE TABLE `category` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `name` VARCHAR(50) NOT NULL COMMENT '分类名称',
        `description` VARCHAR(255) DEFAULT NULL COMMENT '分类描述',
        `sort` INT DEFAULT 0 COMMENT '分类排序',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章分类表';

CREATE TABLE `tag` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `name` VARCHAR(50) NOT NULL COMMENT '标签名称',
        `color` VARCHAR(20) DEFAULT NULL COMMENT '标签颜色',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章标签表';

CREATE TABLE `article_tag` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `article_id` INT UNSIGNED NOT NULL COMMENT '文章ID',
        `tag_id` INT UNSIGNED NOT NULL COMMENT '标签ID',
        PRIMARY KEY (`id`),
        UNIQUE KEY `uk_article_tag` (`article_id`, `tag_id`),
        INDEX `idx_tag_id` (`tag_id`) COMMENT '标签文章索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章标签关联表';

CREATE TABLE `comment` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `article_id` INT UNSIGNED NOT NULL COMMENT '关联文章ID',
        `nickname` VARCHAR(50) NOT NULL COMMENT '评论用户昵称',
        `email` VARCHAR(100) DEFAULT NULL COMMENT '用户邮箱',
        `content` TEXT NOT NULL COMMENT '评论内容',
        `parent_id` INT UNSIGNED DEFAULT NULL COMMENT '父级评论ID',
        `is_author` TINYINT(1) DEFAULT 0 COMMENT '是否为博主本人评论(1:是,0:否)',
        `is_visible` TINYINT(1) DEFAULT 1 COMMENT '是否展示(1:展示,0:隐藏)',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
        PRIMARY KEY (`id`),
        INDEX `idx_article_id` (`article_id`) COMMENT '文章评论索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评论表';

CREATE TABLE `article_like` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `article_id` INT UNSIGNED NOT NULL COMMENT '关联文章ID',
        `visitor_id` VARCHAR(128) NOT NULL COMMENT '访客唯一标识(articleId+IP+UA前缀)',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '点赞时间',
        PRIMARY KEY (`id`),
        UNIQUE KEY `uk_visitor_id` (`visitor_id`),
        INDEX `idx_article_id` (`article_id`) COMMENT '文章点赞索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='点赞表';

CREATE TABLE `leave_word` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `nickname` VARCHAR(50) NOT NULL COMMENT '留言用户昵称',
        `email` VARCHAR(100) DEFAULT NULL COMMENT '用户邮箱',
        `content` TEXT NOT NULL COMMENT '留言内容',
        `is_visible` TINYINT(1) DEFAULT 1 COMMENT '是否展示(1:展示,0:隐藏)',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '留言时间',
        PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='留言表';

CREATE TABLE `album` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `name` VARCHAR(100) NOT NULL COMMENT '相册名称',
        `description` VARCHAR(255) DEFAULT NULL COMMENT '相册描述',
        `cover_image` VARCHAR(255) DEFAULT NULL COMMENT '相册封面图url',
        `sort` INT UNSIGNED DEFAULT 0 COMMENT '相册排序',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        `updated_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
        PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='相册表';

CREATE TABLE `photo` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `album_id` INT UNSIGNED NOT NULL COMMENT '关联相册ID',
        `title` VARCHAR(150) DEFAULT NULL COMMENT '照片描述',
        `image_url` VARCHAR(255) NOT NULL COMMENT '照片url',
        `sort` INT UNSIGNED DEFAULT 0 COMMENT '照片排序',
        `upload_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '上传时间',
        PRIMARY KEY (`id`),
        INDEX `idx_album_id` (`album_id`) COMMENT '相册照片索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='照片表';

CREATE TABLE `project` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `title` VARCHAR(150) NOT NULL COMMENT '项目名称',
        `cover_image` VARCHAR(255) DEFAULT NULL COMMENT '项目封面图url',
        `description` VARCHAR(255) DEFAULT NULL COMMENT '项目简短描述',
        `detail_intro` TEXT DEFAULT NULL COMMENT '项目详细介绍',
        `project_link` VARCHAR(255) DEFAULT NULL COMMENT '线上链接',
        `github_link` VARCHAR(255) DEFAULT NULL COMMENT '源码链接',
        `sort` INT UNSIGNED DEFAULT 0 COMMENT '项目排序',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        `updated_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
        PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='项目表';

CREATE TABLE `link` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `nickname` VARCHAR(50) NOT NULL COMMENT '昵称',
        `avatar` VARCHAR(255) DEFAULT NULL COMMENT '头像url',
        `email` VARCHAR(100) NOT NULL COMMENT '联系邮箱',
        `blog_url` VARCHAR(255) NOT NULL COMMENT '博客链接',
        `description` VARCHAR(255) DEFAULT NULL COMMENT '申请留言',
        `status` TINYINT(1) DEFAULT 0 COMMENT '审核状态(0:待审核,1:已通过)',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '提交时间',
        PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='友链表';

CREATE TABLE `setting` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `setting_key` VARCHAR(50) NOT NULL COMMENT '配置键名',
        `setting_value` TEXT DEFAULT NULL COMMENT '配置值',
        `description` VARCHAR(255) DEFAULT NULL COMMENT '配置说明',
        `updated_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
        PRIMARY KEY (`id`),
        UNIQUE KEY `uk_setting_key` (`setting_key`) COMMENT '键名不重复'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='信息配置表';

CREATE TABLE `visit_statistic` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `visit_date` DATE NOT NULL COMMENT '访问日期',
        `pv_count` INT UNSIGNED DEFAULT 0 COMMENT '当日总浏览量',
        `uv_count` INT UNSIGNED DEFAULT 0 COMMENT '当日独立访客数',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        `updated_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
        PRIMARY KEY (`id`),
        UNIQUE KEY `uk_visit_date` (`visit_date`) COMMENT '确保每天只有一条统计数据'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='每日访问统计表';

CREATE TABLE `admin` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `name` VARCHAR(50) DEFAULT NULL COMMENT '管理员',
        `password` VARCHAR(255) NOT NULL COMMENT '密码',
        `status` TINYINT(1) DEFAULT 1 COMMENT '账号状态(1:正常,0:禁用)',
        `last_login_time` DATETIME DEFAULT NULL COMMENT '最后登录时间',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        `updated_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
        PRIMARY KEY (`id`),
        UNIQUE KEY `uk_name` (`name`) COMMENT '名不重复'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='后台管理员表';

CREATE TABLE `image` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `image_url` VARCHAR(500) NOT NULL COMMENT '图片URL',
        `remark` VARCHAR(500) DEFAULT NULL COMMENT '图片备注',
        `created_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
        PRIMARY KEY (`id`),
        INDEX `idx_created_time` (`created_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='图片管理表';



CREATE TABLE `visitor_log` (
        `id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
        `visit_date` DATE NOT NULL COMMENT '访问日期',
        `visitor_id` VARCHAR(128) NOT NULL COMMENT '访客唯一标识(visit_+IP+UA前缀)',
        PRIMARY KEY (`id`),
        UNIQUE KEY `uk_date_visitor` (`visit_date`, `visitor_id`) COMMENT '每天每个访客只记录一次',
        INDEX `idx_visit_date` (`visit_date`) COMMENT '按日期查询索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='每日访客记录表';


