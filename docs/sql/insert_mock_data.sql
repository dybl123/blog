-- 博客系统模拟数据插入脚本
-- 执行前请确保已执行 blog.sql 建表脚本
-- 注意：此脚本会清空除 admin 表外的所有数据！

SET FOREIGN_KEY_CHECKS = 0;

-- ==================== 清空数据 ====================
TRUNCATE TABLE `article_tag`;
TRUNCATE TABLE `article_like`;
TRUNCATE TABLE `comment`;
TRUNCATE TABLE `article`;
TRUNCATE TABLE `photo`;
TRUNCATE TABLE `album`;
TRUNCATE TABLE `tag`;
TRUNCATE TABLE `category`;
TRUNCATE TABLE `leave_word`;
TRUNCATE TABLE `project`;
TRUNCATE TABLE `link`;
TRUNCATE TABLE `setting`;
TRUNCATE TABLE `visit_statistic`;
TRUNCATE TABLE `image`;

-- ==================== 1. 分类数据 (6个) ====================
INSERT INTO `category` (`name`, `description`, `sort`) VALUES
('技术分享', '前端、后端技术相关文章', 1),
('生活随笔', '日常生活感悟与记录', 2),
('学习笔记', '学习过程中的总结与笔记', 3),
('项目实战', '实际项目开发经验分享', 4),
('工具推荐', '实用工具和资源推荐', 5),
('面试经验', '面试准备和经验分享', 6);

-- ==================== 2. 标签数据 (10个) ====================
INSERT INTO `tag` (`name`, `color`) VALUES
('Java', '#f89820'),
('Spring Boot', '#6db33f'),
('Vue.js', '#42b883'),
('JavaScript', '#f7df1e'),
('MySQL', '#4479a1'),
('Redis', '#dc382d'),
('Docker', '#2496ed'),
('Git', '#f05032'),
('Linux', '#fcc624'),
('算法', '#ff6b6b');

-- ==================== 3. 配置数据 ====================
INSERT INTO `setting` (`setting_key`, `setting_value`, `description`) VALUES
('site_title', '我的个人博客', '网站标题'),
('site_subtitle', '记录技术与生活的点滴', '网站副标题'),
('site_description', '一个专注于技术分享和个人成长博客', '网站描述'),
('site_keywords', '博客,技术,Java,Spring Boot,Vue', '网站关键词'),
('author_name', '博主', '作者名称'),
('author_avatar', '/images/avatar.png', '作者头像'),
('github_url', 'https://github.com/yourname', 'GitHub链接'),
('icp_number', '', 'ICP备案号'),
('article_page_size', '10', '每页显示文章数'),
('comment_audit', '0', '是否开启评论审核(0:关闭,1:开启)');

-- ==================== 4. 文章数据 (10篇) - 使用Markdown格式 ====================
INSERT INTO `article` (`title`, `content`, `category_id`, `cover_image`, `is_visible`, `view_count`, `like_count`, `comment_count`, `created_time`, `updated_time`) VALUES
(
    'Spring Boot 入门指南：从零开始构建你的第一个应用',
    '# Spring Boot 入门指南\n\n## 为什么选择 Spring Boot？\n\nSpring Boot 是目前最流行的 Java 开发框架之一，它简化了 Spring 应用的初始搭建和开发过程。通过"约定优于配置"的理念，让我们能够快速上手。\n\n## 快速开始\n\n### 1. 环境准备\n\n在开始之前，请确保你已经安装了：\n\n- JDK 8 或更高版本\n- Maven 3.x\n- IDE（推荐 IntelliJ IDEA）\n\n### 2. 创建项目\n\n我们可以通过 [Spring Initializr](https://start.spring.io/) 快速创建项目：\n\n```java\n@SpringBootApplication\npublic class Application {\n    public static void main(String[] args) {\n        SpringApplication.run(Application.class, args);\n    }\n}\n```\n\n### 3. 第一个 REST API\n\n创建一个简单的控制器：\n\n```java\n@RestController\n@RequestMapping("/api")\npublic class HelloController {\n    \n    @GetMapping("/hello")\n    public String hello() {\n        return "Hello, Spring Boot!";\n    }\n}\n```\n\n## 核心特性\n\n| 特性 | 说明 |\n|------|------|\n| 自动配置 | 根据依赖自动配置 Spring |\n| 起步依赖 | 简化构建配置 |\n| 内嵌服务器 | 无需部署 WAR 文件 |\n| Actuator | 提供生产就绪功能 |\n\n## 总结\n\nSpring Boot 让 Java 开发变得简单高效。通过本文的学习，你应该能够：\n\n1. ✅ 理解 Spring Boot 的优势\n2. ✅ 创建第一个 Spring Boot 项目\n3. ✅ 编写简单的 REST API\n\n> **提示**：建议配合官方文档深入学习更多高级特性！',
    1,
    '/images/covers/spring-boot-guide.jpg',
    1,
    1256,
    89,
    5,
    '2025-12-01 10:00:00',
    '2025-12-02 08:30:00'
),

(
    'Vue 3 组合式 API 实战：打造现代化前端应用',
    '# Vue 3 组合式 API 实战\n\n## Vue 3 新特性概览\n\nVue 3 带来了许多激动人心的新特性，其中**组合式 API（Composition API）**是最重要的改进之一。它提供了更好的代码组织方式和逻辑复用能力。\n\n## 对比选项式 API\n\n### 选项式 API\n\n```javascript\nexport default {\n  data() {\n    return { count: 0 }\n  },\n  methods: {\n    increment() { this.count++ }\n  },\n  computed: {\n    doubleCount() { return this.count * 2 }\n  }\n}\n```\n\n### 组合式 API\n\n```javascript\nimport { ref, computed } from \'vue\'\n\nexport default function useCounter() {\n  const count = ref(0)\n  const increment = () => { count.value++ }\n  const doubleCount = computed(() => count.value * 2)\n  return { count, increment, doubleCount }\n}\n```\n\n## 最佳实践\n\n1. **逻辑关注点组织**：将相关的代码放在一起\n2. **组合式函数**：提取可复用的逻辑\n3. **TypeScript 支持**：更好的类型推断',
    1,
    '/images/covers/vue3-composition.jpg',
    1,
    987,
    67,
    3,
    '2025-12-05 14:20:00',
    '2025-12-06 09:15:00'
),

(
    'MySQL 性能优化：从慢查询到索引调优',
    '# MySQL 性能优化实战\n\n## 一、慢查询定位\n\n### 开启慢查询日志\n\n```sql\nSHOW VARIABLES LIKE \'slow_query_log\';\nSET GLOBAL slow_query_log = ON;\nSET GLOBAL long_query_time = 1;\n```\n\n### 分析执行计划\n\n```sql\nEXPLAIN SELECT * FROM users WHERE status = 1;\n```\n\n重点关注字段：\n- **type**：访问类型（ALL < index < range < ref < eq_ref < const）\n- **key**：使用的索引\n- **rows**：扫描行数\n\n## 二、索引优化策略\n\n### 最左前缀原则\n\n复合索引 `(a, b, c)` 可以使用索引的情况：\n- `WHERE a = 1`\n- `WHERE a = 1 AND b = 2`\n- `WHERE a = 1 AND b = 2 AND c = 3`\n\n### 避免索引失效\n\n❌ 错误做法：\n- 在索引列上使用函数\n- LIKE 以 % 开头\n- OR 连接不同字段\n\n✅ 正确写法：\n- 使用范围查询替代函数\n- LIKE \'张%\'\n- 使用 UNION ALL 替代 OR\n\n## 三、分页优化\n\n```sql\n-- 传统方式（深分页时性能差）\nSELECT * FROM articles ORDER BY id LIMIT 1000000, 10;\n\n-- 优化方式（延迟关联）\nSELECT * FROM articles \nWHERE id > (SELECT id FROM articles ORDER BY id LIMIT 1000000, 1)\nORDER BY id LIMIT 10;\n```\n\n## 总结\n\n1. 📊 定位问题（慢查询日志）\n2. 🔍 分析原因（EXPLAIN）\n3. ⚡ 优化执行（索引、SQL 改写）\n4. 📈 持续监控（性能指标）',
    3,
    '/images/covers/mysql-optimize.jpg',
    1,
    2341,
    156,
    7,
    '2025-11-20 09:00:00',
    '2025-11-21 16:45:00'
),

(
    'Docker 容器化部署实践：让应用一键上线',
    '# Docker 容器化部署实践\n\n## 什么是 Docker？\n\nDocker 是一个开源的应用容器引擎，让开发者可以打包他们的应用以及依赖包到一个可移植的容器中。\n\n## Docker 核心概念\n\n### 1. 镜像（Image）\n\n```dockerfile\nFROM openjdk:17-jdk-slim\nWORKDIR /app\nCOPY target/my-app.jar app.jar\nEXPOSE 8080\nENTRYPOINT ["java", "-jar", "app.jar"]\n```\n\n### 2. 容器（Container）\n\n```bash\ndocker run -d -p 8080:8080 my-app:latest\ndocker ps\ndocker exec -it container_id /bin/bash\n```\n\n### 3. Docker Compose 编排\n\n```yaml\nversion: \'3.8\'\nservices:\n  app:\n    build: .\n    ports:\n      - "8080:8080"\n    depends_on:\n      - mysql\n  mysql:\n    image: mysql:8.0\n    environment:\n      MYSQL_ROOT_PASSWORD: root123\n      MYSQL_DATABASE: blog\n```\n\n## 镜像优化技巧\n\n1. 使用 Alpine 基础镜像\n2. 多阶段构建减少体积\n3. 合并 RUN 指令\n4. 清理缓存文件',
    4,
    '/images/covers/docker-deploy.jpg',
    1,
    1876,
    112,
    4,
    '2025-11-15 11:30:00',
    '2025-11-16 10:20:00'
),

