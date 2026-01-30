-- ----------------------------
-- 1、站点表
-- ----------------------------
drop table if exists sites;
create table sites
(
    site_id BIGINT PRIMARY KEY AUTO_INCREMENT comment '站点ID',
    site_name VARCHAR(32) NOT NULL comment '站点名',
    site_title VARCHAR(128) NOT NULL comment '站点title',
    site_domain VARCHAR(512) NOT NULL comment '站点域名',
    path VARCHAR(100) NOT NULL comment '生成路径',
    description VARCHAR(2014) comment '描述',
    primary key (site_id)
) engine=innodb auto_increment=1 comment = '站点表';

-- ----------------------------
-- 2、模板
-- ----------------------------

drop table if exists templates;
create table templates
(
    template_id BIGINT PRIMARY KEY AUTO_INCREMENT comment '模板ID',
    template_name VARCHAR(100) NOT NULL comment '模板名'
    type int NOT NULL comment '模板类型 1:澳门 2:香港 3:快8',
    primary key (template_id)
)engine=innodb auto_increment=1 comment = '模板表';

-- ----------------------------
-- 3、板块
-- ----------------------------
CREATE TABLE site_sections
(
    id BIGINT PRIMARY KEY AUTO_INCREMENT ,
    site_id BIGINT NOT NULL comment '站点ID',
    template_id BIGINT NOT NULL comment '模板ID',
    name VARCHAR(100) NOT NULL comment '板块名',
    type int NOT NULL comment '板块类型 1:广告 2：广告图 3:帖子 3：html 5:图库 6:综合资料 7:开奖',
    sort int not null default 0 comment '排序',
    primary key (id)
)engine=innodb auto_increment=1 comment = '板块表';

-- ----------------------------
-- 4、旗下网站
-- ----------------------------
CREATE TABLE affiliated_website
(
    id BIGINT PRIMARY KEY AUTO_INCREMENT ,
    site_id BIGINT NOT NULL comment '站点ID',
    name VARCHAR(100) NOT NULL comment '网站名',
    link VARCHAR(1024) NOT NULL comment '链接地址',
    type int NOT NULL comment '板块类型 1:澳门 2：香港 3:快8',
    primary key (id)
)engine=innodb auto_increment=1 comment = '板块表';

-- ----------------------------
-- 5、广告
-- ----------------------------
CREATE TABLE site_adv
(
    id BIGINT PRIMARY KEY AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '广告名',
    link VARCHAR(1024) NOT NULL comment '跳转地址',
    primary key (id)
)engine=innodb auto_increment=1 comment = '广告';

-- ----------------------------
-- 6、帖子内容
-- ----------------------------
CREATE TABLE post
(
    id BIGINT PRIMARY KEY AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '帖子标题',
    content longtext NOT NULL comment '内容',
    primary key (id)
)engine=innodb auto_increment=1 comment = '帖子';

-- ----------------------------
-- 7、帖子链接
-- ----------------------------
CREATE TABLE post_link
(
    id BIGINT PRIMARY KEY AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '帖子标题',
    link longtext NOT NULL comment '内容',
    sort int not null default 0 comment '排序',
    primary key (id)
)engine=innodb auto_increment=1 comment = '帖子';

-- ----------------------------
-- 8、广告
-- ----------------------------
CREATE TABLE site_pic
(
    id BIGINT PRIMARY KEY AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '图库名',
    link VARCHAR(1024) NOT NULL comment '跳转地址',
    primary key (id)
)engine=innodb auto_increment=1 comment = '图库链接';

