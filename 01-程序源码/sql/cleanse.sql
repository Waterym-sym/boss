-- 创建数据库(如果不存在)
CREATE DATABASE IF NOT EXISTS recruitment CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 使用数据库
USE recruitment;

-- 创建职位信息表
CREATE TABLE IF NOT EXISTS job_positions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL COMMENT '职位名称',
    position VARCHAR(50) NOT NULL COMMENT '工作地点',
    money DECIMAL(10,2) NOT NULL COMMENT '平均薪资',
    corporation_name VARCHAR(100) NOT NULL COMMENT '公司名称',
    trait TEXT COMMENT '公司特征',
    demand TEXT COMMENT '职位要求',
    url VARCHAR(255) COMMENT '职位链接',
    max_money DECIMAL(10,2) COMMENT '最高薪资',
    min_money DECIMAL(10,2) COMMENT '最低薪资',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='职位信息表';

-- 导入数据
INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES 
    ('数据分析工程师', '北京', 9000, '大唐软件技术', "'国企', '通信/电信/网络设备'", "'在校生/应届生', '本科', '数据分析', 'mysql', '大数据', '算法分析'", 'https://q.yingjiesheng.com/jobdetail/152000224.html?property', 10000, 8000),
    ('数据分析岗 （信息中心）', '上海', 11000, '光明食品（集团）', "'国企', '农/林/牧/渔'", "'在校生/应届生', '硕士'", 'https://q.yingjiesheng.com/jobdetail/151178199.html?property', 12000, 10000),
    ('数据分析和挖掘专员（上海）', '上海', 13000, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '硕士', '车辆工程', '机械设计制造及其自动化'", 'https://q.yingjiesheng.com/jobdetail/150697040.html?property', 17000, 9000),
    ('大数据分析（2024届）', '上海', 11000, '上海城建城市运营（集团）', "'国企', '计算机硬件'", "'在校生/应届生', '硕士', '计算机科学与技术', '软件工程', '数据分析', '统计分析', '软件工程'", 'https://q.yingjiesheng.com/jobdetail/150896814.html?property', 12000, 10000),
    ('IT校招-数据分析师', '上海', 15000, '上海中通吉网络技术', "'民营', '通信/电信/网络设备'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/151036649.html?property', 20000, 10000),
    ('数据分析师（安阳）', '郑州', 6500, '河南中孚实业', "'已上市', '石油/化工/矿产/地质'", "'在校生/应届生', '硕士', '数据管理', '用户画像', '用户行为建模', '逻辑模型', '分析模型', '政治经济学'", 'https://q.yingjiesheng.com/jobdetail/151936627.html?property', 8000, 5000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('数据分析和挖掘专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '硕士', '车辆工程', '机械设计制造及其自动化'", 'https://q.yingjiesheng.com/jobdetail/150697031.html?property', 17000, 9000),
    ('数据分析助理（温州）', '温州', 6500, '南京冠盛汽配', "'民营', '贸易/进出口'", "'在校生/应届生', '本科', '数据科学与大数据技术', '统计学', '数据分析'", 'https://q.yingjiesheng.com/jobdetail/142737252.html?property', 8000, 5000),
    ('数据分析', '上海', 8000, '罗莱生活科技', "'民营', '服装/纺织/皮革'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/151306246.html?property', 9000, 7000),
    ('数据分析师（广元）', '郑州', 6500, '河南中孚实业', "'已上市', '石油/化工/矿产/地质'", "'在校生/应届生', '硕士', '数据管理', '用户画像', '用户行为建模', '逻辑模型', '分析模型', '政治经济学'", 'https://q.yingjiesheng.com/jobdetail/151936628.html?property', 8000, 5000),
    ('数据分析类（2024届校招）', '无锡', 7000, '海澜集团', "'民营', '服装/纺织/皮革'", "'在校生/应届生', '本科', '应用统计学', '金融数学'", 'https://q.yingjiesheng.com/jobdetail/150616234.html?property', 8000, 6000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('数据分析类（2024届校招）', '无锡', 7500, '海澜之家集团', "'民营', '服装/纺织/皮革'", "'在校生/应届生', '本科', '金融数学', '经济统计学', '数据分析', '商品分析', '货品分析'", 'https://q.yingjiesheng.com/jobdetail/150652763.html?property', 9000, 6000),
    ('动力系统设计及数据分析专员（上海）', '上海', 13000, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '硕士', '车辆工程', '机械设计制造及其自动化'", 'https://q.yingjiesheng.com/jobdetail/150713285.html?property', 17000, 9000),
    ('数据分析师（郑州）', '郑州', 6500, '河南中孚实业', "'已上市', '石油/化工/矿产/地质'", "'在校生/应届生', '硕士', '数据管理', '用户画像', '用户行为建模', '逻辑模型', '分析模型', '政治经济学'", 'https://q.yingjiesheng.com/jobdetail/151936626.html?property', 8000, 5000),
    ('数据分析工程师', '北京', 17500, '北京海博思创科技', "'民营', '新能源'", "'在校生/应届生', '硕士'", 'https://q.yingjiesheng.com/jobdetail/150748316.html?property', 20000, 15000),
    ('新青年-运营类（数据分析）', '上海', 7500, '上海宝尊电子商务', "'民营', '5000-10000人', '互联网/电子商务'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/153375049.html?property', 8000, 7000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('电池大数据分析专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '硕士', '计算机科学与技术'", 'https://q.yingjiesheng.com/jobdetail/150713379.html?property', 17000, 9000),
    ('数据分析岗', '内蒙古', 22500, '蒙商银行', "'国企', '银行'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/148981735.html?property', 30000, 15000),
    ('动力系统设计及数据分析专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '硕士', '车辆工程', '机械设计制造及其自动化'", 'https://q.yingjiesheng.com/jobdetail/150713271.html?property', 17000, 9000),
    ('动力系统设计及数据分析助理（桐乡）', '嘉兴', 13000, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '本科', '车辆工程', '机械设计制造及其自动化'", 'https://q.yingjiesheng.com/jobdetail/150713262.html?property', 17000, 9000),
    ('数据分析实习生（郑州）', '郑州', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '开发/研发'", 'https://q.yingjiesheng.com/jobdetail/153803906.html?property', 4500, 3000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('电池大数据分析专员（上海）', '上海', 15500, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '硕士', '计算机科学与技术'", 'https://q.yingjiesheng.com/jobdetail/150713325.html?property', 20000, 11000),
    ('数据分析师', '台州', 7500, '伟星集团', "'民营', '机械/设备/重工'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/154158995.html?property', 10000, 5000),
    ('数据分析实习生（昆明）', '昆明', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '开发/研发'", 'https://q.yingjiesheng.com/jobdetail/153803903.html?property', 4500, 3000),
    ('动力系统设计及数据分析助理（上海）', '上海', 13000, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '本科', '车辆工程', '机械设计制造及其自动化'", 'https://q.yingjiesheng.com/jobdetail/150713276.html?property', 17000, 9000),
    ('数据分析', '天津', 6750, '爱玛科技集团', "'民营', '批发/零售'", "'在校生/应届生', '硕士', '统计学', '计算机科学与技术', '统计学', '数据报告'", 'https://q.yingjiesheng.com/jobdetail/150290604.html?property', 8000, 5500);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('数据分析师', '台州', 8000, '浙江伟星实业发展', "'民营', '服装/纺织/皮革'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/154268159.html?property', 10000, 6000),
    ('数据分析实习生（北京）', '北京', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '开发/研发'", 'https://q.yingjiesheng.com/jobdetail/153803899.html?property', 4500, 3000),
    ('运营数据分析和衍生业务岗助理', '上海', 10500, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '本科', '市场营销', '电子商务'", 'https://q.yingjiesheng.com/jobdetail/150693784.html?property', 14000, 7000),
    ('数据分析', '台州', 7500, '伟星集团', "'民营', '机械/设备/重工'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/154158981.html?property', 10000, 5000),
    ('数据分析实习生（沈阳）', '沈阳', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '开发/研发'", 'https://q.yingjiesheng.com/jobdetail/153803904.html?property', 4500, 3000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('运营数据分析和衍生业务岗专员', '上海', 10500, '合众新能源汽车', "'民营', '5000-10000人', '汽车'", "'在校生/应届生', '硕士', '市场营销', '电子商务'", 'https://q.yingjiesheng.com/jobdetail/150694166.html?property', 14000, 7000),
    ('大数据分析与开发', '武汉', 9791, '中钢国际工程技术', "'国企', '建筑/建材/工程'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/153571947.html?property', 10416, 9166),
    ('数据分析工程师（实习）', '天津', 4500, '津药达仁堂集团', "'民营', '医疗/护理/卫生'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/151344005.html?property', 4500, 4500),
    ('数据分析实习生（广州）', '广州', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '开发/研发'", 'https://q.yingjiesheng.com/jobdetail/153803900.html?property', 4500, 3000),
    ('数据分析师', '台州', 5500, '浙江伟星新型建材', "'民营', '建筑/建材/工程'", "'在校生/应届生', '本科', '金融学', '应用统计学'", 'https://q.yingjiesheng.com/jobdetail/154148496.html?property', 6500, 4500);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('大数据分析工程师', '上海', 19000, '宝山钢铁', "'国企', '采掘业/冶炼'", "'在校生/应届生', '本科', '数据科学与大数据技术', '数学与应用数学', '英语', '大数据', '计算机', '技术改进'", 'https://q.yingjiesheng.com/jobdetail/151419535.html?property', 24000, 14000),
    ('数据分析实习生（石家庄）', '石家庄', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '开发/研发'", 'https://q.yingjiesheng.com/jobdetail/153803905.html?property', 4500, 3000),
    ('数据分析', '上海', 9000, '安利（中国）日用品', "'外资（非欧美）', '快速消费品(食品、饮料、化妆品)'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/154298583.html?property', 10000, 8000),
    ('数据分析岗（财务方向）', '杭州', 13333, '浙江省交通投资集团', "'国企', '多元化业务集团公司'", "'在校生/应届生', '硕士', '财务管理', '应用统计学', '数据分析', '财务'", 'https://q.yingjiesheng.com/jobdetail/150744552.html?property', 14166, 12500),
    ('数据分析实习生（杭州）', '杭州', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '开发/研发'", 'https://q.yingjiesheng.com/jobdetail/153803902.html?property', 4500, 3000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('数据分析工程师', '珠海', 12499, '珠海格力电子元器件', "'民营', '家具/家电/玩具/礼品'", "'在校生/应届生', '本科', '统计学', '工商管理'", 'https://q.yingjiesheng.com/jobdetail/153435756.html?property', 16666, 8333),
    ('人力资源实习生（数据分析方向）', '北京', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '职能类'", 'https://q.yingjiesheng.com/jobdetail/154534937.html?property', 4500, 3000),
    ('人力资源实习生（数据分析方向）（北京）', '北京', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '职能类'", 'https://q.yingjiesheng.com/jobdetail/153803895.html?property', 4500, 3000),
    ('数据分析助理工程师', '盘锦', 7500, '辽宁中蓝光电科技', "'民营', '仪器仪表/工业自动化'", "'在校生/应届生', '本科', '机械设计制造及其自动化'", 'https://q.yingjiesheng.com/jobdetail/150568377.html?property', 10000, 5000),
    ('数据分析', '北京', 7000, '首汽租赁', "'民营', '生活服务'", "'在校生/应届生', '本科', '统计学'", 'https://q.yingjiesheng.com/jobdetail/154076681.html?property', 8000, 6000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('人力资源实习生（数据分析方向）', '北京', 3750, '亚信科技(中国)', "'民营', '通信/电信运营、增值服务'", "'在校生/应届生', '本科', '职能类'", 'https://q.yingjiesheng.com/jobdetail/154535057.html?property', 4500, 3000),
    ('数据分析实习生', '大连', 4500, 'FIL（大连）科技', "'外资（欧美）', '计算机软件'", "'在校生/应届生', '本科', '英语', '数据分析', '数据库', 'html', 'javascript', '投资策略', 'tableau', 'python', '实习津贴', '岗前培训', '租房补助', '公司文化活动'", 'https://q.yingjiesheng.com/jobdetail/153585125.html?property', 5000, 4000),
    ('数据挖掘工程师(SH)', '上海', 22500, '联合汽车电子', "'合资', '汽车零配件'", "'在校生/应届生', '硕士'", 'https://q.yingjiesheng.com/jobdetail/150273096.html?property', 30000, 15000),
    ('大数据开发工程师（杭州）', '杭州', 16000, '上海清鹤科技', "'已上市', '仪器仪表/工业自动化'", "'在校生/应届生', '本科'", 'https://q.yingjiesheng.com/jobdetail/150925639.html?property', 20000, 12000),
    ('数据分析师（2024届）(J21514)', '泰州', 9000, '扬子江药业集团', "'民营', '10000人以上', '制药/生物工程'", "'在校生/应届生', '本科', '医药', '市场营销', '大数据', '统计分析', '数据管理'", 'https://q.yingjiesheng.com/jobdetail/154584945.html?property', 10000, 8000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('数据分析专员', '广州', 6500, '广东广信通信服务', "'国企', '5000-10000人', '通信/电信/网络设备'", "'1年及以上', '本科', '统计学', '计算机', '办公软件', '数据分析', 'excel', 'sql', 'word', 'ppt', '数学', '分析报告', '写作', '带薪年假', '节日福利'", 'https://q.yingjiesheng.com/jobdetail/153898416.html?property', 7000, 6000),
    ('数据分析工程师', '广州', 6000, '宜通世纪科技', "'已上市', '10000人以上', '通信/电信运营、增值服务'", "'1年及以上', '本科', '数据分析', 'hive', 'oracle', '数据挖掘', '数据挖掘算法'", 'https://q.yingjiesheng.com/jobdetail/138590770.html?property', 7000, 5000),
    ('助理大数据分析师', '北京', 8000, '北京居家科技', "'民营', '50-150人', '计算机软件'", "'无需经验', '本科', '统计学', '数据分析', 'sql', '数学', '编程语言', '数据收集', '数据挖掘', '数据可视化', 'tableau'", 'https://q.yingjiesheng.com/jobdetail/154536159.html?property', 10000, 6000),
    ('人力资源专员（湖南省）', '宁波', 7250, '浙江帅康电气', "'民营', '家具/家电/玩具/礼品'", "'在校生/应届生', '本科', '人力资源管理', '数据分析', '人力资源', '能力评估', '成长计划', '学习地图'", 'https://q.yingjiesheng.com/jobdetail/152210086.html?property', 8000, 6500),
    ('数据分析岗 (MJ002396)', '佛山', 7000, '中国太平洋财产保险股份有限公司华南运营中心', "'国企', '500-1000人', '保险'", "'无需经验', '本科', '计算机', '办公软件', 'sql', '数学', '理赔', '大数据', '客户服务', 'matlab', '人工智能', '数据挖掘', '包三餐'", 'https://q.yingjiesheng.com/jobdetail/154044099.html?property', 8000, 6000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('数据分析岗', '武汉', 5000, '湖北行大道供应链管理', "'民营', '150-500人', '交通/运输/物流'", "'无需经验', '本科', '计算机', '数据分析', 'excel', 'sql', '统计', '数据整理', '数据可视化', '业务分析', 'tableau', '数据驱动', '免住宿费'", 'https://q.yingjiesheng.com/jobdetail/152919369.html?property', 6000, 4000),
    ('数据分析师助理', '合肥', 5000, '安徽鹏玖科技', "'民营', '50-150人', '电子技术/半导体/集成电路'", "'无需经验', '本科', '计算机', '数据库', '数据分析', '财务', '会计', '经济', '数学', '统计', 'etl', '数据可视化', '五险一金', '专业培训', '绩效奖金', '年终奖金', '免费住宿', '餐饮补贴'", 'https://q.yingjiesheng.com/jobdetail/153183734.html?property', 6000, 4000),
    ('人力资源专员（江苏省）', '宁波', 7250, '浙江帅康电气', "'民营', '家具/家电/玩具/礼品'", "'在校生/应届生', '本科', '人力资源管理', '数据分析', '人力资源', '能力评估', '成长计划', '学习地图'", 'https://q.yingjiesheng.com/jobdetail/152210083.html?property', 8000, 6500),
    ('数据专员', '昆明', 5000, '云南吴氏嘉美医疗美容医院集团', "'民营', '500-1000人', '医疗/护理/卫生'", "'1年', '本科', '数据统计', '社保五险', '带薪培训', '免费中晚餐'", 'https://q.yingjiesheng.com/jobdetail/126673057.html?property', 6000, 4000),
    ('数据分析高级专员', '上海', 9500, '烟台欣和企业食品', "'外资（欧美）', '1000-5000人', '快速消费品(食品、饮料、化妆品)'", "'1年及以上', '本科', '电商数据分析', '线上营销'", 'https://q.yingjiesheng.com/jobdetail/153949109.html?property', 12000, 7000);

INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
VALUES
    ('人力资源专员（安徽省）', '宁波', 7250, '浙江帅康电气', "'民营', '家具/家电/玩具/礼品'", "'在校生/应届生', '本科', '人力资源管理', '数据分析', '人力资源', '能力评估', '成长计划', '学习地图'", 'https://q.yingjiesheng.com/jobdetail/152210084.html?property', 8000, 6500),
    ('数据挖掘 国企核心岗位', '佛山', 8124, '中国太平洋财产保险股份有限公司华南运营中心', "'国企', '500-1000人', '保险'", "'无需经验', '本科', '机器人技术', '人工智能', '数据', '分析', '大数据', '数据处理', '数据挖掘', '数据分析师', '统计', '国企编制', '重点项目'", 'https://q.yingjiesheng.com/jobdetail/125456473.html?property', 9166, 7083),
    ('数据分析培训生（仓储运营方向）', '惠州', 6000, '创颖峻网络科技（深圳）', "'外资（非欧美）', '500-1000人', '互联网/电子商务'", "'无需经验', '本科', '统计学', '计算机', '数学', '大数据', '财务会计', '统计学', '五险一金', '员工旅游', '年终奖金', '定期体检', '节日福利', '带薪假期'", 'https://q.yingjiesheng.com/jobdetail/154330993.html?property', 8000, 4000),
    ('助理数据分析师专员', '深圳', 6000, '深圳世联行集团', "'已上市', '10000人以上', '房地产'", "'1年', '本科', '计算机', '数据分析', 'excel', 'sql', '数学', '统计分析', '建模', '数据采集', '数据分析处理', '数据维护'", 'https://q.yingjiesheng.com/jobdetail/151354938.html?property', 6500, 5500),
    ('人力资源专员（陕西省）', '宁波', 7250, '浙江帅康电气', "'民营', '家具/家电/玩具/礼品'", "'在校生/应届生', '本科', '人力资源管理', '数据分析', '人力资源', '能力评估', '成长计划', '学习地图'", 'https://q.yingjiesheng.com/jobdetail/152210087.html?property', 8000, 6500);

-- 继续插入更多数据...

-- 创建索引
CREATE INDEX idx_position ON job_positions(position);
CREATE INDEX idx_money ON job_positions(money);
CREATE INDEX idx_corporation ON job_positions(corporation_name);