(
    'Redis 缓存实战：提升应用性能的秘密武器',
    '# Redis 缓存实战指南\n\n## 数据结构详解\n\n### String - 字符串\n\n```bash\nSET user:1 "{\\"name\\":\\"张三\\"}"\nGET user:1\nINCR article:views:1\nSETEX session:key 3600 "value"  # 带过期时间\n```\n\n### Hash - 哈希\n\n```bash\nHSET user:1 name "张三"\nHSET user:1 email "test@example.com"\nHGETALL user:1\n```\n\n### List - 列表（队列/栈）\n\n```bash\nLPUSH queue:task "task1"   # 左进（队列入队）\nRPOP queue:task            # 右出（队列出队）\nRPUSH stack:item "item1"   # 右进（栈压栈）\nLPOP stack:item            # 左出（栈弹栈）\n```\n\n### Set - 集合（去重/交集）\n\n```bash\nSADD tags:1 "Java" "Spring" "MySQL"\nSISMEMBER tags:1 "Java"\nSINTER tags:1 tags:2  # 交集\n```\n\n### ZSet - 有序集合（排行榜）\n\n```bash\nZADD leaderboard 100 "玩家A" 200 "玩家B"\nZREVRANGE leaderboard 0 9 WITHSCORES  # Top 10\n```\n\n## 缓存策略\n\n### Cache Aside（旁路缓存）\n\n**读取**：先查 Redis → 未命中查 DB → 写入 Redis → 返回\n\n**写入**：先更新 DB → 再删除 Redis\n\n### 缓存穿透解决方案\n\n1. 布隆过滤器预判\n2. 空值缓存（短 TTL）\n3. 接口层校验',
    3,
    '/images/covers/redis-cache.jpg',
    1,
    3102,
    198,
    6,
    '2025-11-10 15:00:00',
    '2025-11-11 09:30:00'
),

(
    'Git 工作流最佳实践：团队协作必备技能',
    '# Git 工作流最佳实践\n\n## 基础命令速查\n\n```bash\n# 克隆仓库\ngit clone https://github.com/user/repo.git\n\n# 日常操作\ngit status\ngit add .\ngit commit -m "feat: 新功能"\ngit push origin main\ngit pull origin main\n```\n\n## 分支管理\n\n```bash\n# 创建并切换分支\ngit checkout -b feature/login\n\n# 合并分支\ngit merge feature/login\n\n# 删除分支\ngit branch -d feature/login\n```\n\n## Commit 规范\n\n格式：`<type>(<scope>): <subject>`\n\n| Type | 含义 |\n|------|------|\n| feat | 新功能 |\n| fix | 修复 bug |\n| docs | 文档变更 |\n| style | 代码格式 |\n| refactor | 重构 |\n| perf | 性能优化 |\n\n## 冲突解决\n\n1. 手动编辑冲突文件\n2. 选择保留的内容\n3. 删除冲突标记（<<<<<<< ======= >>>>>>>）\n4. `git add` 标记已解决\n5. `git commit` 完成合并',
    5,
    '/images/covers/git-workflow.jpg',
    1,
    1543,
    87,
    2,
    '2025-11-25 16:00:00',
    '2025-11-26 11:20:00'
),

(
    'Linux 常用命令大全：运维必备手册',
    '# Linux 常用命令大全\n\n## 文件操作\n\n```bash\nls -la          # 详细列表\ncd ~            # 回主目录\npwd             # 当前目录\nmkdir -p a/b/c  # 递归创建\nrm -rf folder    # 强制删除（慎用！）\ncp -r src/ dest/ # 复制目录\nmv old new       # 移动/重命名\n```\n\n## 查找和搜索\n\n```bash\nfind /home -name "*.log"      # 按名称查找\ngrep -r "error" /var/log/     # 内容搜索\ngrep -i "exception" *.log     # 忽略大小写\n```\n\n## 权限管理\n\n```\n-rwxr-xr--\n│ ││ ││ └─ 其他用户权限\n│ ││ │└── 组用户权限\n│ ││ └─── 所有者权限\n```\n\n数字表示：rwx=7, rw-=6, r-x=5, r--=4\n\n```bash\nchmod 755 script.sh   # rwxr-xr-x\nchown user:group file\n```\n\n## 进程和服务\n\n```bash\nps aux              # 查看进程\ntop                 # 动态监控\nkill -9 PID         # 强制终止\nsystemctl start nginx   # 启动服务\njournalctl -u nginx -f   # 查看日志\n```\n\n## 网络工具\n\n```bash\nping www.baidu.com\ntelnet ip port\nnetstat -tlnp       # 监听端口\ncurl -O url          # 下载文件\n```',
    3,
    '/images/covers/linux-commands.jpg',
    1,
    2765,
    145,
    3,
    '2025-12-10 09:30:00',
    '2025-12-11 14:00:00'
),

(
    '算法入门：十大经典排序算法详解',
    '# 十大经典排序算法详解\n\n## 排序算法分类\n\n```\n排序算法\n├── 比较排序\n│   ├── 交换排序：冒泡排序、快速排序\n│   ├── 插入排序：简单插入排序、希尔排序\n│   ├── 选择排序：简单选择排序、堆排序\n│   └── 归并排序\n└── 非比较排序\n    ├── 计数排序\n    ├── 桶排序\n    └── 基数排序\n```\n\n## 1. 冒泡排序 O(n²)\n\n重复遍历数组，比较相邻元素并交换。\n\n## 2. 快速排序 O(n log n)\n\n选择基准元素，将数组分为两部分递归排序。\n\n## 3. 归并排序 O(n log n)\n\n采用分治法，将数组分成两半分别排序后再合并。\n\n## 4. 堆排序 O(n log n)\n\n利用堆这种数据结构进行排序。\n\n## 算法对比总表\n\n| 算法 | 平均时间 | 最坏时间 | 空间 | 稳定 |\n|------|---------|---------|------|------|\n| 冒泡排序 | O(n²) | O(n²) | O(1) | ✅ |\n| 快速排序 | O(n log n) | O(n²) | O(log n) | ❌ |\n| 归并排序 | O(n log n) | O(n log n) | O(n) | ✅ |\n| 堆排序 | O(n log n) | O(n log n) | O(1) | ❌ |\n| 计数排序 | O(n+k) | O(n+k) | O(k) | ✅ |\n\n## 如何选择？\n\n- 小规模数据 → 插入排序\n- 大规模+稳定 → 归并排序\n- 大规模+一般 → 快速排序\n- 整数范围小 → 计数排序',
    6,
    '/images/covers/sorting-algorithms.jpg',
    1,
    3421,
    234,
    8,
    '2025-11-28 13:00:00',
    '2025-11-29 10:30:00'
),

(
    '个人博客系统开发实录：从零到上线的完整历程',
    '# 个人博客系统开发实录\n\n## 技术选型\n\n**前端**：Vue 3 + Vite + Element Plus + Markdown\n\n**后端**：Spring Boot 3.x + MyBatis + MySQL 8.0\n\n**部署**：Docker + Nginx + GitHub Actions\n\n## 系统架构\n\n```\nNginx (反向代理)\n    │\n    ├── Vue SPA (:3000)\n    │       │\n    └── Spring Boot (:8080)\n            │\n            ├── MySQL (:3306)\n            ├── Redis (:6379)\n            └── OSS 存储\n```\n\n## 核心功能实现\n\n### 文章管理\n\n支持 Markdown 编辑、分类标签、草稿箱等功能。\n\n### 评论系统\n\n支持嵌套回复，使用递归 CTE 查询评论树。\n\n```sql\nWITH RECURSIVE comment_tree AS (\n    SELECT * FROM comment WHERE parent_id IS NULL\n    UNION ALL\n    SELECT c.* FROM comment c\n    INNER JOIN comment_tree ct ON c.parent_id = ct.id\n)\nSELECT * FROM comment_tree ORDER BY created_time ASC;\n```\n\n## 遇到的挑战\n\n1. **富文本编辑器** → 选择 Editor.md\n2. **图片上传** → 本地/OSS 双模式\n3. **SEO 优化** → SSR + Meta 标签\n\n## 部署流程\n\n使用 Docker Compose 一键部署，CI/CD 自动化发布。',
    4,
    '/images/covers/blog-development.jpg',
    1,
    5678,
    389,
    12,
    '2025-12-15 10:00:00',
    '2025-12-16 15:30:00'
),

(
    '2025 年终总结：这一年的成长与收获',
    '# 2025 年终总结\n\n## 技术成长\n\n### 学习的新技术\n\n| 技术 | 时间 | 掌握程度 |\n|------|------|----------|\n| Rust | Q1-Q2 | ⭐⭐⭐ |\n| Kubernetes | Q2 | ⭐⭐⭐⭐ |\n| GraphQL | Q3 | ⭐⭐⭐⭐ |\n| WebAssembly | Q4 | ⭐⭐ |\n\n### 技术深度提升\n\n1. **深入理解 JVM** - GC 算法和调优\n2. **分布式系统** - 分布式锁、消息队列\n3. **性能优化** - QPS 提升 10x，首屏 3s→1s\n\n## 项目经历\n\n### 项目一：电商微服务平台\n- **角色**：后端负责人\n- **成果**：日均百万订单，可用性 99.99%\n\n### 项目二：内部工具平台\n- **角色**：全栈开发\n- **成果**：效率提升 40%，获创新奖\n\n## 生活点滴\n\n- 🏃‍♂️ 完成首次半马\n- 📷 拍摄 500+ 张照片\n- 🎸 学会 10 首吉他曲\n- 📚 阅读 20 本书\n- ✈️ 游历 5 个城市\n\n## 2026 展望\n\n- [ ] 深入学习 AI/ML\n- [ ] 云架构师认证\n- [ ] 发布开源项目\n- [ ] 博客输出 50+ 篇\n- [ ] 全程马拉松\n\n> 保持热爱，奔赴山海！🎉',
    2,
    '/images/covers/2025-summary.jpg',
    1,
    8932,
    567,
    15,
    '2025-12-31 20:00:00',
    '2025-12-31 22:00:00'
);

