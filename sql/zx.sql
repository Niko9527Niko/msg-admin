-- ----------------------------
-- 1、站点表
-- ----------------------------
drop table if exists sites;
create table sites
(
    site_id BIGINT AUTO_INCREMENT comment '站点ID',
    site_name VARCHAR(32) NOT NULL comment '站点名',
    site_title VARCHAR(128) NOT NULL comment '站点title',
    site_domain VARCHAR(512) NOT NULL comment '站点域名',
    site_domain_pre VARCHAR(512) NOT NULL comment '站点域名前',
    site_domain_after VARCHAR(512) NOT NULL comment '站点域名后',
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
    template_id BIGINT AUTO_INCREMENT comment '模板ID',
    template_name VARCHAR(100) NOT NULL comment '模板名',
    type int NOT NULL comment '模板类型 1:澳门 2:香港 3:快8',
    logo1 varchar(255) DEFAULT NULL COMMENT 'logo1',
    logo2 varchar(255) DEFAULT NULL COMMENT 'logo2',
    primary key (template_id)
)engine=innodb auto_increment=1 comment = '模板表';

-- ----------------------------
-- 3、板块
-- ----------------------------
drop table if exists site_sections;
CREATE TABLE site_sections
(
    id BIGINT AUTO_INCREMENT ,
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
drop table if exists affiliated_website;
CREATE TABLE affiliated_website
(
    id BIGINT AUTO_INCREMENT ,
    site_id BIGINT NOT NULL comment '站点ID',
    name VARCHAR(100) NOT NULL comment '网站名',
    link VARCHAR(1024) NOT NULL comment '链接地址',
    type int NOT NULL comment '板块类型 1:澳门 2：香港 3:快8',
    primary key (id)
)engine=innodb auto_increment=1 comment = '板块表';

-- ----------------------------
-- 5、广告
-- ----------------------------
drop table if exists site_adv;
CREATE TABLE site_adv
(
    id BIGINT AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '广告名',
    link VARCHAR(1024) NOT NULL comment '跳转地址',
    primary key (id)
)engine=innodb auto_increment=1 comment = '广告';

-- ----------------------------
-- 6、帖子内容
-- ----------------------------
drop table if exists post;
CREATE TABLE post
(
    id BIGINT AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '帖子标题',
    content longtext NOT NULL comment '内容',
    primary key (id)
)engine=innodb auto_increment=1 comment = '帖子';

-- ----------------------------
-- 7、帖子链接
-- ----------------------------
drop table if exists post_link;
CREATE TABLE post_link
(
    id BIGINT AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '帖子标题',
    link longtext NOT NULL comment '内容',
    sort int not null default 0 comment '排序',
    primary key (id)
)engine=innodb auto_increment=1 comment = '帖子';

-- ----------------------------
-- 8、广告
-- ----------------------------
drop table if exists site_pic;
CREATE TABLE site_pic
(
    id BIGINT AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) NOT NULL comment '图库名',
    link VARCHAR(1024) NOT NULL comment '跳转地址',
    primary key (id)
)engine=innodb auto_increment=1 comment = '图库链接';

-- ----------------------------
-- 9、预测
-- ----------------------------
drop table if exists predict;
CREATE TABLE predict
(
    id BIGINT AUTO_INCREMENT ,
    sections_id BIGINT NOT NULL comment '板块ID',
    name VARCHAR(100) default NULL comment '预测',
    link VARCHAR(1024) NOT NULL comment '跳转地址',
    primary key (id)
)engine=innodb auto_increment=1 comment = '预测';


INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (1, 1, 1, '预测', 1, 1);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (2, 1, 1, '一直被模仿,从未被超越', 3, 2);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (3, 1, 1, '预测', 1, 3);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (4, 1, 1, '广告', 2, 4);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (5, 1, 1, '妈祖阁『一波主8码』', 3, 5);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (6, 1, 1, '预测', 1, 6);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (7, 1, 1, '广告', 2, 7);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (8, 1, 1, '澳門妈祖阁『⒌尾爆中特』', 3, 8);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (9, 1, 1, '预测', 1, 9);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (10, 1, 1, '广告', 2, 10);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (11, 1, 1, '澳門妈祖阁『三字解平特肖』', 3, 11);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (12, 1, 1, '广告', 2, 12);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (13, 1, 1, '收藏网址→发送到桌面→期期看最快开奖', 7, 13);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (14, 1, 1, '广告', 2, 14);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (15, 1, 1, '妈祖阁『买啥中啥』', 3, 15);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (16, 1, 1, '妈祖阁【三头中特】', 3, 16);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (17, 1, 1, '广告', 2, 17);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (18, 1, 1, '↓↓≌各地高手显料·长期免费分享≌↓↓', 4, 18);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (19, 1, 1, '：庇佑所有彩民稳稳回收', 3, 19);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (20, 1, 1, '澳門妈祖阁【热门网站】', 4, 20);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (21, 1, 1, '妈祖阁『前后肖中特』', 3, 21);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (22, 1, 1, '妈祖阁【精选5不中】', 3, 22);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (23, 1, 1, '妈祖阁『四段中特』', 3, 23);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (24, 1, 1, '澳門妈祖阁『⒈尾中特平』', 3, 24);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (25, 1, 1, '澳門妈祖阁『经典图库』', 5, 25);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (26, 1, 1, '澳門妈祖阁『平特肖复试连』', 3, 26);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (27, 1, 1, '广告商赞助&amp;精彩推荐', 4, 27);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (28, 1, 1, '妈祖阁『单双三肖主⑥码』', 3, 28);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (29, 1, 1, '私密料【三期必出特】', 3, 29);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (30, 1, 1, '澳門妈祖阁【另版四不像玄机图】', 5, 30);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (31, 1, 1, '澳門妈祖阁『四字解平特』', 3, 31);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (32, 1, 1, '全网最稳【18码中特】期期免费', 3, 32);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (33, 1, 1, '澳門妈祖阁【幸运截图灵签】', 8, 33);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (34, 1, 1, '澳門妈祖阁「每期禁杀资料」', 3, 34);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (35, 1, 1, '2026年澳门『001-365期全年综合资料』', 4, 35);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (36, 1, 2, '一直被模仿【快乐8】从未被超越', 3, 1);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (37, 1, 2, '妈祖阁『一波主8码』', 3, 2);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (38, 1, 2, '快乐8妈祖阁『⒌尾爆中特』', 3, 3);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (39, 1, 2, '快乐8妈祖阁【挂牌天书】', 5, 4);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (40, 1, 2, '快乐8妈祖阁『三字解平特肖』', 3, 5);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (41, 1, 2, '收藏网址→发送到桌面→期期看最快开奖', 7, 6);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (42, 1, 2, '↓以下博彩公司信誉最佳！服务"顶级"↓', 2, 7);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (43, 1, 2, '妈祖阁【三头中特】', 3, 8);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (44, 1, 2, '庇佑所有彩民稳稳回收', 3, 9);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (45, 1, 2, '快乐8妈祖阁【天线宝宝】', 5, 10);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (46, 1, 2, '妈祖阁『四段中特』', 3, 11);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (47, 1, 2, '快乐8妈祖阁『⒈尾中特平』', 3, 12);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (48, 1, 2, '快乐8妈祖阁【四不像】', 5, 13);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (49, 1, 2, '妈祖阁『单双三肖主⑥码』', 3, 14);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (50, 1, 2, '私密料【三期必出特】', 3, 15);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (51, 1, 2, '快乐8妈祖阁「每期禁杀资料」', 3, 16);
INSERT INTO site_sections (id, site_id, template_id, name, type, sort) VALUES (52, 1, 2, '↓以下博彩公司信誉最佳！服务"顶级"↓', 2, 17);
