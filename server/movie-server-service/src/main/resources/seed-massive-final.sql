-- ============================================================================
-- CineVault - 剩余影城 + 影厅 + 座位 + 排片 + 场次座位
-- 前置: seed.sql + seed-extra.sql + seed-massive.sql + seed-massive-cast.sql + seed-massive-extra.sql
-- ============================================================================

USE `cinevault`;

-- ============================================================================
-- 6.2 上海 (8家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_sh_njd', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(上海南京东路店)', 'wanda-sh-nanjingdong', 'https://picsum.photos/seed/wanda-sh-nanjingdong/400/600', '上海市黄浦区南京东路800号第一百货C馆8层', '021-63356666', 121.4752000, 31.2362000, 310101, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('jinyi_sh_lujiazui', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(上海陆家嘴店)', 'jinyi-sh-lujiazui', 'https://picsum.photos/seed/jinyi-sh-lujiazui/400/600', '上海市浦东新区陆家嘴西路168号正大广场8层', '021-50876666', 121.5061000, 31.2383000, 310115, '10:00:00', '23:00:00', '["杜比全景声","4K","3D","RealD","停车","无障碍"]', 1, 1),
('cgv_sh_hongqiao', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', 'CGV影城(上海虹桥天地店)', 'cgv-sh-hongqiao', 'https://picsum.photos/seed/cgv-sh-hongqiao/400/600', '上海市闵行区申长路688号虹桥天地B1', '021-64051111', 121.3160000, 31.1922000, 310112, '09:30:00', '23:00:00', '["4DX","ScreenX","杜比全景声","3D","停车"]', 1, 1),
('broadway_sh_xuhui', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '百老汇影城(上海环贸店)', 'broadway-sh-huaimao', 'https://picsum.photos/seed/broadway-sh-huaimao/400/600', '上海市徐汇区淮海中路999号环贸广场6层', '021-64228888', 121.4591000, 31.2154000, 310104, '10:00:00', '22:30:00', '["杜比全景声","4K","VIP厅","文艺厅","停车"]', 1, 1),
('zhongying_sh_jingan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(上海合生汇店)', 'zhongying-sh-heshenghui', 'https://picsum.photos/seed/zhongying-sh-heshenghui/400/600', '上海市杨浦区翔殷路1099号合生汇4层', '021-65108888', 121.5230000, 31.3038000, 310110, '10:00:00', '23:00:00', '["巨幕","杜比全景声","4K","3D","停车"]', 1, 1),
('bona_sh_changning', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '博纳国际影城(上海长宁来福士店)', 'bona-sh-changning', 'https://picsum.photos/seed/bona-sh-changning/400/600', '上海市长宁区长宁路1018号龙之梦购物中心9层', '021-62378888', 121.4188000, 31.2207000, 310105, '10:00:00', '23:00:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('dadi_sh_baoshan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '大地影院(上海宝山万达店)', 'dadi-sh-baoshan', 'https://picsum.photos/seed/dadi-sh-baoshan/400/600', '上海市宝山区一二八纪念路988号万达广场4层', '021-56126666', 121.4610000, 31.3333000, 310113, '10:00:00', '22:30:00', '["杜比全景声","4K","3D","停车","无障碍"]', 1, 1),
('happiness_sh_hongkou', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '幸福蓝海国际影城(上海虹口龙之梦店)', 'happiness-sh-hongkou', 'https://picsum.photos/seed/happiness-sh-hongkou/400/600', '上海市虹口区西江湾路388号凯德龙之梦B座6层', '021-56619999', 121.4811000, 31.2763000, 310109, '10:00:00', '22:00:00', '["杜比全景声","4K","3D","RealD","停车"]', 1, 1);

-- ============================================================================
-- 6.3 广州 (6家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_gz_tianhe', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(广州天河店)', 'wanda-gz-tianhe', 'https://picsum.photos/seed/wanda-gz-tianhe/400/600', '广州市天河区天河路228号正佳广场7层', '020-38336666', 113.3292000, 23.1330000, 440106, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('jinyi_gz_yuexiu', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(广州北京路店)', 'jinyi-gz-beijinglu', 'https://picsum.photos/seed/jinyi-gz-beijinglu/400/600', '广州市越秀区中山五路70号捷登都会4层', '020-83185555', 113.2675000, 23.1270000, 440104, '10:00:00', '22:30:00', '["杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('cgv_gz_panyu', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', 'CGV影城(广州番禺万达店)', 'cgv-gz-panyu', 'https://picsum.photos/seed/cgv-gz-panyu/400/600', '广州市番禺区番禺大道北1号万达广场3层', '020-39176666', 113.3521000, 22.9418000, 440113, '10:00:00', '23:00:00', '["4DX","ScreenX","杜比全景声","3D","停车"]', 1, 1),
('bona_gz_haizhu', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '博纳国际影城(广州保利广场店)', 'bona-gz-haizhu', 'https://picsum.photos/seed/bona-gz-haizhu/400/600', '广州市海珠区新港东路1236号保利广场5层', '020-89576666', 113.3721000, 23.0991000, 440105, '10:00:00', '23:00:00', '["IMAX","杜比全景声","4K","3D","停车"]', 1, 1),
('zhongying_gz_baiyun', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(广州凯德广场店)', 'zhongying-gz-kaide', 'https://picsum.photos/seed/zhongying-gz-kaide/400/600', '广州市白云区云城西路890号凯德广场6层', '020-36396666', 113.2688000, 23.1792000, 440111, '10:00:00', '22:30:00', '["巨幕","杜比全景声","4K","3D","停车","无障碍"]', 1, 1),
('dadi_gz_liwan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '大地影院(广州西城都荟店)', 'dadi-gz-xicheng', 'https://picsum.photos/seed/dadi-gz-xicheng/400/600', '广州市荔湾区黄沙大道8号西城都荟3层', '020-81922222', 113.2373000, 23.1145000, 440103, '10:00:00', '22:00:00', '["4K","3D","停车","无障碍"]', 1, 1);

-- ============================================================================
-- 6.4 深圳 (6家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_sz_nanshan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(深圳海岸城店)', 'wanda-sz-coastal', 'https://picsum.photos/seed/wanda-sz-coastal/400/600', '深圳市南山区文心五路33号海岸城购物中心3层', '0755-86336666', 113.9450000, 22.5180000, 440305, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('jinyi_sz_futian', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(深圳COCO Park店)', 'jinyi-sz-cocopark', 'https://picsum.photos/seed/jinyi-sz-cocopark/400/600', '深圳市福田区福华三路269号星河COCO Park 4层', '0755-82736666', 114.0640000, 22.5320000, 440304, '10:00:00', '23:00:00', '["杜比全景声","4K","3D","RealD","停车","无障碍"]', 1, 1),
('cgv_sz_longgang', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', 'CGV影城(深圳龙岗万科店)', 'cgv-sz-longgang', 'https://picsum.photos/seed/cgv-sz-longgang/400/600', '深圳市龙岗区龙翔大道7188号万科广场6层', '0755-89337777', 114.2494000, 22.7130000, 440307, '10:00:00', '23:00:00', '["4DX","杜比全景声","4K","3D","停车"]', 1, 1),
('broadway_sz_luohu', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '百老汇影城(深圳KK MALL店)', 'broadway-sz-kkmall', 'https://picsum.photos/seed/broadway-sz-kkmall/400/600', '深圳市罗湖区深南东路5016号KK MALL 5层', '0755-82208888', 114.1137000, 22.5436000, 440303, '10:00:00', '22:30:00', '["杜比全景声","4K","VIP厅","文艺厅","停车"]', 1, 1),
('zhongying_sz_baoan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(深圳壹方城店)', 'zhongying-sz-yifang', 'https://picsum.photos/seed/zhongying-sz-yifang/400/600', '深圳市宝安区宝安中心区壹方城购物中心4层', '0755-27885555', 113.8860000, 22.5550000, 440306, '10:00:00', '23:00:00', '["巨幕","杜比全景声","4K","3D","停车","无障碍"]', 1, 1),
('bona_sz_longhua', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '博纳国际影城(深圳壹方天地店)', 'bona-sz-yifangtiandi', 'https://picsum.photos/seed/bona-sz-yifangtiandi/400/600', '深圳市龙华区人民北路3032号壹方天地3层', '0755-28135555', 114.0330000, 22.6580000, 440309, '10:00:00', '23:00:00', '["IMAX","杜比全景声","4K","3D","停车"]', 1, 1);

-- ============================================================================
-- 6.5 杭州 (5家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_hz_hubing', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(杭州湖滨银泰店)', 'wanda-hz-hubing', 'https://picsum.photos/seed/wanda-hz-hubing/400/600', '杭州市上城区延安路258号湖滨银泰in77 E区3层', '0571-87926666', 120.1671000, 30.2497000, 330102, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('jinyi_hz_xixi', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(杭州西溪印象城店)', 'jinyi-hz-xixi', 'https://picsum.photos/seed/jinyi-hz-xixi/400/600', '杭州市西湖区文二西路551号西溪印象城4层', '0571-88772222', 120.0560000, 30.2546000, 330106, '10:00:00', '22:30:00', '["杜比全景声","4K","3D","RealD","停车","无障碍"]', 1, 1),
('cgv_hz_chengxi', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', 'CGV影城(杭州城西银泰店)', 'cgv-hz-chengxi', 'https://picsum.photos/seed/cgv-hz-chengxi/400/600', '杭州市拱墅区丰潭路380号城西银泰城5层', '0571-86998888', 120.1071000, 30.2991000, 330105, '10:00:00', '23:00:00', '["4DX","杜比全景声","4K","3D","停车"]', 1, 1),
('bona_hz_binjiang', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '博纳国际影城(杭州星光大道店)', 'bona-hz-xingguang', 'https://picsum.photos/seed/bona-hz-xingguang/400/600', '杭州市滨江区江南大道228号星光大道2期4层', '0571-87225555', 120.2139000, 30.2088000, 330108, '10:00:00', '22:30:00', '["IMAX","杜比全景声","4K","3D","停车"]', 1, 1),
('zhongying_hz_xiaoshan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(杭州万象汇店)', 'zhongying-hz-wanxiang', 'https://picsum.photos/seed/zhongying-hz-wanxiang/400/600', '杭州市萧山区市心北路与萧绍路交汇处万象汇5层', '0571-82607777', 120.2743000, 30.1680000, 330109, '10:00:00', '22:30:00', '["巨幕","杜比全景声","4K","3D","停车","无障碍"]', 1, 1);

-- ============================================================================
-- 6.6 成都 (5家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_cd_ifs', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(成都IFS店)', 'wanda-cd-ifs', 'https://picsum.photos/seed/wanda-cd-ifs/400/600', '成都市锦江区红星路三段1号IFS国际金融中心6层', '028-65276666', 104.0842000, 30.6559000, 510104, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('jinyi_cd_gaoxin', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(成都环球中心店)', 'jinyi-cd-huanqiu', 'https://picsum.photos/seed/jinyi-cd-huanqiu/400/600', '成都市高新区天府大道北段1700号环球中心4层', '028-83185555', 104.0659000, 30.5724000, 510107, '10:00:00', '23:00:00', '["杜比全景声","4K","3D","RealD","停车","无障碍"]', 1, 1),
('cgv_cd_wuhou', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', 'CGV影城(成都蓝色加勒比店)', 'cgv-cd-jialebi', 'https://picsum.photos/seed/cgv-cd-jialebi/400/600', '成都市武侯区科华北路151号蓝色加勒比3层', '028-68715555', 104.0824000, 30.6255000, 510107, '10:00:00', '23:00:00', '["4DX","杜比全景声","4K","3D","停车"]', 1, 1),
('zhongying_cd_chenghua', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(成都SM广场店)', 'zhongying-cd-sm', 'https://picsum.photos/seed/zhongying-cd-sm/400/600', '成都市成华区建设路55号SM广场4层', '028-84302222', 104.1088000, 30.6646000, 510108, '10:00:00', '22:30:00', '["巨幕","杜比全景声","4K","3D","停车","无障碍"]', 1, 1),
('bona_cd_jinniu', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '博纳国际影城(成都凯德金牛店)', 'bona-cd-jinniu', 'https://picsum.photos/seed/bona-cd-jinniu/400/600', '成都市金牛区交大路183号凯德广场金牛店5层', '028-87632222', 104.0442000, 30.7015000, 510106, '10:00:00', '22:30:00', '["IMAX","杜比全景声","4K","3D","停车"]', 1, 1);

-- ============================================================================
-- 6.7 武汉 (4家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_wh_guangchang', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(武汉国际广场店)', 'wanda-wh-guojiguangchang', 'https://picsum.photos/seed/wanda-wh-guojiguangchang/400/600', '武汉市江汉区解放大道690号武汉国际广场7层', '027-85718888', 114.2672000, 30.5892000, 420103, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('jinyi_wh_zhongnan', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(武汉中南路店)', 'jinyi-wh-zhongnan', 'https://picsum.photos/seed/jinyi-wh-zhongnan/400/600', '武汉市武昌区中南路9号中商广场5层', '027-87825555', 114.3351000, 30.5410000, 420106, '10:00:00', '22:30:00', '["杜比全景声","4K","3D","VIP厅","停车","无障碍"]', 1, 1),
('bona_wh_shijiecheng', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '博纳国际影城(武汉世界城店)', 'bona-wh-shijiecheng', 'https://picsum.photos/seed/bona-wh-shijiecheng/400/600', '武汉市洪山区珞喻路726号世界城广场4层', '027-87586666', 114.3938000, 30.5119000, 420111, '10:00:00', '23:00:00', '["IMAX","杜比全景声","4K","3D","停车"]', 1, 1),
('zhongying_wh_tiandi', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(武汉天地店)', 'zhongying-wh-tiandi', 'https://picsum.photos/seed/zhongying-wh-tiandi/400/600', '武汉市江岸区芦沟桥路28号武汉天地壹方购物中心5层', '027-82909999', 114.3103000, 30.6065000, 420102, '10:00:00', '22:30:00', '["巨幕","杜比全景声","4K","3D","停车","无障碍"]', 1, 1);

-- ============================================================================
-- 6.8 南京 (3家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_nj_deji', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(南京德基广场店)', 'wanda-nj-deji', 'https://picsum.photos/seed/wanda-nj-deji/400/600', '南京市鼓楼区中山路18号德基广场8层', '025-84779999', 118.7834000, 32.0487000, 320106, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('jinyi_nj_shuiyou', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(南京水游城店)', 'jinyi-nj-shuiyoucheng', 'https://picsum.photos/seed/jinyi-nj-shuiyoucheng/400/600', '南京市秦淮区建康路1号水游城4层', '025-82258888', 118.7862000, 32.0214000, 320104, '10:00:00', '22:30:00', '["杜比全景声","4K","3D","VIP厅","停车","无障碍"]', 1, 1),
('zhongying_nj_jianye', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '中影国际影城(南京万达广场店)', 'zhongying-nj-wanda', 'https://picsum.photos/seed/zhongying-nj-wanda/400/600', '南京市建邺区江东中路98号万达广场3层', '025-87712222', 118.7288000, 32.0342000, 320105, '10:00:00', '23:00:00', '["巨幕","杜比全景声","4K","3D","停车","无障碍"]', 1, 1);

-- ============================================================================
-- 6.9 重庆 (3家)
-- ============================================================================

INSERT IGNORE INTO `mv_cinemas` (`account_name`, `password_hash`, `display_name`, `slug`, `cover_url`, `address_line`, `contact_phone`, `geo_lng`, `geo_lat`, `area_code`, `business_hours_start`, `business_hours_end`, `features`, `audit_status`, `operation_status`) VALUES
('wanda_cq_jiefangbei', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '万达影城(重庆解放碑店)', 'wanda-cq-jiefangbei', 'https://picsum.photos/seed/wanda-cq-jiefangbei/400/600', '重庆市渝中区解放碑八一路168号英利大融城6层', '023-63836666', 106.5812000, 29.5614000, 500103, '09:30:00', '23:30:00', '["IMAX","杜比全景声","4K","3D","VIP厅","停车"]', 1, 1),
('cgv_cq_longhu', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', 'CGV影城(重庆龙湖天街店)', 'cgv-cq-longhu', 'https://picsum.photos/seed/cgv-cq-longhu/400/600', '重庆市江北区北城天街6号龙湖天街7层', '023-67638888', 106.5341000, 29.5775000, 500105, '10:00:00', '23:00:00', '["4DX","ScreenX","杜比全景声","3D","停车"]', 1, 1),
('jinyi_cq_nanping', '$2a$12$LJ3m4ys3LkBCVxJGqOjPkuYVOYpGOKcJmPw1hPqF.wNxRqFvGq6Oe', '金逸影城(重庆南坪万达店)', 'jinyi-cq-nanping', 'https://picsum.photos/seed/jinyi-cq-nanping/400/600', '重庆市南岸区南坪西路38号万达广场4层', '023-62816666', 106.5658000, 29.5298000, 500108, '10:00:00', '22:30:00', '["杜比全景声","4K","3D","VIP厅","停车","无障碍"]', 1, 1);