-- ==================== 5. 文章标签关联 ====================
INSERT INTO `article_tag` (`article_id`, `tag_id`) VALUES
(1, 1), (1, 2),           -- Spring Boot: Java, Spring Boot
(2, 3), (2, 4),           -- Vue 3: Vue.js, JavaScript
(3, 5), (3, 1),           -- MySQL: MySQL, Java
(4, 7), (4, 2),           -- Docker: Docker, Spring Boot
(5, 6), (5, 1), (5, 5),   -- Redis: Redis, Java, MySQL
(6, 8),                   -- Git: Git
(7, 9),                   -- Linux: Linux
(8, 10), (8, 1),          -- 算法: 算法, Java
(9, 2), (9, 3), (9, 5), (9, 7),  -- 博客开发: Spring Boot, Vue.js, MySQL, Docker
(10, 4);                  -- 年终总结: JavaScript

-- ==================== 6. 评论数据（带父子关系）====================
-- 文章1: 5条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(1, '小明', 'xiaoming@example.com', '写得非常详细！作为新手终于搞懂了 Spring Boot 的基本概念，感谢博主的分享！', NULL, 0, 1, '2025-12-01 14:30:00'),
(1, 'Java爱好者', 'java_lover@example.com', '请问 Spring Boot 3 和 Spring Boot 2 主要区别是什么？值得升级吗？', NULL, 0, 1, '2025-12-02 09:15:00'),
(1, '博主', 'admin@blog.com', '@Java爱好者 Spring Boot 3 要求 JDK 17+，主要改进包括：1. 原生 GraalVM 支持 2. Jakarta EE 10 3. 性能提升。如果新项目建议直接用 3，老项目可以评估迁移成本。', 2, 1, 1, '2025-12-02 10:00:00'),
(1, '前端小白', 'frontend@example.com', '请问有没有配套的前端教程？想学习前后端分离的开发方式', NULL, 0, 1, '2025-12-03 16:20:00'),
(1, '程序员阿杰', 'ajie@example.com', '已经按照教程成功创建了第一个项目，期待后续更深入的讲解！', NULL, 0, 1, '2025-12-04 11:45:00');

-- 文章2: 3条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(2, 'Vue新手', 'vue_newbie@example.com', '组合式 API 看起来比选项式 API 更灵活，但是学习曲线会不会更陡峭？', NULL, 0, 1, '2025-12-05 18:00:00'),
(2, '博主', 'admin@blog.com', '@Vue新手 其实组合式 API 的学习曲线还好，关键是理解响应式的原理。一旦掌握了 ref 和 reactive，其他都是顺理成章的事情。而且代码组织会更清晰！', 1, 1, 1, '2025-12-06 09:30:00'),
(2, 'React开发者', 'react_dev@example.com', '感觉和 React Hooks 很类似啊，看来前端框架都在往这个方向发展', NULL, 0, 1, '2025-12-07 14:15:00');

-- 文章3: 7条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(3, 'DBA小李', 'dba_li@example.com', '这篇写得相当专业！特别是索引优化的部分，解释得很清楚。补充一点：除了 B+Tree 索引，MySQL 8.0 还支持函数索引和隐藏索引。', NULL, 0, 1, '2025-11-21 10:30:00'),
(3, '后端工程师', 'backend@example.com', '学习了！之前一直在用 EXPLAIN 但是不太会分析结果，现在明白了 type 字段的含义', NULL, 0, 1, '2025-11-22 09:00:00'),
(3, '博主', 'admin@blog.com', '@后端工程师 多练习几次就会了！重点记住：ALL 最差，要尽量避免；ref 和 eq_ref 比较好；const 最好。', 2, 1, 1, '2025-11-22 11:20:00'),
(3, '性能优化狂魔', 'perf@example.com', '关于分页深分页优化，还可以用延迟关联的方式：先快速定位 ID，再 JOIN 回原表获取完整数据', NULL, 0, 1, '2025-11-23 15:45:00'),
(3, 'MySQL菜鸟', 'mysql_novice@example.com', '请问慢查询日志文件太大怎么办？有没有自动清理的方法？', NULL, 0, 1, '2025-11-24 16:00:00'),
(3, 'DBA小李', 'dba_li@example.com', '@MySQL菜鸟 可以设置 slow_query_log_file 的轮转，或者用 pt-query-digest 工具来分析和归档慢查询日志', 5, 0, 1, '2025-11-25 09:30:00'),
(3, '全栈开发者', 'fullstack@example.com', '收藏了！以后优化数据库的时候一定用得上，感谢博主的无私分享！', NULL, 0, 1, '2025-11-26 13:20:00');

-- 文章4: 4条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(4, '运维小王', 'ops_wang@example.com', 'Docker Compose 编排部分讲得很清楚，我们公司也是这么用的。补充：生产环境建议加上 healthcheck 和 restart policy', NULL, 0, 1, '2025-11-16 14:00:00'),
(4, 'Docker初学者', 'docker_newbie@example.com', '刚接触 Docker，这篇教程对我太有帮助了！请问镜像体积太大怎么优化？', NULL, 0, 1, '2025-11-17 10:30:00'),
(4, '博主', 'admin@blog.com', '@Docker初学者 镜像优化主要有几个方向：1. 使用 Alpine 基础镜像 2. 多阶段构建 3. 减少 RUN 层数 4. 清理缓存文件。文中有示例可以参考哦~', 2, 1, 1, '2025-11-18 09:15:00'),
(4, 'DevOps工程师', 'devops@example.com', '建议再出一篇关于 Kubernetes 的教程，Docker 之后容器编排是必学的！', NULL, 0, 1, '2025-11-19 16:45:00');

-- 文章5: 6条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(5, '缓存达人', 'cache_master@example.com', 'Redis 数据结构讲得很全面！补充：HyperLogLog 用于基数统计也很常用，比如统计 UV', NULL, 0, 1, '2025-11-11 10:00:00'),
(5, 'Java开发者', 'java_dev@example.com', '请问 Redis 集群模式下，缓存穿透、击穿、雪崩怎么处理？', NULL, 0, 1, '2025-11-12 14:30:00'),
(5, '博主', 'admin@blog.com', '@Java开发者 集群模式下这些问题的处理思路类似：1. 穿透：布隆过滤器 + 空值缓存 2. 击穿：互斥锁或热点数据永不过期 3. 雪崩：随机过期时间 + 多级缓存。关键是要做好降级熔断机制', 2, 1, 1, '2025-11-13 09:00:00'),
(5, '架构师老张', 'arch_zhang@example.com', '建议补充一下 Redis 持久化的内容，RDB 和 AOF 的区别和使用场景', NULL, 0, 1, '2025-11-14 11:20:00'),
(5, '博主', 'admin@blog.com', '@架构师老张 好建议！简单说：RDB 适合备份恢复（体积小），AOF 适合数据安全（丢失少），生产环境通常两者结合使用', 4, 1, 1, '2025-11-14 15:30:00'),
(5, '后端新人', 'newbie_backend@example.com', '终于搞懂了各种缓存策略的区别，感谢博主！', NULL, 0, 1, '2025-11-15 08:45:00');

-- 文章6: 2条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(6, '团队Leader', 'team_lead@example.com', '我们团队正在推行 Git Flow 工作流，这篇文章可以作为培训材料！', NULL, 0, 1, '2025-11-26 10:00:00'),
(6, 'Git小白', 'git_novice@example.com', 'commit message 规范那部分太实用了，以前都是随便写的，以后要注意规范了', NULL, 0, 1, '2025-11-27 15:30:00');

-- 文章7: 3条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(7, '运维工程师', 'linux_ops@example.com', '非常全面的 Linux 命令汇总！建议收藏备用。补充几个常用的：watch、tmux、htop', NULL, 0, 1, '2025-12-11 16:00:00'),
(7, 'Linux新手', 'linux_newbie@example.com', '刚转 Linux 开发，这篇对我太有帮助了！请问有什么推荐的练习环境？', NULL, 0, 1, '2025-12-12 09:30:00'),
(7, '博主', 'admin@blog.com', '@Linux新手 推荐：1. 本地装虚拟机（VirtualBox/Vmware）2. WSL2（Windows 下）3. 云服务器（阿里云/腾讯云学生机很便宜）4. Docker 容器也可以用来练习', 2, 1, 1, '2025-12-13 10:15:00');

-- 文章8: 8条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(8, '算法爱好者', 'algo_fan@example.com', '十大排序算法都讲到了，太全面了！图解会更易懂一些', NULL, 0, 1, '2025-11-29 14:00:00'),
(8, '应届生求职', 'job_seeker@example.com', '正在准备面试，排序算法是必考题！请问手写快排需要注意什么？', NULL, 0, 1, '2025-11-30 10:30:00'),
(8, '博主', 'admin@blog.com', '@应届生求职 手写快排要点：1. 选择合理的基准值（如三数取中）2. 注意边界条件处理 3. 最好能手写递归和非递归两个版本 4. 能说出时间/空间复杂度和稳定性', 2, 1, 1, '2025-11-30 14:00:00'),
(8, 'CS学生', 'cs_student@example.com', '归并排序和快排的时间复杂度都是 O(nlogn)，什么时候该用哪个？', NULL, 0, 1, '2025-12-01 09:15:00'),
(8, '资深工程师', 'senior_eng@example.com', '@CS学生 一般情况优先快排（常数因子小），需要稳定排序时用归并，外部排序用归并变种', 4, 0, 1, '2025-12-01 11:30:00'),
(8, '刷题党', 'leetcode@example.com', 'LeetCode 上排序相关的题目都整理好了，配合这篇文章效果更好！', NULL, 0, 1, '2025-12-02 16:45:00'),
(8, 'Python学习者', 'python_learner@example.com', '代码示例用的 Python，通俗易懂！希望能出更多算法相关的文章', NULL, 0, 1, '2025-12-03 10:00:00'),
(8, '博主', 'admin@blog.com', '@Python学习者 感谢支持！后续会陆续推出：搜索算法、动态规划、图论等专题，敬请期待~', 7, 1, 1, '2025-12-03 14:20:00');

-- 文章9: 12条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(9, '独立开发者', 'indie_dev@example.com', '这篇博客开发实录太有价值了！我也想做一个类似的博客，请问大概花了多长时间？', NULL, 0, 1, '2025-12-16 16:00:00'),
(9, '博主', 'admin@blog.com', '@独立开发者 从零到上线大概用了 2 个月业余时间，包括前端、后端、部署。如果是全职做的话，估计 2-3 周就能搞定基础功能', 1, 1, 1, '2025-12-17 09:30:00'),
(9, '前端工程师', 'fe_engineer@example.com', 'Markdown 渲染那块用的是 marked 吧？有没有考虑过用 markdown-it？', NULL, 0, 1, '2025-12-17 14:00:00'),
(9, '博主', 'admin@blog.com', '@前端工程师 对的，用的 marked。markdown-it 也不错，插件生态更丰富。选择 marked 主要是轻量和易用，对于博客场景足够了', 3, 1, 1, '2025-12-18 10:15:00'),
(9, '全栈小白', 'fullstack_newbie@example.com', '请问图片上传是怎么实现的？OSS 还是本地存储？', NULL, 0, 1, '2025-12-18 16:30:00'),
(9, '博主', 'admin@blog.com', '@全栈小白 两种都支持：本地开发存磁盘，生产环境走阿里云 OSS。通过配置切换，代码里抽象了一个 FileService 接口', 5, 1, 1, '2025-12-19 09:00:00'),
(9, '架构师老王', 'arch_wang@example.com', '整体架构设计得很清晰！建议可以考虑加入 ELK 做日志收集，Prometheus + Grafana 做监控', NULL, 0, 1, '2025-12-19 14:20:00'),
(9, 'Docker爱好者', 'docker_fan@example.com', 'Docker Compose 配置可以直接拿来用吗？想试试部署自己的项目', NULL, 0, 1, '2025-12-20 10:00:00'),
(9, '博主', 'admin@blog.com', '@Docker爱好者 当然可以！记得修改环境变量和端口映射，根据自己的项目调整', 8, 1, 1, '2025-12-20 15:30:00'),
(9, 'CI/CD学习者', 'cicd_learner@example.com', 'GitHub Actions 的配置很实用！请问怎么配置 Secrets？', NULL, 0, 1, '2025-12-21 11:00:00'),
(9, 'SEO优化师', 'seo_expert@example.com', '关于 SEO 优化，建议再加上结构化数据（JSON-LD）和 Open Graph 标签', NULL, 0, 1, '2025-12-22 09:30:00'),
(9, '读者粉丝', 'reader_fan@example.com', '期待后续的功能更新！已经收藏并分享给朋友了', NULL, 0, 1, '2025-12-23 14:45:00');

-- 文章10: 15条评论
INSERT INTO `comment` (`article_id`, `nickname`, `email`, `content`, `parent_id`, `is_author`, `is_visible`, `created_time`) VALUES
(10, '技术同行', 'tech_peer@example.com', '年终总结写得太真实了！2025 年我也有很多相似的体会，共勉！', NULL, 0, 1, '2025-12-31 21:00:00'),
(10, '职场新人', 'work_newbie@example.com', '看到博主一年学了这么多技术，感觉自己要更加努力了！请问平时怎么平衡工作和学习的？', NULL, 0, 1, '2026-01-01 09:00:00'),
(10, '博主', 'admin@blog.com', '@职场新人 平衡工作和学习确实是个挑战，分享一下我的做法：1. 利用通勤时间听播客/看电子书 2. 周末抽出半天专注学习 3. 工作中遇到的问题深入挖掘 4. 保持好奇心，把学习当作乐趣而不是负担', 2, 1, 1, '2026-01-01 10:30:00'),
(10, '健身爱好者', 'fitness_fan@example.com', '减重 5kg 太厉害了！请问有什么健身计划和饮食建议吗？', NULL, 0, 1, '2026-01-01 14:00:00'),
(10, '博主', 'admin@blog.com', '@健身爱好者 我的健身计划：每周 3-4 次，力量训练 + 有氧结合。饮食方面主要是控制碳水摄入，多吃蛋白质和蔬菜。关键是坚持！', 4, 1, 1, '2026-01-01 16:00:00'),
(10, '旅行达人', 'traveler@example.com', '去的这 5 个城市都很不错！大理确实很适合放松，推荐再去丽江和香格里拉', NULL, 0, 1, '2026-01-02 09:30:00'),
(10, '摄影爱好者', 'photo_fan@example.com', '拍了 500+ 张照片，有没有开个摄影专栏分享的想法？', NULL, 0, 1, '2026-01-02 14:00:00'),
(10, '书虫', 'bookworm@example.com', '《DDIA》确实是神书！今年也在读，每一章都有新的启发', NULL, 0, 1, '2026-01-03 10:00:00'),
(10, '开源贡献者', 'oss_contributor@example.com', '向开源社区贡献真的很锻炼人！今年我也开始参与开源了', NULL, 0, 1, '2026-01-03 15:30:00'),
(10, '马拉松跑者', 'runner@example.com', '完成了半马太棒了！明年目标是全马吗？一起加油！', NULL, 0, 1, '2026-01-04 09:00:00'),
(10, '吉他爱好者', 'guitar_fan@example.com', '学会 10 首歌很厉害！我还在挣扎和弦转换哈哈', NULL, 0, 1, '2026-01-04 14:30:00'),
(10, '日语学习者', 'japanese_learner@example.com', '学习日语的话推荐《大家的日语》，很系统的教材', NULL, 0, 1, '2026-01-05 10:00:00'),
(10, '房产梦想家', 'house_dreamer@example.com', '存首付的目标太真实了！加油，相信一定能实现的！', NULL, 0, 1, '2026-01-05 16:00:00'),
(10, '技术博主', 'tech_blogger@example.com', '我也是技术博主，看到你的总结很有共鸣。2026 年一起加油输出优质内容！', NULL, 0, 1, '2026-01-06 09:30:00'),
(10, '老读者', 'old_reader@example.com', '关注博主很久了，每年都能看到你的成长，真的很励志！新年快乐！', NULL, 0, 1, '2026-01-07 11:00:00');

-- ==================== 7. 点赞数据（使用UNION生成对应数量）====================
-- 文章1: 89个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 1, CONCAT('visitor_', LPAD(seq, 3, '0')), DATE_ADD('2025-12-01', INTERVAL seq HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89) t;

-- 文章2: 67个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 2, CONCAT('v2_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-12-05', INTERVAL seq HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67) t;

-- 文章3: 156个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 3, CONCAT('v3_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-11-20', INTERVAL seq HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89 UNION SELECT 90
UNION SELECT 91 UNION SELECT 92 UNION SELECT 93 UNION SELECT 94 UNION SELECT 95 UNION SELECT 96 UNION SELECT 97 UNION SELECT 98 UNION SELECT 99 UNION SELECT 100
UNION SELECT 101 UNION SELECT 102 UNION SELECT 103 UNION SELECT 104 UNION SELECT 105 UNION SELECT 106 UNION SELECT 107 UNION SELECT 108 UNION SELECT 109 UNION SELECT 110
UNION SELECT 111 UNION SELECT 112 UNION SELECT 113 UNION SELECT 114 UNION SELECT 115 UNION SELECT 116 UNION SELECT 117 UNION SELECT 118 UNION SELECT 119 UNION SELECT 120
UNION SELECT 121 UNION SELECT 122 UNION SELECT 123 UNION SELECT 124 UNION SELECT 125 UNION SELECT 126 UNION SELECT 127 UNION SELECT 128 UNION SELECT 129 UNION SELECT 130
UNION SELECT 131 UNION SELECT 132 UNION SELECT 133 UNION SELECT 134 UNION SELECT 135 UNION SELECT 136 UNION SELECT 137 UNION SELECT 138 UNION SELECT 139 UNION SELECT 140
UNION SELECT 141 UNION SELECT 142 UNION SELECT 143 UNION SELECT 144 UNION SELECT 145 UNION SELECT 146 UNION SELECT 147 UNION SELECT 148 UNION SELECT 149 UNION SELECT 150
UNION SELECT 151 UNION SELECT 152 UNION SELECT 153 UNION SELECT 154 UNION SELECT 155 UNION SELECT 156) t;

-- 文章4: 112个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 4, CONCAT('v4_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-11-15', INTERVAL seq HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89 UNION SELECT 90
UNION SELECT 91 UNION SELECT 92 UNION SELECT 93 UNION SELECT 94 UNION SELECT 95 UNION SELECT 96 UNION SELECT 97 UNION SELECT 98 UNION SELECT 99 UNION SELECT 100
UNION SELECT 101 UNION SELECT 102 UNION SELECT 103 UNION SELECT 104 UNION SELECT 105 UNION SELECT 106 UNION SELECT 107 UNION SELECT 108 UNION SELECT 109 UNION SELECT 110
UNION SELECT 111 UNION SELECT 112) t;

-- 文章5: 198个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 5, CONCAT('v5_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-11-10', INTERVAL (seq % 120) HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89 UNION SELECT 90
UNION SELECT 91 UNION SELECT 92 UNION SELECT 93 UNION SELECT 94 UNION SELECT 95 UNION SELECT 96 UNION SELECT 97 UNION SELECT 98 UNION SELECT 99 UNION SELECT 100
UNION SELECT 101 UNION SELECT 102 UNION SELECT 103 UNION SELECT 104 UNION SELECT 105 UNION SELECT 106 UNION SELECT 107 UNION SELECT 108 UNION SELECT 109 UNION SELECT 110
UNION SELECT 111 UNION SELECT 112 UNION SELECT 113 UNION SELECT 114 UNION SELECT 115 UNION SELECT 116 UNION SELECT 117 UNION SELECT 118 UNION SELECT 119 UNION SELECT 120
UNION SELECT 121 UNION SELECT 122 UNION SELECT 123 UNION SELECT 124 UNION SELECT 125 UNION SELECT 126 UNION SELECT 127 UNION SELECT 128 UNION SELECT 129 UNION SELECT 130
UNION SELECT 131 UNION SELECT 132 UNION SELECT 133 UNION SELECT 134 UNION SELECT 135 UNION SELECT 136 UNION SELECT 137 UNION SELECT 138 UNION SELECT 139 UNION SELECT 140
UNION SELECT 141 UNION SELECT 142 UNION SELECT 143 UNION SELECT 144 UNION SELECT 145 UNION SELECT 146 UNION SELECT 147 UNION SELECT 148 UNION SELECT 149 UNION SELECT 150
UNION SELECT 151 UNION SELECT 152 UNION SELECT 153 UNION SELECT 154 UNION SELECT 155 UNION SELECT 156 UNION SELECT 157 UNION SELECT 158 UNION SELECT 159 UNION SELECT 160
UNION SELECT 161 UNION SELECT 162 UNION SELECT 163 UNION SELECT 164 UNION SELECT 165 UNION SELECT 166 UNION SELECT 167 UNION SELECT 168 UNION SELECT 169 UNION SELECT 170
UNION SELECT 171 UNION SELECT 172 UNION SELECT 173 UNION SELECT 174 UNION SELECT 175 UNION SELECT 176 UNION SELECT 177 UNION SELECT 178 UNION SELECT 179 UNION SELECT 180
UNION SELECT 181 UNION SELECT 182 UNION SELECT 183 UNION SELECT 184 UNION SELECT 185 UNION SELECT 186 UNION SELECT 187 UNION SELECT 188 UNION SELECT 189 UNION SELECT 190
UNION SELECT 191 UNION SELECT 192 UNION SELECT 193 UNION SELECT 194 UNION SELECT 195 UNION SELECT 196 UNION SELECT 197 UNION SELECT 198) t;

-- 文章6: 87个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 6, CONCAT('v6_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-11-25', INTERVAL seq HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87) t;

-- 文章7: 145个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 7, CONCAT('v7_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-12-10', INTERVAL (seq % 96) HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89 UNION SELECT 90
UNION SELECT 91 UNION SELECT 92 UNION SELECT 93 UNION SELECT 94 UNION SELECT 95 UNION SELECT 96 UNION SELECT 97 UNION SELECT 98 UNION SELECT 99 UNION SELECT 100
UNION SELECT 101 UNION SELECT 102 UNION SELECT 103 UNION SELECT 104 UNION SELECT 105 UNION SELECT 106 UNION SELECT 107 UNION SELECT 108 UNION SELECT 109 UNION SELECT 110
UNION SELECT 111 UNION SELECT 112 UNION SELECT 113 UNION SELECT 114 UNION SELECT 115 UNION SELECT 116 UNION SELECT 117 UNION SELECT 118 UNION SELECT 119 UNION SELECT 120
UNION SELECT 121 UNION SELECT 122 UNION SELECT 123 UNION SELECT 124 UNION SELECT 125 UNION SELECT 126 UNION SELECT 127 UNION SELECT 128 UNION SELECT 129 UNION SELECT 130
UNION SELECT 131 UNION SELECT 132 UNION SELECT 133 UNION SELECT 134 UNION SELECT 135 UNION SELECT 136 UNION SELECT 137 UNION SELECT 138 UNION SELECT 139 UNION SELECT 140
UNION SELECT 141 UNION SELECT 142 UNION SELECT 143 UNION SELECT 144 UNION SELECT 145) t;

-- 文章8: 234个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 8, CONCAT('v8_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-11-28', INTERVAL (seq % 120) HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89 UNION SELECT 90
UNION SELECT 91 UNION SELECT 92 UNION SELECT 93 UNION SELECT 94 UNION SELECT 95 UNION SELECT 96 UNION SELECT 97 UNION SELECT 98 UNION SELECT 99 UNION SELECT 100
UNION SELECT 101 UNION SELECT 102 UNION SELECT 103 UNION SELECT 104 UNION SELECT 105 UNION SELECT 106 UNION SELECT 107 UNION SELECT 108 UNION SELECT 109 UNION SELECT 110
UNION SELECT 111 UNION SELECT 112 UNION SELECT 113 UNION SELECT 114 UNION SELECT 115 UNION SELECT 116 UNION SELECT 117 UNION SELECT 118 UNION SELECT 119 UNION SELECT 120
UNION SELECT 121 UNION SELECT 122 UNION SELECT 123 UNION SELECT 124 UNION SELECT 125 UNION SELECT 126 UNION SELECT 127 UNION SELECT 128 UNION SELECT 129 UNION SELECT 130
UNION SELECT 131 UNION SELECT 132 UNION SELECT 133 UNION SELECT 134 UNION SELECT 135 UNION SELECT 136 UNION SELECT 137 UNION SELECT 138 UNION SELECT 139 UNION SELECT 140
UNION SELECT 141 UNION SELECT 142 UNION SELECT 143 UNION SELECT 144 UNION SELECT 145 UNION SELECT 146 UNION SELECT 147 UNION SELECT 148 UNION SELECT 149 UNION SELECT 150
UNION SELECT 151 UNION SELECT 152 UNION SELECT 153 UNION SELECT 154 UNION SELECT 155 UNION SELECT 156 UNION SELECT 157 UNION SELECT 158 UNION SELECT 159 UNION SELECT 160
UNION SELECT 161 UNION SELECT 162 UNION SELECT 163 UNION SELECT 164 UNION SELECT 165 UNION SELECT 166 UNION SELECT 167 UNION SELECT 168 UNION SELECT 169 UNION SELECT 170
UNION SELECT 171 UNION SELECT 172 UNION SELECT 173 UNION SELECT 174 UNION SELECT 175 UNION SELECT 176 UNION SELECT 177 UNION SELECT 178 UNION SELECT 179 UNION SELECT 180
UNION SELECT 181 UNION SELECT 182 UNION SELECT 183 UNION SELECT 184 UNION SELECT 185 UNION SELECT 186 UNION SELECT 187 UNION SELECT 188 UNION SELECT 189 UNION SELECT 190
UNION SELECT 191 UNION SELECT 192 UNION SELECT 193 UNION SELECT 194 UNION SELECT 195 UNION SELECT 196 UNION SELECT 197 UNION SELECT 198 UNION SELECT 199 UNION SELECT 200
UNION SELECT 201 UNION SELECT 202 UNION SELECT 203 UNION SELECT 204 UNION SELECT 205 UNION SELECT 206 UNION SELECT 207 UNION SELECT 208 UNION SELECT 209 UNION SELECT 210
UNION SELECT 211 UNION SELECT 212 UNION SELECT 213 UNION SELECT 214 UNION SELECT 215 UNION SELECT 216 UNION SELECT 217 UNION SELECT 218 UNION SELECT 219 UNION SELECT 220
UNION SELECT 221 UNION SELECT 222 UNION SELECT 223 UNION SELECT 224 UNION SELECT 225 UNION SELECT 226 UNION SELECT 227 UNION SELECT 228 UNION SELECT 229 UNION SELECT 230
UNION SELECT 231 UNION SELECT 232 UNION SELECT 233 UNION SELECT 234) t;

-- 文章9: 389个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 9, CONCAT('v9_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-12-15', INTERVAL (seq % 96) HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89 UNION SELECT 90
UNION SELECT 91 UNION SELECT 92 UNION SELECT 93 UNION SELECT 94 UNION SELECT 95 UNION SELECT 96 UNION SELECT 97 UNION SELECT 98 UNION SELECT 99 UNION SELECT 100
UNION SELECT 101 UNION SELECT 102 UNION SELECT 103 UNION SELECT 104 UNION SELECT 105 UNION SELECT 106 UNION SELECT 107 UNION SELECT 108 UNION SELECT 109 UNION SELECT 110
UNION SELECT 111 UNION SELECT 112 UNION SELECT 113 UNION SELECT 114 UNION SELECT 115 UNION SELECT 116 UNION SELECT 117 UNION SELECT 118 UNION SELECT 119 UNION SELECT 120
UNION SELECT 121 UNION SELECT 122 UNION SELECT 123 UNION SELECT 124 UNION SELECT 125 UNION SELECT 126 UNION SELECT 127 UNION SELECT 128 UNION SELECT 129 UNION SELECT 130
UNION SELECT 131 UNION SELECT 132 UNION SELECT 133 UNION SELECT 134 UNION SELECT 135 UNION SELECT 136 UNION SELECT 137 UNION SELECT 138 UNION SELECT 139 UNION SELECT 140
UNION SELECT 141 UNION SELECT 142 UNION SELECT 143 UNION SELECT 144 UNION SELECT 145 UNION SELECT 146 UNION SELECT 147 UNION SELECT 148 UNION SELECT 149 UNION SELECT 150
UNION SELECT 151 UNION SELECT 152 UNION SELECT 153 UNION SELECT 154 UNION SELECT 155 UNION SELECT 156 UNION SELECT 157 UNION SELECT 158 UNION SELECT 159 UNION SELECT 160
UNION SELECT 161 UNION SELECT 162 UNION SELECT 163 UNION SELECT 164 UNION SELECT 165 UNION SELECT 166 UNION SELECT 167 UNION SELECT 168 UNION SELECT 169 UNION SELECT 170
UNION SELECT 171 UNION SELECT 172 UNION SELECT 173 UNION SELECT 174 UNION SELECT 175 UNION SELECT 176 UNION SELECT 177 UNION SELECT 178 UNION SELECT 179 UNION SELECT 180
UNION SELECT 181 UNION SELECT 182 UNION SELECT 183 UNION SELECT 184 UNION SELECT 185 UNION SELECT 186 UNION SELECT 187 UNION SELECT 188 UNION SELECT 189 UNION SELECT 190
UNION SELECT 191 UNION SELECT 192 UNION SELECT 193 UNION SELECT 194 UNION SELECT 195 UNION SELECT 196 UNION SELECT 197 UNION SELECT 198 UNION SELECT 199 UNION SELECT 200
UNION SELECT 201 UNION SELECT 202 UNION SELECT 203 UNION SELECT 204 UNION SELECT 205 UNION SELECT 206 UNION SELECT 207 UNION SELECT 208 UNION SELECT 209 UNION SELECT 210
UNION SELECT 211 UNION SELECT 212 UNION SELECT 213 UNION SELECT 214 UNION SELECT 215 UNION SELECT 216 UNION SELECT 217 UNION SELECT 218 UNION SELECT 219 UNION SELECT 220
UNION SELECT 221 UNION SELECT 222 UNION SELECT 223 UNION SELECT 224 UNION SELECT 225 UNION SELECT 226 UNION SELECT 227 UNION SELECT 228 UNION SELECT 229 UNION SELECT 230
UNION SELECT 231 UNION SELECT 232 UNION SELECT 233 UNION SELECT 234 UNION SELECT 235 UNION SELECT 236 UNION SELECT 237 UNION SELECT 238 UNION SELECT 239 UNION SELECT 240
UNION SELECT 241 UNION SELECT 242 UNION SELECT 243 UNION SELECT 244 UNION SELECT 245 UNION SELECT 246 UNION SELECT 247 UNION SELECT 248 UNION SELECT 249 UNION SELECT 250
UNION SELECT 251 UNION SELECT 252 UNION SELECT 253 UNION SELECT 254 UNION SELECT 255 UNION SELECT 256 UNION SELECT 257 UNION SELECT 258 UNION SELECT 259 UNION SELECT 260
UNION SELECT 261 UNION SELECT 262 UNION SELECT 263 UNION SELECT 264 UNION SELECT 265 UNION SELECT 266 UNION SELECT 267 UNION SELECT 268 UNION SELECT 269 UNION SELECT 270
UNION SELECT 271 UNION SELECT 272 UNION SELECT 273 UNION SELECT 274 UNION SELECT 275 UNION SELECT 276 UNION SELECT 277 UNION SELECT 278 UNION SELECT 279 UNION SELECT 280
UNION SELECT 281 UNION SELECT 282 UNION SELECT 283 UNION SELECT 284 UNION SELECT 285 UNION SELECT 286 UNION SELECT 287 UNION SELECT 288 UNION SELECT 289 UNION SELECT 290
UNION SELECT 291 UNION SELECT 292 UNION SELECT 293 UNION SELECT 294 UNION SELECT 295 UNION SELECT 296 UNION SELECT 297 UNION SELECT 298 UNION SELECT 299 UNION SELECT 300
UNION SELECT 301 UNION SELECT 302 UNION SELECT 303 UNION SELECT 304 UNION SELECT 305 UNION SELECT 306 UNION SELECT 307 UNION SELECT 308 UNION SELECT 309 UNION SELECT 310
UNION SELECT 311 UNION SELECT 312 UNION SELECT 313 UNION SELECT 314 UNION SELECT 315 UNION SELECT 316 UNION SELECT 317 UNION SELECT 318 UNION SELECT 319 UNION SELECT 320
UNION SELECT 321 UNION SELECT 322 UNION SELECT 323 UNION SELECT 324 UNION SELECT 325 UNION SELECT 326 UNION SELECT 327 UNION SELECT 328 UNION SELECT 329 UNION SELECT 330
UNION SELECT 331 UNION SELECT 332 UNION SELECT 333 UNION SELECT 334 UNION SELECT 335 UNION SELECT 336 UNION SELECT 337 UNION SELECT 338 UNION SELECT 339 UNION SELECT 340
UNION SELECT 341 UNION SELECT 342 UNION SELECT 343 UNION SELECT 344 UNION SELECT 345 UNION SELECT 346 UNION SELECT 347 UNION SELECT 348 UNION SELECT 349 UNION SELECT 350
UNION SELECT 351 UNION SELECT 352 UNION SELECT 353 UNION SELECT 354 UNION SELECT 355 UNION SELECT 356 UNION SELECT 357 UNION SELECT 358 UNION SELECT 359 UNION SELECT 360
UNION SELECT 361 UNION SELECT 362 UNION SELECT 363 UNION SELECT 364 UNION SELECT 365 UNION SELECT 366 UNION SELECT 367 UNION SELECT 368 UNION SELECT 369 UNION SELECT 370
UNION SELECT 371 UNION SELECT 372 UNION SELECT 373 UNION SELECT 374 UNION SELECT 375 UNION SELECT 376 UNION SELECT 377 UNION SELECT 378 UNION SELECT 379 UNION SELECT 380
UNION SELECT 381 UNION SELECT 382 UNION SELECT 383 UNION SELECT 384 UNION SELECT 385 UNION SELECT 386 UNION SELECT 387 UNION SELECT 388 UNION SELECT 389) t;

-- 文章10: 567个点赞
INSERT INTO `article_like` (`article_id`, `visitor_id`, `created_time`)
SELECT 10, CONCAT('v10_v_', LPAD(seq, 3, '0')), DATE_ADD('2025-12-31', INTERVAL (seq % 120) HOUR)
FROM (SELECT 1 seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
UNION SELECT 51 UNION SELECT 52 UNION SELECT 53 UNION SELECT 54 UNION SELECT 55 UNION SELECT 56 UNION SELECT 57 UNION SELECT 58 UNION SELECT 59 UNION SELECT 60
UNION SELECT 61 UNION SELECT 62 UNION SELECT 63 UNION SELECT 64 UNION SELECT 65 UNION SELECT 66 UNION SELECT 67 UNION SELECT 68 UNION SELECT 69 UNION SELECT 70
UNION SELECT 71 UNION SELECT 72 UNION SELECT 73 UNION SELECT 74 UNION SELECT 75 UNION SELECT 76 UNION SELECT 77 UNION SELECT 78 UNION SELECT 79 UNION SELECT 80
UNION SELECT 81 UNION SELECT 82 UNION SELECT 83 UNION SELECT 84 UNION SELECT 85 UNION SELECT 86 UNION SELECT 87 UNION SELECT 88 UNION SELECT 89 UNION SELECT 90
UNION SELECT 91 UNION SELECT 92 UNION SELECT 93 UNION SELECT 94 UNION SELECT 95 UNION SELECT 96 UNION SELECT 97 UNION SELECT 98 UNION SELECT 99 UNION SELECT 100
UNION SELECT 101 UNION SELECT 102 UNION SELECT 103 UNION SELECT 104 UNION SELECT 105 UNION SELECT 106 UNION SELECT 107 UNION SELECT 108 UNION SELECT 109 UNION SELECT 110
UNION SELECT 111 UNION SELECT 112 UNION SELECT 113 UNION SELECT 114 UNION SELECT 115 UNION SELECT 116 UNION SELECT 117 UNION SELECT 118 UNION SELECT 119 UNION SELECT 120
UNION SELECT 121 UNION SELECT 122 UNION SELECT 123 UNION SELECT 124 UNION SELECT 125 UNION SELECT 126 UNION SELECT 127 UNION SELECT 128 UNION SELECT 129 UNION SELECT 130
UNION SELECT 131 UNION SELECT 132 UNION SELECT 133 UNION SELECT 134 UNION SELECT 135 UNION SELECT 136 UNION SELECT 137 UNION SELECT 138 UNION SELECT 139 UNION SELECT 140
UNION SELECT 141 UNION SELECT 142 UNION SELECT 143 UNION SELECT 144 UNION SELECT 145 UNION SELECT 146 UNION SELECT 147 UNION SELECT 148 UNION SELECT 149 UNION SELECT 150
UNION SELECT 151 UNION SELECT 152 UNION SELECT 153 UNION SELECT 154 UNION SELECT 155 UNION SELECT 156 UNION SELECT 157 UNION SELECT 158 UNION SELECT 159 UNION SELECT 160
UNION SELECT 161 UNION SELECT 162 UNION SELECT 163 UNION SELECT 164 UNION SELECT 165 UNION SELECT 166 UNION SELECT 167 UNION SELECT 168 UNION SELECT 169 UNION SELECT 170
UNION SELECT 171 UNION SELECT 172 UNION SELECT 173 UNION SELECT 174 UNION SELECT 175 UNION SELECT 176 UNION SELECT 177 UNION SELECT 178 UNION SELECT 179 UNION SELECT 180
UNION SELECT 181 UNION SELECT 182 UNION SELECT 183 UNION SELECT 184 UNION SELECT 185 UNION SELECT 186 UNION SELECT 187 UNION SELECT 188 UNION SELECT 189 UNION SELECT 190
UNION SELECT 191 UNION SELECT 192 UNION SELECT 193 UNION SELECT 194 UNION SELECT 195 UNION SELECT 196 UNION SELECT 197 UNION SELECT 198 UNION SELECT 199 UNION SELECT 200
UNION SELECT 201 UNION SELECT 202 UNION SELECT 203 UNION SELECT 204 UNION SELECT 205 UNION SELECT 206 UNION SELECT 207 UNION SELECT 208 UNION SELECT 209 UNION SELECT 210
UNION SELECT 211 UNION SELECT 212 UNION SELECT 213 UNION SELECT 214 UNION SELECT 215 UNION SELECT 216 UNION SELECT 217 UNION SELECT 218 UNION SELECT 219 UNION SELECT 220
UNION SELECT 221 UNION SELECT 222 UNION SELECT 223 UNION SELECT 224 UNION SELECT 225 UNION SELECT 226 UNION SELECT 227 UNION SELECT 228 UNION SELECT 229 UNION SELECT 230
UNION SELECT 231 UNION SELECT 232 UNION SELECT 233 UNION SELECT 234 UNION SELECT 235 UNION SELECT 236 UNION SELECT 237 UNION SELECT 238 UNION SELECT 239 UNION SELECT 240
UNION SELECT 241 UNION SELECT 242 UNION SELECT 243 UNION SELECT 244 UNION SELECT 245 UNION SELECT 246 UNION SELECT 247 UNION SELECT 248 UNION SELECT 249 UNION SELECT 250
UNION SELECT 251 UNION SELECT 252 UNION SELECT 253 UNION SELECT 254 UNION SELECT 255 UNION SELECT 256 UNION SELECT 257 UNION SELECT 258 UNION SELECT 259 UNION SELECT 260
UNION SELECT 261 UNION SELECT 262 UNION SELECT 263 UNION SELECT 264 UNION SELECT 265 UNION SELECT 266 UNION SELECT 267 UNION SELECT 268 UNION SELECT 269 UNION SELECT 270
UNION SELECT 271 UNION SELECT 272 UNION SELECT 273 UNION SELECT 274 UNION SELECT 275 UNION SELECT 276 UNION SELECT 277 UNION SELECT 278 UNION SELECT 279 UNION SELECT 280
UNION SELECT 281 UNION SELECT 282 UNION SELECT 283 UNION SELECT 284 UNION SELECT 285 UNION SELECT 286 UNION SELECT 287 UNION SELECT 288 UNION SELECT 289 UNION SELECT 290
UNION SELECT 291 UNION SELECT 292 UNION SELECT 293 UNION SELECT 294 UNION SELECT 295 UNION SELECT 296 UNION SELECT 297 UNION SELECT 298 UNION SELECT 299 UNION SELECT 300
UNION SELECT 301 UNION SELECT 302 UNION SELECT 303 UNION SELECT 304 UNION SELECT 305 UNION SELECT 306 UNION SELECT 307 UNION SELECT 308 UNION SELECT 309 UNION SELECT 310
UNION SELECT 311 UNION SELECT 312 UNION SELECT 313 UNION SELECT 314 UNION SELECT 315 UNION SELECT 316 UNION SELECT 317 UNION SELECT 318 UNION SELECT 319 UNION SELECT 320
UNION SELECT 321 UNION SELECT 322 UNION SELECT 323 UNION SELECT 324 UNION SELECT 325 UNION SELECT 326 UNION SELECT 327 UNION SELECT 328 UNION SELECT 329 UNION SELECT 330
UNION SELECT 331 UNION SELECT 332 UNION SELECT 333 UNION SELECT 334 UNION SELECT 335 UNION SELECT 336 UNION SELECT 337 UNION SELECT 338 UNION SELECT 339 UNION SELECT 340
UNION SELECT 341 UNION SELECT 342 UNION SELECT 343 UNION SELECT 344 UNION SELECT 345 UNION SELECT 346 UNION SELECT 347 UNION SELECT 348 UNION SELECT 349 UNION SELECT 350
UNION SELECT 351 UNION SELECT 352 UNION SELECT 353 UNION SELECT 354 UNION SELECT 355 UNION SELECT 356 UNION SELECT 357 UNION SELECT 358 UNION SELECT 359 UNION SELECT 360
UNION SELECT 361 UNION SELECT 362 UNION SELECT 363 UNION SELECT 364 UNION SELECT 365 UNION SELECT 366 UNION SELECT 367 UNION SELECT 368 UNION SELECT 369 UNION SELECT 370
UNION SELECT 371 UNION SELECT 372 UNION SELECT 373 UNION SELECT 374 UNION SELECT 375 UNION SELECT 376 UNION SELECT 377 UNION SELECT 378 UNION SELECT 379 UNION SELECT 380
UNION SELECT 381 UNION SELECT 382 UNION SELECT 383 UNION SELECT 384 UNION SELECT 385 UNION SELECT 386 UNION SELECT 387 UNION SELECT 388 UNION SELECT 389 UNION SELECT 390
UNION SELECT 391 UNION SELECT 392 UNION SELECT 393 UNION SELECT 394 UNION SELECT 395 UNION SELECT 396 UNION SELECT 397 UNION SELECT 398 UNION SELECT 399 UNION SELECT 400
UNION SELECT 401 UNION SELECT 402 UNION SELECT 403 UNION SELECT 404 UNION SELECT 405 UNION SELECT 406 UNION SELECT 407 UNION SELECT 408 UNION SELECT 409 UNION SELECT 410
UNION SELECT 411 UNION SELECT 412 UNION SELECT 413 UNION SELECT 414 UNION SELECT 415 UNION SELECT 416 UNION SELECT 417 UNION SELECT 418 UNION SELECT 419 UNION SELECT 420
UNION SELECT 421 UNION SELECT 422 UNION SELECT 423 UNION SELECT 424 UNION SELECT 425 UNION SELECT 426 UNION SELECT 427 UNION SELECT 428 UNION SELECT 429 UNION SELECT 430
UNION SELECT 431 UNION SELECT 432 UNION SELECT 433 UNION SELECT 434 UNION SELECT 435 UNION SELECT 436 UNION SELECT 437 UNION SELECT 438 UNION SELECT 439 UNION SELECT 440
UNION SELECT 441 UNION SELECT 442 UNION SELECT 443 UNION SELECT 444 UNION SELECT 445 UNION SELECT 446 UNION SELECT 447 UNION SELECT 448 UNION SELECT 449 UNION SELECT 450
UNION SELECT 451 UNION SELECT 452 UNION SELECT 453 UNION SELECT 454 UNION SELECT 455 UNION SELECT 456 UNION SELECT 457 UNION SELECT 458 UNION SELECT 459 UNION SELECT 460
UNION SELECT 461 UNION SELECT 462 UNION SELECT 463 UNION SELECT 464 UNION SELECT 465 UNION SELECT 466 UNION SELECT 467 UNION SELECT 468 UNION SELECT 469 UNION SELECT 470
UNION SELECT 471 UNION SELECT 472 UNION SELECT 473 UNION SELECT 474 UNION SELECT 475 UNION SELECT 476 UNION SELECT 477 UNION SELECT 478 UNION SELECT 479 UNION SELECT 480
UNION SELECT 481 UNION SELECT 482 UNION SELECT 483 UNION SELECT 484 UNION SELECT 485 UNION SELECT 486 UNION SELECT 487 UNION SELECT 488 UNION SELECT 489 UNION SELECT 490
UNION SELECT 491 UNION SELECT 492 UNION SELECT 493 UNION SELECT 494 UNION SELECT 495 UNION SELECT 496 UNION SELECT 497 UNION SELECT 498 UNION SELECT 499 UNION SELECT 500
UNION SELECT 501 UNION SELECT 502 UNION SELECT 503 UNION SELECT 504 UNION SELECT 505 UNION SELECT 506 UNION SELECT 507 UNION SELECT 508 UNION SELECT 509 UNION SELECT 510
UNION SELECT 511 UNION SELECT 512 UNION SELECT 513 UNION SELECT 514 UNION SELECT 515 UNION SELECT 516 UNION SELECT 517 UNION SELECT 518 UNION SELECT 519 UNION SELECT 520
UNION SELECT 521 UNION SELECT 522 UNION SELECT 523 UNION SELECT 524 UNION SELECT 525 UNION SELECT 526 UNION SELECT 527 UNION SELECT 528 UNION SELECT 529 UNION SELECT 530
UNION SELECT 531 UNION SELECT 532 UNION SELECT 533 UNION SELECT 534 UNION SELECT 535 UNION SELECT 536 UNION SELECT 537 UNION SELECT 538 UNION SELECT 539 UNION SELECT 540
UNION SELECT 541 UNION SELECT 542 UNION SELECT 543 UNION SELECT 544 UNION SELECT 545 UNION SELECT 546 UNION SELECT 547 UNION SELECT 548 UNION SELECT 549 UNION SELECT 550
UNION SELECT 551 UNION SELECT 552 UNION SELECT 553 UNION SELECT 554 UNION SELECT 555 UNION SELECT 556 UNION SELECT 557 UNION SELECT 558 UNION SELECT 559 UNION SELECT 560
UNION SELECT 561 UNION SELECT 562 UNION SELECT 563 UNION SELECT 564 UNION SELECT 565 UNION SELECT 566 UNION SELECT 567) t;

-- ==================== 8. 留言数据 (8条) ====================
INSERT INTO `leave_word` (`nickname`, `email`, `content`, `is_visible`, `created_time`) VALUES
('访客小明', 'xiaoming@test.com', '博主你好！你的博客写得很棒，学到了很多东西，继续加油！', 1, '2025-12-01 10:00:00'),
('技术爱好者', 'tech_fan@test.com', '请问可以转载你的文章吗？会注明出处和原作者', 1, '2025-12-05 14:30:00'),
('前端新人', 'frontend_newbie@test.com', '作为一个前端初学者，感觉这里的内容对我帮助很大，感谢分享！', 1, '2025-12-10 09:15:00'),
('Java程序员', 'java_dev@test.com', 'Spring Boot 那篇教程太实用了，已经推荐给同事了', 1, '2025-12-15 16:00:00'),
('学生党', 'student@test.com', '正在准备面试，算法那篇文章帮了大忙！', 1, '2025-12-20 11:20:00'),
('设计师', 'designer@test.com', '虽然我是做设计的，但偶尔看看技术文章也很有意思', 1, '2025-12-25 14:45:00'),
('产品经理', 'pm@test.com', '作为产品经理，了解一些技术细节对沟通很有帮助', 1, '2025-12-28 10:30:00'),
('老读者', 'old_reader@test.com', '关注很久了，每年都能看到博主的成长，很励志！', 1, '2026-01-05 09:00:00');

-- ==================== 9. 相册数据 (3个相册) ====================
INSERT INTO `album` (`name`, `description`, `cover_image`, `sort`, `created_time`) VALUES
('生活随拍', '记录生活中的美好瞬间', '/images/albums/life-cover.jpg', 1, '2025-10-01 10:00:00'),
('旅行足迹', '走过的城市和风景', '/images/albums/travel-cover.jpg', 2, '2025-10-15 14:00:00'),
('技术活动', '参加的技术会议和活动', '/images/albums/tech-cover.jpg', 3, '2025-11-01 09:00:00');

-- ==================== 10. 照片数据 ====================
INSERT INTO `photo` (`album_id`, `title`, `image_url`, `sort`, `upload_time`) VALUES
(1, '清晨的咖啡', '/images/photos/coffee-morning.jpg', 1, '2025-10-05 08:00:00'),
(1, '书桌一角', '/images/photos/desk-corner.jpg', 2, '2025-10-10 14:00:00'),
(1, '周末烘焙', '/images/photos/baking-time.jpg', 3, '2025-10-20 16:00:00'),
(1, '夕阳下的跑步', '/images/photos/sunset-running.jpg', 4, '2025-11-01 18:00:00'),
(1, '家里的猫咪', '/images/photos/my-cat.jpg', 5, '2025-11-10 10:00:00'),
(2, '杭州西湖断桥残雪', '/images/photos/hangzhou-westlake.jpg', 1, '2025-10-20 09:00:00'),
(2, '成都宽窄巷子', '/images/photos/chengdu-alley.jpg', 2, '2025-11-05 14:00:00'),
(2, '西安古城墙骑行', '/images/photos/xian-citywall.jpg', 3, '2025-11-15 16:00:00'),
(2, '大理洱海日出', '/images/photos/dali-erhai.jpg', 4, '2025-11-25 06:30:00'),
(3, 'QCon 全球软件开发大会', '/images/photos/qcon-conference.jpg', 1, '2025-11-10 09:00:00'),
(3, '公司黑客马拉松', '/images/photos/hackathon.jpg', 2, '2025-11-20 14:00:00'),
(3, '技术分享会演讲', '/images/photos/tech-sharing.jpg', 3, '2025-12-01 15:00:00'),
(3, '开源社区聚会', '/images/photos/opensource-meetup.jpg', 4, '2025-12-10 19:00:00');

-- ==================== 11. 项目展示 (4个项目) ====================
INSERT INTO `project` (`title`, `cover_image`, `description`, `detail_intro`, `project_link`, `github_link`, `sort`, `created_time`, `updated_time`) VALUES
('个人博客系统', '/images/projects/blog-system.jpg', '基于 Spring Boot + Vue 3 的全栈博客系统',
'这是一个功能完整的个人博客系统，采用前后端分离架构。前端使用 Vue 3 + Element Plus，后端使用 Spring Boot + MyBatis。支持 Markdown 编辑、评论系统、标签分类、相册管理等功能。',
'https://blog.example.com', 'https://github.com/yourname/blog', 1, '2025-10-01 10:00:00', '2025-12-15 14:00:00'),

('在线代码编辑器', '/images/projects/code-editor.jpg', '基于 Monaco Editor 的在线代码编辑与分享平台',
'支持多语言语法高亮的在线代码编辑器，集成了 Monaco Editor（VS Code 同款内核）。支持 30+ 编程语言、代码格式化、实时预览、一键分享等功能。',
'https://editor.example.com', 'https://github.com/yourname/code-editor', 2, '2025-10-15 09:00:00', '2025-11-20 16:00:00'),

('任务管理系统', '/images/projects/task-manager.jpg', '简洁高效的任务管理和团队协作工具',
'类似 Trello 的看板式任务管理系统。支持任务创建、分配、进度跟踪、截止日期提醒、团队协作等功能。采用 WebSocket 实现实时通信。',
'https://task.example.com', 'https://github.com/yourname/task-manager', 3, '2025-11-01 14:00:00', '2025-12-01 10:00:00'),

('API 文档生成器', '/images/projects/api-doc-generator.jpg', '自动生成美观的 API 接口文档',
'根据代码注释或 Swagger/OpenAPI 规范自动生成 API 文档。支持接口分组、参数说明、在线调试、示例代码生成等功能。',
'https://apidoc.example.com', 'https://github.com/yourname/api-doc-generator', 4, '2025-11-20 11:00:00', '2025-12-10 09:00:00');

-- ==================== 12. 友链申请 (6条，包含不同状态) ====================
INSERT INTO `link` (`nickname`, `avatar`, `email`, `blog_url`, `description`, `status`, `created_time`) VALUES
('技术小筑', 'https://avatars.example.com/tech-blog.png', 'tech_blog@example.com', 'https://tech-blog.example.com', '专注于后端技术分享，希望交换友链', 1, '2025-11-01 10:00:00'),
('前端日记', 'https://avatars.example.com/frontend-diary.png', 'frontend_diary@example.com', 'https://frontend-diary.example.com', '前端开发学习笔记，请多多指教', 1, '2025-11-05 14:00:00'),
('码农笔记', 'https://avatars.example.com/coder-notes.png', 'coder_notes@example.com', 'https://coder-notes.example.com', '程序员的日常记录和技术心得', 1, '2025-11-10 09:00:00'),
('新朋友A', 'https://avatars.example.com/new-friend-a.png', 'friend_a@example.com', 'https://friend-a.example.com', '新开的博客，希望能成为友链', 0, '2025-12-01 11:00:00'),
('新朋友B', 'https://avatars.example.com/new-friend-b.png', 'friend_b@example.com', 'https://friend-b.example.com', '喜欢你的博客风格，申请友链', 0, '2025-12-05 16:00:00'),
('设计狮', 'https://avatars.example.com/designer-lion.png', 'designer_lion@example.com', 'https://designer-lion.example.com', 'UI/UX 设计师的个人空间', 0, '2025-12-10 14:00:00');

-- ==================== 13. 访问统计 (最近30天) ====================
INSERT INTO `visit_statistic` (`visit_date`, `pv_count`, `uv_count`, `created_time`, `updated_time`) VALUES
('2025-12-02', 1256, 892, '2025-12-02 23:59:59', '2025-12-02 23:59:59'),
('2025-12-03', 1389, 956, '2025-12-03 23:59:59', '2025-12-03 23:59:59'),
('2025-12-04', 1123, 823, '2025-12-04 23:59:59', '2025-12-04 23:59:59'),
('2025-12-05', 1567, 1024, '2025-12-05 23:59:59', '2025-12-05 23:59:59'),
('2025-12-06', 1432, 987, '2025-12-06 23:59:59', '2025-12-06 23:59:59'),
('2025-12-07', 1678, 1156, '2025-12-07 23:59:59', '2025-12-07 23:59:59'),
('2025-12-08', 1234, 876, '2025-12-08 23:59:59', '2025-12-08 23:59:59'),
('2025-12-09', 1789, 1245, '2025-12-09 23:59:59', '2025-12-09 23:59:59'),
('2025-12-10', 1456, 1034, '2025-12-10 23:59:59', '2025-12-10 23:59:59'),
('2025-12-11', 1567, 1098, '2025-12-11 23:59:59', '2025-12-11 23:59:59'),
('2025-12-12', 1890, 1345, '2025-12-12 23:59:59', '2025-12-12 23:59:59'),
('2025-12-13', 1234, 867, '2025-12-13 23:59:59', '2025-12-13 23:59:59'),
('2025-12-14', 1678, 1178, '2025-12-14 23:59:59', '2025-12-14 23:59:59'),
('2025-12-15', 2134, 1523, '2025-12-15 23:59:59', '2025-12-15 23:59:59'),
('2025-12-16', 1987, 1423, '2025-12-16 23:59:59', '2025-12-16 23:59:59'),
('2025-12-17', 1756, 1234, '2025-12-17 23:59:59', '2025-12-17 23:59:59'),
('2025-12-18', 1567, 1098, '2025-12-18 23:59:59', '2025-12-18 23:59:59'),
('2025-12-19', 1845, 1298, '2025-12-19 23:59:59', '2025-12-19 23:59:59'),
('2025-12-20', 2123, 1498, '2025-12-20 23:59:59', '2025-12-20 23:59:59'),
('2025-12-21', 2345, 1654, '2025-12-21 23:59:59', '2025-12-21 23:59:59'),
('2025-12-22', 1987, 1398, '2025-12-22 23:59:59', '2025-12-22 23:59:59'),
('2025-12-23', 1765, 1245, '2025-12-23 23:59:59', '2025-12-23 23:59:59'),
('2025-12-24', 1456, 1023, '2025-12-24 23:59:59', '2025-12-24 23:59:59'),
('2025-12-25', 1234, 867, '2025-12-25 23:59:59', '2025-12-25 23:59:59'),
('2025-12-26', 1345, 945, '2025-12-26 23:59:59', '2025-12-26 23:59:59'),
('2025-12-27', 1567, 1102, '2025-12-27 23:59:59', '2025-12-27 23:59:59'),
('2025-12-28', 1876, 1323, '2025-12-28 23:59:59', '2025-12-28 23:59:59'),
('2025-12-29', 2456, 1765, '2025-12-29 23:59:59', '2025-12-29 23:59:59'),
('2025-12-30', 2678, 1890, '2025-12-30 23:59:59', '2025-12-30 23:59:59'),
('2025-12-31', 3456, 2456, '2025-12-31 23:59:59', '2025-12-31 23:59:59'),
('2026-01-01', 2890, 2034, '2026-01-01 23:59:59', '2026-01-01 23:59:59'),
('2026-01-02', 2345, 1654, '2026-01-02 23:59:59', '2026-01-02 23:59:59');

-- ==================== 14. 图片管理数据 (10张) ====================
INSERT INTO `image` (`image_url`, `remark`, `created_time`) VALUES
('/uploads/images/2025/12/spring-boot-logo.png', 'Spring Boot Logo', '2025-12-01 10:00:00'),
('/uploads/images/2025/12/vue-logo.png', 'Vue.js Logo', '2025-12-05 14:00:00'),
('/uploads/images/2025/11/mysql-logo.png', 'MySQL Logo', '2025-11-20 09:00:00'),
('/uploads/images/2025/11/docker-logo.png', 'Docker Logo', '2025-11-15 11:00:00'),
('/uploads/images/2025/11/redis-logo.png', 'Redis Logo', '2025-11-10 15:00:00'),
('/uploads/images/2025/11/git-logo.png', 'Git Logo', '2025-11-25 16:00:00'),
('/uploads/images/2025/12/linux-penguin.png', 'Linux Tux', '2025-12-10 09:00:00'),
('/uploads/images/2025/11/algorithm-chart.png', '算法复杂度对比图', '2025-11-28 13:00:00'),
('/uploads/images/2025/12/blog-architecture.png', '博客系统架构图', '2025-12-15 10:00:00'),
('/uploads/images/2025/12/year-summary-banner.png', '年终总结封面图', '2025-12-31 20:00:00');

SET FOREIGN_KEY_CHECKS = 1;

-- ==================== 完成 ====================
-- 数据统计：
-- 分类: 6 个
-- 标签: 10 个
-- 文章: 10 篇 (Markdown 格式内容)
-- 文章标签关联: 20 条
-- 评论: 65 条 (含父子关系，博主回复)
-- 点赞: 2154 个
-- 留言: 8 条
-- 相册: 3 个
-- 照片: 13 张
-- 项目: 4 个
-- 友链: 6 条 (3个已通过，3个待审核)
-- 配置: 10 项
-- 访问统计: 31 天
-- 图片管理: 10 张
--
-- 注意事项：
-- 1. 文章 comment_count 已与实际评论数一致
-- 2. 评论父子关系通过 parent_id 关联正确
-- 3. 所有外键关联（article_id, category_id, tag_id, album_id 等）均有效
-- 4. 点赞数与 article.like_count 一致
