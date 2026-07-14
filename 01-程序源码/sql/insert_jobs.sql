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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='职位信息表';


-- 创建索引
CREATE INDEX idx_position ON job_positions(position);
CREATE INDEX idx_money ON job_positions(money);
CREATE INDEX idx_corporation ON job_positions(corporation_name);
    
    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '北京', 9000, '大唐软件技术', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''数据分析'', ''mysql'', ''大数据'', ''算法分析''', 'https://q.yingjiesheng.com/jobdetail/152000224.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗 （信息中心）', '上海', 11000, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151178199.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析和挖掘专员（上海）', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150697040.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析（2024届）', '上海', 11000, '上海城建城市运营（集团）', 
            '''国企'', ''计算机硬件''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''软件工程'', ''数据分析'', ''统计分析'', ''软件工程''', 'https://q.yingjiesheng.com/jobdetail/150896814.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT校招-数据分析师', '上海', 15000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036649.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（安阳）', '郑州', 6500, '河南中孚实业', 
            '''已上市'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''硕士'', ''数据管理'', ''用户画像'', ''用户行为建模'', ''逻辑模型'', ''分析模型'', ''政治经济学''', 'https://q.yingjiesheng.com/jobdetail/151936627.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析和挖掘专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150697031.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理（温州）', '温州', 6500, '南京冠盛汽配', 
            '''民营'', ''贸易/进出口''', '''在校生/应届生'', ''本科'', ''数据科学与大数据技术'', ''统计学'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/142737252.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '上海', 8000, '罗莱生活科技', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151306246.html?property', 9000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（广元）', '郑州', 6500, '河南中孚实业', 
            '''已上市'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''硕士'', ''数据管理'', ''用户画像'', ''用户行为建模'', ''逻辑模型'', ''分析模型'', ''政治经济学''', 'https://q.yingjiesheng.com/jobdetail/151936628.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析类（2024届校招）', '无锡', 7000, '海澜集团', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科'', ''应用统计学'', ''金融数学''', 'https://q.yingjiesheng.com/jobdetail/150616234.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析类（2024届校招）', '无锡', 7500, '海澜之家集团', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科'', ''金融数学'', ''经济统计学'', ''数据分析'', ''商品分析'', ''货品分析''', 'https://q.yingjiesheng.com/jobdetail/150652763.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('动力系统设计及数据分析专员（上海）', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150713285.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（郑州）', '郑州', 6500, '河南中孚实业', 
            '''已上市'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''硕士'', ''数据管理'', ''用户画像'', ''用户行为建模'', ''逻辑模型'', ''分析模型'', ''政治经济学''', 'https://q.yingjiesheng.com/jobdetail/151936626.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '北京', 17500, '北京海博思创科技', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150748316.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('新青年-运营类（数据分析）', '上海', 7500, '上海宝尊电子商务', 
            '''民营'', ''5000-10000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153375049.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电池大数据分析专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术''', 'https://q.yingjiesheng.com/jobdetail/150713379.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗', '内蒙古', 22500, '蒙商银行', 
            '''国企'', ''银行''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/148981735.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('动力系统设计及数据分析专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150713271.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('动力系统设计及数据分析助理（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150713262.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（郑州）', '郑州', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803906.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电池大数据分析专员（上海）', '上海', 15500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术''', 'https://q.yingjiesheng.com/jobdetail/150713325.html?property', 20000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '台州', 7500, '伟星集团', 
            '''民营'', ''机械/设备/重工''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154158995.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（昆明）', '昆明', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803903.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('动力系统设计及数据分析助理（上海）', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150713276.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '天津', 6750, '爱玛科技集团', 
            '''民营'', ''批发/零售''', '''在校生/应届生'', ''硕士'', ''统计学'', ''计算机科学与技术'', ''统计学'', ''数据报告''', 'https://q.yingjiesheng.com/jobdetail/150290604.html?property', 8000, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '台州', 8000, '浙江伟星实业发展', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154268159.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（北京）', '北京', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803899.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营数据分析和衍生业务岗助理', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''市场营销'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150693784.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '台州', 7500, '伟星集团', 
            '''民营'', ''机械/设备/重工''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154158981.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（沈阳）', '沈阳', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803904.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营数据分析和衍生业务岗专员', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''市场营销'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150694166.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析与开发', '武汉', 9791, '中钢国际工程技术', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153571947.html?property', 10416, 9166);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师（实习）', '天津', 4500, '津药达仁堂集团', 
            '''民营'', ''医疗/护理/卫生''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151344005.html?property', 4500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（广州）', '广州', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803900.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '台州', 5500, '浙江伟星新型建材', 
            '''民营'', ''建筑/建材/工程''', '''在校生/应届生'', ''本科'', ''金融学'', ''应用统计学''', 'https://q.yingjiesheng.com/jobdetail/154148496.html?property', 6500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析工程师', '上海', 19000, '宝山钢铁', 
            '''国企'', ''采掘业/冶炼''', '''在校生/应届生'', ''本科'', ''数据科学与大数据技术'', ''数学与应用数学'', ''英语'', ''大数据'', ''计算机'', ''技术改进''', 'https://q.yingjiesheng.com/jobdetail/151419535.html?property', 24000, 14000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（石家庄）', '石家庄', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803905.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '上海', 9000, '安利（中国）日用品', 
            '''外资（非欧美）'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154298583.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗（财务方向）', '杭州', 13333, '浙江省交通投资集团', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''硕士'', ''财务管理'', ''应用统计学'', ''数据分析'', ''财务''', 'https://q.yingjiesheng.com/jobdetail/150744552.html?property', 14166, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（杭州）', '杭州', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803902.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '珠海', 12499, '珠海格力电子元器件', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''统计学'', ''工商管理''', 'https://q.yingjiesheng.com/jobdetail/153435756.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源实习生（数据分析方向）', '北京', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''职能类''', 'https://q.yingjiesheng.com/jobdetail/154534937.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源实习生（数据分析方向）（北京）', '北京', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''职能类''', 'https://q.yingjiesheng.com/jobdetail/153803895.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理工程师', '盘锦', 7500, '辽宁中蓝光电科技', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150568377.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '北京', 7000, '首汽租赁', 
            '''民营'', ''生活服务''', '''在校生/应届生'', ''本科'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/154076681.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源实习生（数据分析方向）', '北京', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''职能类''', 'https://q.yingjiesheng.com/jobdetail/154535057.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生', '大连', 4500, 'FIL（大连）科技', 
            '''外资（欧美）'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''英语'', ''数据分析'', ''数据库'', ''html'', ''javascript'', ''投资策略'', ''tableau'', ''python'', ''实习津贴'', ''岗前培训'', ''租房补助'', ''公司文化活动''', 'https://q.yingjiesheng.com/jobdetail/153585125.html?property', 5000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据挖掘工程师(SH)', '上海', 22500, '联合汽车电子', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150273096.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据开发工程师（杭州）', '杭州', 16000, '上海清鹤科技', 
            '''已上市'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150925639.html?property', 20000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（2024届）(J21514)', '泰州', 9000, '扬子江药业集团', 
            '''民营'', ''10000人以上'', ''制药/生物工程''', '''在校生/应届生'', ''本科'', ''医药'', ''市场营销'', ''大数据'', ''统计分析'', ''数据管理''', 'https://q.yingjiesheng.com/jobdetail/154584945.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('应用数学', '北京', 9000, '中国中元国际工程', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''硕士'', ''数学与应用数学''', 'https://q.yingjiesheng.com/jobdetail/150624490.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据开发工程师', '上海', 16000, '上海清鹤科技', 
            '''已上市'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机'', ''spring'', ''Spark'', ''kafka'', ''mysql'', ''Scala''', 'https://q.yingjiesheng.com/jobdetail/150730050.html?property', 20000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人工智能组数据科学--014KY23-02', '湛江', 12500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''硕士'', ''海洋信息工程''', 'https://q.yingjiesheng.com/jobdetail/146657162.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据挖掘工程师（北京）', '北京', 9000, '北京神州汽车租赁', 
            '''民营'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154550246.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据应用工程师', '武汉', 22916, '中国船舶集团有限公司第七二二研究所', 
            '''国企'', ''1000-5000人'', ''通信/电信/网络设备''', '''在校生/应届生'', ''博士''', 'https://q.yingjiesheng.com/jobdetail/153982982.html?property', 25000, 20833);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人工智能组数据科学--014KY23-01', '湛江', 12500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''硕士'', ''数学与应用数学''', 'https://q.yingjiesheng.com/jobdetail/146657295.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('初级商业分析师', '北京', 20000, '北京微财科技', 
            '''民营'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''计算机'', ''sql'', ''数学'', ''数据监控''', 'https://q.yingjiesheng.com/jobdetail/147267769.html?property', 25000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据/java/python后端开发专员', '上海', 15500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''电子与计算机工程'', ''软件工程''', 'https://q.yingjiesheng.com/jobdetail/150712057.html?property', 20000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('海上风电运维数据处理算法研究--011KY23-14', '湛江', 12500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151105850.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析工程师', '广州', 10500, '国鸿氢能科技（嘉兴）', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150001223.html?property', 13000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('船舶及渔业装备研究-海上风电运维数据处理-011KY2316', '湛江', 27500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/142589068.html?property', 30000, 25000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营分析  Operational Analysis', '上海', 7500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''统计与大数据分析'', ''市场营销'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/152285020.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据算法高级工程师', '赣州', 30000, '孚能科技（镇江）', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''博士'', ''数据科学与大数据技术'', ''数学与应用数学'', ''新能源'', ''锂电'', ''材料'', ''电芯''', 'https://q.yingjiesheng.com/jobdetail/150513499.html?property', 40000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人工智能组数据科学-014KY23-03', '湛江', 22500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''博士'', ''电子与计算机工程''', 'https://q.yingjiesheng.com/jobdetail/146657281.html?property', 25000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据/java/python后端开发助理', '上海', 15500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''电子与计算机工程'', ''软件工程''', 'https://q.yingjiesheng.com/jobdetail/150712029.html?property', 20000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('非声技术研究-数据算法工程师--015KY23-04', '湛江', 12500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''硕士'', ''人工智能''', 'https://q.yingjiesheng.com/jobdetail/146657404.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 25000, '百融云创科技', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/147183376.html?property', 30000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据开发工程师（上海电信科技发展有限公司-上海）', '上海', 12000, '中国通信服务', 
            '''国企'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153428580.html?property', 16000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('医疗端营销数字化经理', '天津', 15000, '津药达仁堂集团', 
            '''民营'', ''医疗/护理/卫生''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151370394.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('开发工程师（前端/数据/JAVA ）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''软件工程'', ''计算机科学与技术''', 'https://q.yingjiesheng.com/jobdetail/150656243.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电力交易分析师', '济南', 12500, '浙江万里扬', 
            '''民营'', ''汽车零配件''', '''在校生/应届生'', ''本科'', ''统计与大数据分析'', ''电力系统自动化技术'', ''电力'', ''能源'', ''数据分析'', ''电力交易''', 'https://q.yingjiesheng.com/jobdetail/152693716.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百联全渠道-数据安全工程师', '上海', 15000, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153767527.html?property', 18000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('AI和大数据工程师', '天津', 15000, '津药达仁堂集团', 
            '''民营'', ''医疗/护理/卫生''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151370479.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电力交易分析师', '上海', 16000, '浙江万里扬', 
            '''民营'', ''汽车零配件''', '''在校生/应届生'', ''本科'', ''统计与大数据分析'', ''电力工程及自动化'', ''电力'', ''能源'', ''数据分析'', ''电力交易''', 'https://q.yingjiesheng.com/jobdetail/152693664.html?property', 18000, 14000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('ISV专员（电商策略专员）', '上海', 10000, '上海百秋新网商数字科技', 
            '''民营'', ''1000-5000人'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/153133371.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('校招职位-业务分析师', '上海', 18750, '商飞智能技术', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''需求调研'', ''需求文档'', ''售前方案'', ''uat'', ''培训材料'', ''客户需求对接'', ''低保真原型图'', ''评审''', 'https://q.yingjiesheng.com/jobdetail/152691506.html?property', 25000, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('绩效分析工程师', '武汉', 32500, '中核武汉核电运行技术', 
            '''国企'', ''学术/科研''', '''在校生/应届生'', ''博士''', 'https://q.yingjiesheng.com/jobdetail/150877986.html?property', 40000, 25000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('游戏数据分析师', '广州', 21500, '广州灵犀互动娱乐', 
            '''民营'', ''网络游戏''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/146288206.html?property', 23000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据挖掘实习生（济南）', '济南', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803911.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('收益分析（北京）', '北京', 9000, '北京神州汽车租赁', 
            '''民营'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154549934.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '宜昌', 9583, '湖北宜化集团', 
            '''国企'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科'', ''计算机'', ''oracle数据库'', ''mysql'', ''数学'', ''数据分析'', ''大数据'', ''机械'', ''人工智能''', 'https://q.yingjiesheng.com/jobdetail/153307366.html?property', 12500, 6666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('多学科轻量化一体设计分析岗专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''工程力学''', 'https://q.yingjiesheng.com/jobdetail/150695626.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（云南省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656406.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('信息安全架构工程师/ 解决方案设计师', '北京', 15000, '数据通信科学技术研究所（兴唐通信科技有限公司）', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150708535.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('算法工程师（2024届）', '上海', 11000, '上海城建城市运营（集团）', 
            '''国企'', ''计算机硬件''', '''在校生/应届生'', ''硕士'', ''城市水系统工程'', ''管理科学'', ''数据分析'', ''大数据处理'', ''管理科学工程'', ''数据支持'', ''数学建模''', 'https://q.yingjiesheng.com/jobdetail/151071681.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（四川省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656393.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据网维护（合肥）', '合肥', 3000, '中国电信安徽', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/154145595.html?property', 4000, 2000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-网络管理（上海总部）', '上海', 11500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036679.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据', '上海', 11000, '上海宝信软件', 
            '''国企'', ''计算机软件''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151419369.html?property', 13000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（江苏省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656391.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据平台架构师', '成都', 20833, '中国电子科技集团公司第十研究所', 
            '''事业单位'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151446164.html?property', 25000, 16666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('高级软件工程师', '深圳', 21500, '西部数据', 
            '''外资（欧美）'', ''5000-10000人'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/154322401.html?property', 25000, 18000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('密码算法与技术研究员', '北京', 15000, '数据通信科学技术研究所（兴唐通信科技有限公司）', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士'', ''密码算法'', ''网络安全'', ''密码学'', ''密码安全''', 'https://q.yingjiesheng.com/jobdetail/150708378.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（湖南省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656402.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营分析专员', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''市场营销'', ''车辆工程'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/151023097.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('芯火计划培训生-运营分析岗位', '上海', 9750, '长电科技管理', 
            '''民营'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''本科'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/153227853.html?property', 13000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('销售代表', '北京', 11500, '数据通信科学技术研究所（兴唐通信科技有限公司）', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150709076.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（贵州省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656407.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营分析助理', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''市场营销'', ''车辆工程'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/151022868.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务分析专员', '赣州', 8250, '孚能科技（镇江）', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''硕士'', ''统计学'', ''审计学'', ''经济'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/150514633.html?property', 11000, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（湖北省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656401.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('消防工程技术研究', '北京', 9000, '中国中元国际工程', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''硕士'', ''市政工程'', ''消防工程''', 'https://q.yingjiesheng.com/jobdetail/150624487.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '广州', 7000, '广东参之源健康科技', 
            '''民营'', ''美容/保健''', '''在校生/应届生'', ''本科'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/146932626.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务管理', '北京', 9000, '数据通信科学技术研究所（兴唐通信科技有限公司）', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150709130.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（山西省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656404.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('统计分析岗', '上海', 7000, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151178204.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（周末双休）', '广州', 14000, '广州腾劲网络科技', 
            '''民营'', ''计算机软件''', '''1年'', ''本科'', ''统计学'', ''数据分析'', ''数据支持'', ''数据挖掘'', ''sql'', ''python''', 'https://q.yingjiesheng.com/jobdetail/151012735.html?property', 18000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（浙江省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656392.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('浙江联华-数字化分析管培生', '杭州', 6000, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151334354.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（陕西省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656403.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理与分析助理', '上海', 9000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''市场营销'', ''工商管理''', 'https://q.yingjiesheng.com/jobdetail/150807212.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（辽宁省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656405.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析-智能决策', '南京', 10500, 'T3出行', 
            '''民营'', ''500-1000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''统计学'', ''sql''', 'https://q.yingjiesheng.com/jobdetail/153954123.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（河北省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656399.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-解决方案', '上海', 11500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036666.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理与分析专员', '上海', 9000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''市场营销'', ''工商管理''', 'https://q.yingjiesheng.com/jobdetail/150807214.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（广西）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656397.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（河南省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656400.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('产品运营（2024届）', '上海', 11000, '上海城建城市运营（集团）', 
            '''国企'', ''计算机硬件''', '''在校生/应届生'', ''硕士'', ''交通运输'', ''信息管理与信息系统'', ''计算机'', ''数据整理'', ''信息化'', ''数字'', ''需求分析''', 'https://q.yingjiesheng.com/jobdetail/151069704.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（安徽省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656398.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '南通', 8749, '江苏数钛数字科技', 
            '''民营'', ''计算机软件''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/147700929.html?property', 9166, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（福建省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656394.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统设计(解决方案设计)（海口）', '陵水', 12500, '中电科海洋信息技术研究院', 
            '''国企'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''硕士'', ''解决方案'', ''需求分析'', ''五险两金'', ''租房补贴'', ''节日礼包'', ''春节假期'', ''高温假''', 'https://q.yingjiesheng.com/jobdetail/152360175.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（广东省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656390.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('应用软件开发工程师', '北京', 15000, '数据通信科学技术研究所（兴唐通信科技有限公司）', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''java'', ''linux'', ''c++'', ''通信''', 'https://q.yingjiesheng.com/jobdetail/150708601.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656587.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270698.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（山东省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656395.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270690.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营经理（全国）（江西省）', '南京', 12000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''能源与动力工程'', ''数据分析'', ''运营分析''', 'https://q.yingjiesheng.com/jobdetail/150656396.html?property', 15000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270702.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('情报研究员（武汉）', '武汉', 12500, '中国船舶重工集团有限公司第七一0研究所', 
            '''事业单位'', ''机械/设备/重工''', '''在校生/应届生'', ''硕士'', ''情报学'', ''情报研究'', ''科技情报研究'', ''数据采集分析'', ''计量分析'', ''口语表达'', ''英语六级''', 'https://q.yingjiesheng.com/jobdetail/153934547.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统设计(解决方案设计)（陵水）', '陵水', 12500, '中电科海洋信息技术研究院', 
            '''国企'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''硕士'', ''解决方案'', ''需求分析'', ''五险两金'', ''租房补贴'', ''节日礼包'', ''春节假期'', ''高温假''', 'https://q.yingjiesheng.com/jobdetail/152360176.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('新青年-数字化（武汉）', '武汉', 12000, '奥托立夫（上海）管理', 
            '''外资（欧美）'', ''汽车零配件''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154461009.html?property', 14000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270696.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据开发（江杨农产）', '上海', 7000, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''本科'', ''软件技术'', ''移动应用开发'', ''html5'', ''java'', ''Axure''', 'https://q.yingjiesheng.com/jobdetail/151178171.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BI管培生', '广州', 15000, '溪木源', 
            '''民营'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151361582.html?property', 18000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270695.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据科学家苏州', '苏州', 30000, '普源精电科技', 
            '''民营'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''博士''', 'https://q.yingjiesheng.com/jobdetail/153708603.html?property', 40000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财会审计类、计算机统计类-财务共享中心', '广州', 12500, '广东省能源集团', 
            '''国企'', ''电气/电力/水利''', '''在校生/应届生'', ''硕士'', ''统计与大数据分析'', ''财务管理''', 'https://q.yingjiesheng.com/jobdetail/153827672.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统设计(解决方案设计)（北京）', '陵水', 12500, '中电科海洋信息技术研究院', 
            '''国企'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''硕士'', ''解决方案'', ''需求分析'', ''五险两金'', ''租房补贴'', ''节日礼包'', ''春节假期'', ''高温假''', 'https://q.yingjiesheng.com/jobdetail/152360174.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270692.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '南京', 10500, '前程无忧校园', 
            '''外资（非欧美）'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科'', ''数学'', ''sql''', 'https://q.yingjiesheng.com/jobdetail/154559405.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-会员运营岗', '上海', 13000, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150374495.html?property', 14000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('政策兑现统筹岗', '三亚', 18749, '三亚崖州湾科技城管理局', 
            '''政府机关'', ''政府/公共事业''', '''在校生/应届生'', ''本科'', ''法学'', ''管理科学'', ''管理学'', ''团队建设'', ''法学'', ''监督检查'', ''创业'', ''大数据'', ''信息收集'', ''政策法规''', 'https://q.yingjiesheng.com/jobdetail/154416645.html?property', 20833, 16666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270701.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-服务质量（上海总部）', '上海', 11500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036663.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-会员运营岗', '南京', 11000, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150374492.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('李宁集团宁聚星管培生-数据运营5811（北京）', '北京', 9000, '李宁(中国)体育用品', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/152063889.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270705.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '广州', 12500, '广州三七互娱科技', 
            '''民营'', ''网络游戏''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/146175536.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-会员运营岗', '杭州', 11000, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150374493.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BOM管理专员', '嘉兴', 9000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''信息工程''', 'https://q.yingjiesheng.com/jobdetail/150698807.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心）', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270687.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管培生（运营管理方向）', '西安', 9500, '陕西泰发祥实业集团', 
            '''民营'', ''建筑/建材/工程''', '''在校生/应届生'', ''硕士'', ''经济学'', ''统计学'', ''免费就餐''', 'https://q.yingjiesheng.com/jobdetail/141134949.html?property', 10000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-会员运营岗', '南京', 11000, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150374491.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BOM管理助理', '嘉兴', 9000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''信息工程''', 'https://q.yingjiesheng.com/jobdetail/150698788.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270693.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-会员运营岗', '杭州', 11000, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150374494.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-运营管理（上海总部）', '上海', 11500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036688.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270700.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('李宁集团宁聚星管培生-数据运营5811（上海）', '上海', 9000, '李宁(中国)体育用品', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/152066884.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数智化管培生-信息方向（2024届）-J11523', '上海', 12500, '申能集团商务服务', 
            '''国企'', ''政府/公共事业''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/153638641.html?property', 14000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270704.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('新青年-数字化（上海）', '上海', 12000, '奥托立夫（上海）管理', 
            '''外资（欧美）'', ''汽车零配件''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154461006.html?property', 14000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('A04.产品研发岗', '上海', 18000, '上证所信息网络', 
            '''国企'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154465797.html?property', 24000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270703.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('HR Intern (Data Support)', '上海', 3600, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153813190.html?property', 3600, 3600);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务储备岗-资金平台管理方向', '上海', 9000, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''本科'', ''大数据与财务管理'', ''大数据与会计''', 'https://q.yingjiesheng.com/jobdetail/152169130.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('算法工程师（北京）', '北京', 9000, '北京神州汽车租赁', 
            '''民营'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/154550325.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270708.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-运营研策岗', '上海', 13000, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150374511.html?property', 14000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BI开发工程师（北京）', '北京', 9000, '北京神州汽车租赁', 
            '''民营'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154550262.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270706.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生（资产管理）', '上海', 10500, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151176326.html?property', 12000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-营销管理岗', '深圳', 10500, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士'', ''市场营销'', ''业务调整'', ''销售管理体系''', 'https://q.yingjiesheng.com/jobdetail/150331796.html?property', 13000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('GET运营管理培训生（廊坊）', '廊坊', 12874, '阿克苏诺贝尔（中国）投资', 
            '''外资（欧美）'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150973099.html?property', 14333, 11416);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270691.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('生产数字化工程师', '广州', 13333, '东风本田发动机', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''本科'', ''智能制造'', ''信息工程'', ''电子信息工程'', ''计算机科学''', 'https://q.yingjiesheng.com/jobdetail/150759224.html?property', 15000, 11666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-客户关系管理岗', '北京', 9700, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374594.html?property', 11000, 8400);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270711.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-项目管理', '上海', 11500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036680.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('产品研发数字化工程师（算法方向）(SH)', '上海', 22500, '联合汽车电子', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150272998.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270688.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场类-IB业务服务部-IB业务营销/支持', '上海', 15000, '国泰君安期货', 
            '''国企'', ''金融/投资/证券''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151286337.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-营销管理岗', '北京', 11000, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士'', ''经济统计学'', ''市场营销'', ''普通话'', ''运营'', ''市场营销'', ''营销数据'', ''经济'', ''长租公寓'', ''年轻团队'', ''企业年金''', 'https://q.yingjiesheng.com/jobdetail/150334956.html?property', 13000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270694.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270697.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('总部-互联网事业部管培生（2023届/2024届）', '北京', 10500, '和谐健康保险', 
            '''民营'', ''保险''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/134088165.html?property', 12000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('信息科技-助理研究员-014KY23-14', '湛江', 12500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151106840.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270689.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商业数据分析师', '南通', 9000, '携程集团', 
            '''民营'', ''10000人以上'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''统计学'', ''英语'', ''计算机'', ''mysql'', ''oracle'', ''数据库'', ''数据分析'', ''sql'', ''数学'', ''大数据'', ''hive'', ''数据支持'', ''补充医疗保险'', ''员工旅游'', ''绩效奖金'', ''定期体检'', ''带薪年假'', ''年轻团队模式''', 'https://q.yingjiesheng.com/jobdetail/154072914.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('海南省海洋立体观测与信息重点实验室-工程技术人员A类', '三亚', 12500, '中国海洋大学三亚海洋研究院', 
            '''事业单位'', ''教育/培训/院校''', '''在校生/应届生'', ''硕士'', ''海洋信息工程'', ''生物科学'', ''科研'', ''海洋环境'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/154139621.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据挖掘岗（24届校招）', '北京', 14000, '卓望信息技术（北京）', 
            '''外资（非欧美）'', ''1000-5000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''统计学'', ''mysql'', ''matlab''', 'https://q.yingjiesheng.com/jobdetail/151317268.html?property', 17000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270707.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('工艺软件及系统仿真研发工程师', '武汉', 20500, '中核武汉核电运行技术', 
            '''国企'', ''学术/科研''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150877971.html?property', 25000, 16000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('海南省海洋立体观测与信息重点实验室-工程技术人员B类', '三亚', 12500, '中国海洋大学三亚海洋研究院', 
            '''事业单位'', ''教育/培训/院校''', '''在校生/应届生'', ''硕士'', ''海洋信息工程'', ''生物科学'', ''科研'', ''海洋环境'', ''大数据'', ''数据分析'', ''计算机'', ''环境''', 'https://q.yingjiesheng.com/jobdetail/154139672.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT类-后端开发（C++/java）', '上海', 15000, '国泰君安期货', 
            '''国企'', ''金融/投资/证券''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151286320.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270710.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('2024届星乘管培生（数据）', '杭州', 11250, '中国平安财产保险股份有限公司浙江分', 
            '''已上市'', ''1000-5000人'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数据分析'', ''统计'', ''大数据'', ''经营分析'', ''数据'', ''风险模型'', ''定价模型'', ''风险策略'', ''客群画像''', 'https://q.yingjiesheng.com/jobdetail/152694783.html?property', 12500, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析员（应届生也可）', '上海', 11500, '上海治通汽车部件', 
            '''民营'', ''150-500人'', ''汽车''', '''在校生/应届生'', ''本科'', ''数据分析'', ''excel'', ''sql'', ''统计'', ''python''', 'https://q.yingjiesheng.com/jobdetail/147545248.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('研究岗', '上海', 22916, '中证指数', 
            '''国企'', ''金融/投资/证券''', '''在校生/应届生'', ''硕士'', ''金融'', ''经济'', ''cpa'', ''会计'', ''数据分析'', ''matlab'', ''python'', ''数理统计''', 'https://q.yingjiesheng.com/jobdetail/148994819.html?property', 25000, 20833);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154270709.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('软件开发工程师（苏州）', '苏州', 12000, '英诺赛科（苏州）半导体', 
            '''外资（欧美）'', ''500-1000人'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''本科'', ''计算机应用技术'', ''软件工程技术''', 'https://q.yingjiesheng.com/jobdetail/142056636.html?property', 16000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-安全管理（上海总部）', '上海', 11500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036653.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据科学家（兰州）', '兰州', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''数据科学家''', 'https://q.yingjiesheng.com/jobdetail/153803908.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师（多模态中心）', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''无需经验'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''java'', ''c++'', ''hadoop'', ''软件工程'', ''设计模式'', ''数据结构'', ''大数据'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/153995187.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流规划助理', '上海', 9000, '上海晨光科力普办公用品', 
            '''民营'', ''办公用品及设备''', '''在校生/应届生'', ''本科'', ''数据分析'', ''excel'', ''工程管理'', ''项目实施'', ''cad制图''', 'https://q.yingjiesheng.com/jobdetail/150496453.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239809.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('智慧物流工程师', '广州', 13333, '东风本田发动机', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''本科'', ''机械设计制造及其自动化'', ''电气工程与智能控制'', ''能源管理'', ''工程管理''', 'https://q.yingjiesheng.com/jobdetail/150779882.html?property', 15000, 11666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('软件工程师（上海）', '上海', 17000, '应用材料（中国）', 
            '''外资（欧美）'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153509402.html?property', 19000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('储备人才-投资分析', '上海', 8333, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151640083.html?property', 10000, 6666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239808.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('船舶及渔业装备研究-海上风电智能运维-011KY2314', '湛江', 12500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/142588992.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗（长春万象城）', '长春', 9000, '华润置地（长春）', 
            '''已上市'', ''物业管理/商业中心''', '''在校生/应届生'', ''本科'', ''经济学'', ''统计学'', ''商业数据分析'', ''运营数据分析''', 'https://q.yingjiesheng.com/jobdetail/147546089.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239800.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统功能测试专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150801446.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('交通数据分析工程师（应届生直聘）', '上海', 15416, '上海电科智能系统', 
            '''国企'', ''500-1000人'', ''多元化业务集团公司''', '''在校生/应届生'', ''本科'', ''交通工程'', ''交通'', ''数据分析'', ''国有企业''', 'https://q.yingjiesheng.com/jobdetail/135744802.html?property', 18333, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('资产管理（北京）', '北京', 9000, '北京神州汽车租赁', 
            '''民营'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154549801.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239791.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统功能测试专员（上海）', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150801453.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('软件开发工程师（珠海）', '珠海', 12000, '英诺赛科（苏州）半导体', 
            '''外资（欧美）'', ''500-1000人'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''本科'', ''计算机应用技术'', ''软件工程技术''', 'https://q.yingjiesheng.com/jobdetail/142056686.html?property', 16000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('信号处理工程师（青岛）', '青岛', 22500, '中国电子科技集团公司第二十二研究所青岛分所', 
            '''事业单位'', ''500-1000人'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''硕士'', ''电子信息科学与技术'', ''电磁场与无线技术'', ''电子'', ''通信'', ''事业编''', 'https://q.yingjiesheng.com/jobdetail/151111864.html?property', 25000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239810.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务管培生（分销方向-广州）', '广州', 9500, '上海建发致新医疗科技集团', 
            '''国企'', ''1000-5000人'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''基础医学'', ''生物医学'', ''业务拓展'', ''运营'', ''客户信息调查'', ''数据分析'', ''用户审核'', ''流通服务平台''', 'https://q.yingjiesheng.com/jobdetail/151758609.html?property', 11000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('智慧采购经理（天津）', '天津', 10000, '华海智汇技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''工程管理'', ''物联网工程'', ''数据分析'', ''工程管理'', ''英语'', ''电子'', ''采购'', ''合同签署'', ''自动化'', ''谈判'', ''中长期激励'', ''津贴补贴''', 'https://q.yingjiesheng.com/jobdetail/153574847.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百匠新人-财务管理岗', '广州', 12500, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士'', ''会计学'', ''财务管理''', 'https://q.yingjiesheng.com/jobdetail/150354313.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239806.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('新青年-开发类（运维）', '合肥', 9000, '上海宝尊电子商务', 
            '''民营'', ''5000-10000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153375080.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('船舶及渔业装备研究-海上风电外场测试--011KY23-13', '湛江', 12500, '南方海洋科学与工程广东省实验室（湛江）', 
            '''事业单位'', ''学术/科研''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/142589030.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统工程师（超声）（无锡）', '深圳', 25000, '深圳市理邦精密仪器', 
            '''已上市'', ''医疗设备/器械''', '''在校生/应届生'', ''硕士'', ''生物医学工程'', ''通信工程'', ''matlab'', ''c++'', ''编程语言'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/151022899.html?property', 30000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239812.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗（上海）', '上海', 14000, '天翼电子商务', 
            '''国企'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/154072016.html?property', 16000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('算法工程师', '南京', 13000, '南京天溯自动化控制系统', 
            '''合资'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''软件工程'', ''智能科学与技术'', ''深度学习'', ''机器学习''', 'https://q.yingjiesheng.com/jobdetail/150656262.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大气项目咨询工程师', '上海', 10500, '上海建科集团', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''硕士'', ''环境科学'', ''环境工程''', 'https://q.yingjiesheng.com/jobdetail/150237591.html?property', 13000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239796.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('信号处理工程师（新乡）', '青岛', 22500, '中国电子科技集团公司第二十二研究所青岛分所', 
            '''事业单位'', ''500-1000人'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''硕士'', ''电子信息科学与技术'', ''电磁场与无线技术'', ''电子'', ''通信'', ''事业编''', 'https://q.yingjiesheng.com/jobdetail/151111865.html?property', 25000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '北京', 10500, '阳光雨露信息技术服务（北京）', 
            '''合资'', ''1000-5000人'', ''计算机服务(系统、数据服务、维修)''', '''无需经验'', ''本科'', ''数据库'', ''sql'', ''归档'', ''office软件'', ''bi'', ''数据校验'', ''数据处理'', ''长期发展规划'', ''函数'', ''五险一金'', ''补充医疗保险'', ''专业培训'', ''弹性工作'', ''定期体检'', ''餐饮补贴'', ''通讯补贴'', ''免费班车'', ''绩效奖金''', 'https://q.yingjiesheng.com/jobdetail/154554730.html?property', 12000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数智化管培生-人力资源方向（2024届）-J11522', '上海', 12500, '申能集团商务服务', 
            '''国企'', ''政府/公共事业''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/153638640.html?property', 14000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273071.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生（财务管理）', '上海', 10500, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151176331.html?property', 12000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员（浙江省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''数学与应用数学'', ''经济统计学'', ''计算机'', ''excel'', ''vlookup'', ''数学'', ''统计'', ''能力评估'', ''数据透视表'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152209965.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('内贸业务管培生（唐山）', '杭州', 13500, '浙江物产道富', 
            '''国企'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''经济学'', ''金融学'', ''客户开发维护'', ''数据整理'', ''期货'', ''大宗商品行情'', ''八险二金''', 'https://q.yingjiesheng.com/jobdetail/151137387.html?property', 15000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273083.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('目标特性仿真（地点 武汉 ）', '武汉', 18500, '中国船舶重工集团有限公司第七一0研究所', 
            '''事业单位'', ''机械/设备/重工''', '''在校生/应届生'', ''硕士'', ''数据分析'', ''项目文档编制'', ''c++'', ''matlab'', ''建模''', 'https://q.yingjiesheng.com/jobdetail/153469774.html?property', 22000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员（杭州）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''数学与应用数学'', ''经济统计学'', ''计算机'', ''excel'', ''vlookup'', ''数学'', ''统计'', ''能力评估'', ''数据透视表'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152209966.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239795.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('测试工程师', '上海', 14000, '上海司南卫星导航技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''导航工程'', ''测绘工程'', ''普通话''', 'https://q.yingjiesheng.com/jobdetail/150762986.html?property', 18000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员（江苏省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''数学与应用数学'', ''经济统计学'', ''计算机'', ''excel'', ''vlookup'', ''数学'', ''统计'', ''能力评估'', ''数据透视表'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152209968.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('期货助理研究员', '上海', 10500, '永卓控股', 
            '''民营'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''期货'', ''行业分析'', ''金融'', ''行业研究'', ''数据库'', ''黑色金属'', ''大宗商品'', ''化工''', 'https://q.yingjiesheng.com/jobdetail/143062355.html?property', 12000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273085.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场营销专员', '武汉', 12500, '中国十五冶金建设集团', 
            '''国企'', ''采掘业/冶炼''', '''在校生/应届生'', ''本科'', ''土木工程'', ''工程造价'', ''市场开发'', ''市场营销'', ''客户资源'', ''沟通回访'', ''客户对接'', ''信息收集分析'', ''科研激励'', ''免费食宿'', ''国家高新企业'', ''科研成果激励''', 'https://q.yingjiesheng.com/jobdetail/150777518.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员（杭州）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''成长计划'', ''能力评估''', 'https://q.yingjiesheng.com/jobdetail/152209952.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273069.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('定量研究员', '北京', 10500, '益普索（中国）咨询', 
            '''外资（欧美）'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科'', ''市场调研'', ''定量研究'', ''问卷设计'', ''数据分析'', ''社会学'', ''统计学'', ''药学'', ''市场营销'', ''数学'', ''公共卫生''', 'https://q.yingjiesheng.com/jobdetail/153500251.html?property', 11000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员（宁波）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''数学与应用数学'', ''经济统计学'', ''计算机'', ''excel'', ''vlookup'', ''数学'', ''统计'', ''能力评估'', ''数据透视表'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152209967.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('新产品工艺开发（WH）', '芜湖', 15000, '联合汽车电子', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150273106.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273079.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统功能测试助理（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150801433.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员（浙江省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''成长计划'', ''能力评估''', 'https://q.yingjiesheng.com/jobdetail/152209951.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273062.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商投公司-投资研究助理', '上海', 10000, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151952522.html?property', 11000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数字生命与智能医学研究中心-生物医药项目研究助理', '嘉兴', 24999, '南湖实验室', 
            '''事业单位'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''生物信息学'', ''药理学'', ''分析化学'', ''数据统计'', ''有机化学'', ''免疫学'', ''人工智能'', ''神经科学'', ''微生物学''', 'https://q.yingjiesheng.com/jobdetail/150106695.html?property', 33333, 16666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('驱动控制专员', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''电气工程及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150711707.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273080.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('研究类（实习）', '上海', 2500, '中证指数', 
            '''国企'', ''金融/投资/证券''', '''在校生/应届生'', ''硕士'', ''金融'', ''统计'', ''经济''', 'https://q.yingjiesheng.com/jobdetail/143933590.html?property', 3200, 1800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生(J13413)', '北京', 4500, '易车', 
            '''外资（欧美）'', ''1000-5000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''5天/周·3个月'', ''数据分析'', ''excel'', ''sql'', ''数学'', ''统计'', ''信息'', ''数据提取'', ''分析需求'', ''做五休二'', ''带薪年假''', 'https://q.yingjiesheng.com/jobdetail/154573936.html?property', 4500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273063.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商投公司-基金发展助理', '上海', 10000, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151952565.html?property', 11000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BMS系统开发工程师(SH)', '上海', 22500, '联合汽车电子', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150272972.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('智慧采购经理（深圳）', '深圳', 10000, '华海智汇技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''工程管理'', ''物联网工程'', ''数据分析'', ''工程管理'', ''英语'', ''电子'', ''采购'', ''合同签署'', ''自动化'', ''谈判'', ''中长期激励'', ''津贴补贴''', 'https://q.yingjiesheng.com/jobdetail/153574848.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273076.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('整车性能测试专员（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化'', ''性能测试''', 'https://q.yingjiesheng.com/jobdetail/150807467.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据算法工程师', '成都', 17500, '中国电子科技集团公司第十研究所', 
            '''事业单位'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士'', ''计算机'', ''电子'', ''通信'', ''时序分析'', ''测试文档'', ''vhdl'', ''modelsim'', ''代码审查'', ''高温假'', ''单身公寓'', ''午餐津贴'', ''分红权'', ''住房补贴'', ''安居辅助计划'', ''防暑降温费''', 'https://q.yingjiesheng.com/jobdetail/150404934.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数智化管培生-财务方向（2024届）-J11521', '上海', 12500, '申能集团商务服务', 
            '''国企'', ''政府/公共事业''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/153638639.html?property', 14000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273067.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('营销业务岗', '上海', 11000, '上海浦东威立雅自来水', 
            '''国企'', ''电气/电力/水利''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154214423.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员（宁波）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''成长计划'', ''能力评估''', 'https://q.yingjiesheng.com/jobdetail/152209953.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('智能算法设计师', '上海', 20000, '中国航空无线电电子研究所', 
            '''事业单位'', ''政府/公共事业''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150504711.html?property', 25000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239793.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务管培生（分销方向-北京）', '北京', 9500, '上海建发致新医疗科技集团', 
            '''国企'', ''1000-5000人'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''基础医学'', ''生物医学'', ''运营'', ''业务拓展'', ''数据分析'', ''医疗器械'', ''流通服务平台'', ''客户信息调查'', ''六险一金''', 'https://q.yingjiesheng.com/jobdetail/151166877.html?property', 11000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT培训生（数据产品设计）', '上海', 9000, '宝武共享服务', 
            '''国企'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''数据科学与大数据技术''', 'https://q.yingjiesheng.com/jobdetail/151419379.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('百联股份-数字化运营管培生', '上海', 10000, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150535880.html?property', 13000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239801.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电商CRM专员', '上海', 10000, '上海百秋新网商数字科技', 
            '''民营'', ''1000-5000人'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/153133373.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('AI算法工程师', '深圳', 10000, '协创数据技术', 
            '''已上市'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''硕士'', ''应用统计学'', ''计算机科学与技术'', ''普通话'', ''英语'', ''计算机'', ''数学'', ''统计分析'', ''数据分析'', ''算法'', ''测试''', 'https://q.yingjiesheng.com/jobdetail/151420867.html?property', 11000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管培生', '南京', 11000, '亿嘉和科技', 
            '''已上市'', ''电气/电力/水利''', '''在校生/应届生'', ''硕士'', ''办公软件'', ''供应链'', ''项目管理'', ''中文'', ''人力资源'', ''业务分析'', ''写作'', ''经济管理''', 'https://q.yingjiesheng.com/jobdetail/150392808.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239813.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('GET运营管理培训生 （天津）', '天津', 12874, '阿克苏诺贝尔（中国）投资', 
            '''外资（欧美）'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151115041.html?property', 14333, 11416);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '无锡', 10500, '江苏信用行科技', 
            '''民营'', ''50-150人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''金融学类'', ''冶金工程'', ''金融'', ''运营'', ''业务推广'', ''冶金'', ''材料'', ''数学''', 'https://q.yingjiesheng.com/jobdetail/149125746.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('软件测试工程师', '西安', 11500, '电信科学技术第十研究所', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''软件工程'', ''oracle'', ''数据库'', ''linux'', ''kafka'', ''sql'', ''大数据'', ''计算机网络'', ''企业年金''', 'https://q.yingjiesheng.com/jobdetail/150707586.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239804.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('设备软件开发工程师（WH）', '芜湖', 15000, '联合汽车电子', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150273091.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理', '重庆', 5000, '重庆百序通科技', 
            '''民营'', ''互联网/电子商务''', '''在校生/应届生'', ''大专'', ''经济统计学'', ''数学类'', ''excel'', ''python'', ''数据库结构'', ''数据统计'', ''维度分析''', 'https://q.yingjiesheng.com/jobdetail/150972528.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239802.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析-平台治理', '南京', 10500, 'T3出行', 
            '''民营'', ''500-1000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''sql''', 'https://q.yingjiesheng.com/jobdetail/153954434.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java开发工程师（北京）', '北京', 9000, '北京神州汽车租赁', 
            '''民营'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154550283.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗(J10196)', '广州', 9500, '广汽能源科技', 
            '''国企'', ''150-500人'', ''新能源''', '''在校生/应届生'', ''本科'', ''数据分析'', ''国企平台'', ''世界五百强'', ''五险一金'', ''加班补贴'', ''补充医疗保险'', ''交通补贴'', ''年终奖金'', ''定期体检'', ''公司食堂'', ''员工班车''', 'https://q.yingjiesheng.com/jobdetail/153935711.html?property', 11000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239794.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('系统功能测试助理（上海）', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''车辆工程'', ''机械设计制造及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150801445.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '湖州', 8000, '上海欧泛实业', 
            '''民营'', ''少于50人'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''数据科学与大数据技术'', ''英语'', ''数据分析'', ''电商数据分析'', ''数据分析模型'', ''计算机科学'', ''统计学'', ''数据挖掘'', ''python'', ''ai'', ''sql'', ''编程'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/154342005.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '杭州', 8000, '奕同实业（上海）', 
            '''民营'', ''150-500人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''数据科学与大数据技术'', ''计算机科学与技术'', ''英语'', ''数据分析'', ''电商数据分析'', ''数据分析模型'', ''计算机科学'', ''统计学'', ''python'', ''ai'', ''sql'', ''编程'', ''跨境电商'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/154344455.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239811.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据产品运营', '杭州', 12916, '浙江省交通投资集团', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''硕士'', ''大数据与财务管理''', 'https://q.yingjiesheng.com/jobdetail/150728448.html?property', 14166, 11666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('现场质量专员', '安庆', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''机械设计制造及其自动化'', ''电气工程及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150708073.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273082.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('产品研究专员', '珠海', 12000, '丽珠医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''硕士'', ''药学'', ''基础医学'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/142291184.html?property', 16000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('研发测试工程师', '上海', 10000, '上海司南卫星导航技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''计算机应用技术'', ''测绘工程'', ''产品测试'', ''测试用例'', ''测试报告'', ''产品说明书'', ''测试方案'', ''GAMIT/TEQC/R''', 'https://q.yingjiesheng.com/jobdetail/150910354.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('GET运营管理培训生（上海）- 物流供应链', '上海', 12874, '阿克苏诺贝尔（中国）投资', 
            '''外资（欧美）'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151443374.html?property', 14333, 11416);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273070.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('驱动控制助理', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''车辆工程'', ''电气工程及其自动化''', 'https://q.yingjiesheng.com/jobdetail/150711697.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('营销管理培训生（数字化运营）', '南京', 14166, '长安马自达汽车', 
            '''国企'', ''汽车''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150670617.html?property', 16666, 11666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-网络管理（广西南宁）', '南宁', 6000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036675.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273058.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理专员（南宁）', '南宁', 9000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''金融管理''', 'https://q.yingjiesheng.com/jobdetail/150807012.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电商商品专员', '上海', 10000, '上海百秋新网商数字科技', 
            '''民营'', ''1000-5000人'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/153133375.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273066.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务核算', '杭州', 13500, '浙江物产道富', 
            '''国企'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''会计学'', ''财务管理'', ''英语'', ''会计核算'', ''财务'', ''八险二金''', 'https://q.yingjiesheng.com/jobdetail/151166349.html?property', 15000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-网络管理（江苏南京）', '南京', 7500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036676.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 8500, '上海蔓楼兰企业发展', 
            '''民营'', ''150-500人'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科'', ''分析报表'', ''对比分析'', ''销售数据统计'', ''订单数据分析'', ''函数'', ''免费午餐''', 'https://q.yingjiesheng.com/jobdetail/146355828.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273061.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析培训生（仓储运营方向）', '惠州', 6500, '前程无忧校园', 
            '''外资（非欧美）'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154479776.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('增程系统标定开发专员', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''电气工程与智能控制'', ''汽车服务工程''', 'https://q.yingjiesheng.com/jobdetail/150702395.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '杭州', 8000, '杭州技数科技', 
            '''民营'', ''150-500人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''数据科学与大数据技术'', ''英语'', ''数据分析'', ''电商数据分析'', ''数据分析模型'', ''计算机科学'', ''统计学'', ''python'', ''ai'', ''sql'', ''编程'', ''跨境电商'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/154344434.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239798.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-运营研策岗', '呼和浩特', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150409125.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('整车性能测试助理（桐乡）', '嘉兴', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''车辆工程'', ''机械设计制造及其自动化'', ''性能测试''', 'https://q.yingjiesheng.com/jobdetail/142251016.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239790.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-运营研策岗', '南通', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374674.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-运营管理（广西南宁）', '南宁', 6000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036684.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('整车性能测试专员（上海）', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''机械设计制造及其自动化'', ''性能测试''', 'https://q.yingjiesheng.com/jobdetail/150807468.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273081.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-运营研策岗', '泰州', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374673.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据和算法工程师（实习）', '天津', 4500, '津药达仁堂集团', 
            '''民营'', ''医疗/护理/卫生''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151343891.html?property', 4500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT信息类（2024届校招）', '无锡', 7500, '海澜之家集团', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''软件工程'', ''计算机'', ''软件开发'', ''大数据分析'', ''架构师''', 'https://q.yingjiesheng.com/jobdetail/150652608.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273059.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗（上海）', '上海', 19500, '天翼电子商务', 
            '''国企'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150982204.html?property', 23000, 16000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗（2024届校招）', '东莞', 11500, '中国人民财产保险股份有限公司东莞市分', 
            '''国企'', ''500-1000人'', ''保险''', '''在校生/应届生'', ''本科'', ''数据分析'', ''保险产品'', ''六险二金''', 'https://q.yingjiesheng.com/jobdetail/153027578.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析类（2024届校招）', '无锡', 7500, '海澜之家集团', 
            '''已上市'', ''10000人以上'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科'', ''数据分析'', ''商品分析'', ''货品分析'', ''数学应用'', ''金融学'', ''经济统计学''', 'https://q.yingjiesheng.com/jobdetail/150639662.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273077.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-运营管理（湖北武汉）', '武汉', 7500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036685.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析-司机策略', '南京', 10500, 'T3出行', 
            '''民营'', ''500-1000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''sql''', 'https://q.yingjiesheng.com/jobdetail/153954390.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '杭州', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374541.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273068.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-运营管理（北京）', '北京', 9000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036681.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '杭州', 12000, '杭州傲润科技', 
            '''民营'', ''50-150人'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''计算机'', ''数据分析'', ''金融'', ''c++'', ''经济'', ''统计'', ''matlab'', ''数据挖掘'', ''人工智能'', ''财务会计''', 'https://q.yingjiesheng.com/jobdetail/154203036.html?property', 16000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '杭州', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374555.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239799.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-运营管理（内蒙呼和浩特）', '呼和浩特', 6000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036686.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('售后备件专员', '赣州', 8250, '孚能科技（镇江）', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科'', ''统计学'', ''审计学'', ''经济'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/150514668.html?property', 11000, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '沈阳', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374565.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239792.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('储备人才-运营管理', '上海', 8333, '光明食品（集团）', 
            '''国企'', ''农/林/牧/渔''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151176301.html?property', 10000, 6666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-服务质量（内蒙呼和浩特）', '呼和浩特', 6000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036662.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '西安', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374554.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273078.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据运营专员(J12642)', '杭州', 12500, '三生制药集团', 
            '''已上市'', ''1000-5000人'', ''制药/生物工程''', '''在校生/应届生'', ''本科'', ''计算机'', ''excel'', ''sql'', ''数学''', 'https://q.yingjiesheng.com/jobdetail/153712614.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-运营管理（山西晋中）', '晋中', 6000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036687.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '南昌', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374543.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273074.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理助理（南宁）', '南宁', 9000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''金融管理'', ''金融科技应用''', 'https://q.yingjiesheng.com/jobdetail/150708876.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数字园区管理（自动化方向）', '上海', 12499, '上海临港经济发展（集团）', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''硕士'', ''自动化'', ''软件工程'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/151023389.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '成都', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374553.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273084.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('客户满意度专员', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''市场营销'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150694383.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数字园区管理', '上海', 12499, '上海临港经济发展（集团）', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''硕士'', ''自动化'', ''计算机科学与技术''', 'https://q.yingjiesheng.com/jobdetail/151323178.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '合肥', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374568.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239803.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理助理', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''会计学'', ''财务管理'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/150806683.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-服务质量（广西南宁）', '南宁', 6000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036660.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '海口', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374556.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273072.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理岗  Operations Management Post', '上海', 7500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''财务管理'', ''会计学'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/152288599.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 12000, '中软芯科（广州）软件', 
            '''民营'', ''50-150人'', ''计算机软件''', '''无需经验'', ''本科'', ''数据分析'', ''运营报表'', ''数据提供'', ''业务数据库'', ''提供食宿''', 'https://q.yingjiesheng.com/jobdetail/150828710.html?property', 14000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '厦门', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374546.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154273073.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IOT工程师（BI）（2024届应届生）', '上海', 7499, '大金空调(上海)', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''计算机科学与技术''', 'https://q.yingjiesheng.com/jobdetail/151544298.html?property', 8333, 6666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('互联网风控策略岗', '杭州', 13333, '浙江省交通投资集团', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''硕士'', ''应用统计学'', ''经济学'', ''数据分析'', ''特征挖掘''', 'https://q.yingjiesheng.com/jobdetail/150744545.html?property', 14166, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '武汉', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374547.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239807.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '北京', 8000, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''普通话'', ''数据支持'', ''数据模型'', ''提取数据'', ''业务数据报表'', ''数据分析报告''', 'https://q.yingjiesheng.com/jobdetail/153089890.html?property', 9000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('销售数据分析-天津', '天津', 4500, '大成食品（亚洲）', 
            '''外资（非欧美）'', ''10000人以上'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科'', ''数据分析'', ''提供食宿''', 'https://q.yingjiesheng.com/jobdetail/151792973.html?property', 5000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '天津', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374559.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239805.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '大连', 11000, '中资宏德资本管理有限公司大连分', 
            '''民营'', ''少于50人'', ''金融/投资/证券''', '''在校生/应届生'', ''硕士'', ''压力测试'', ''机器学习'', ''数据入库'', ''蒙特卡洛模拟'', ''敏感性分析'', ''法定假日'', ''十三薪''', 'https://q.yingjiesheng.com/jobdetail/151532522.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理专员', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''会计学'', ''财务管理'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/150806676.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '东莞', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374549.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师(广义中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/154239797.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-服务质量（湖北武汉）', '武汉', 7500, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036661.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物贸股份-业务主管', '上海', 7500, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150536448.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '武汉', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374552.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据研发工程师（广义中心）', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''1年'', ''硕士'', ''计算机科学与技术'', ''电子科学与技术'', ''大数据'', ''大数据研发'', ''科研'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/153991092.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-运营管理（云南昆明）', '昆明', 6000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036689.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生-中卫（经营分析）', '中卫', 5000, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数据分析'', ''excel'', ''财务'', ''金融'', ''编程'', ''经济'', ''统计'', ''经营管理'', ''经营分析'', ''优化方案''', 'https://q.yingjiesheng.com/jobdetail/154535815.html?property', 5500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '南京', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374558.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Java研发工程师(多模态中心)', '郑州', 17500, '嵩山实验室', 
            '''非营利组织'', ''政府/公共事业''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术'', ''电子信息科学与技术'', ''springcloud'', ''springboot'', ''mysql'', ''oracle'', ''数据分析'', ''计算机'', ''电子类'', ''节日慰问''', 'https://q.yingjiesheng.com/jobdetail/153995274.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('管理培训生-服务质量（北京）', '北京', 9000, '上海中通吉网络技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151036659.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '北京', 8000, '亚信科技（中国）', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''1年'', ''本科'', ''数据统计分析'', ''数据分析软件'', ''销售预测数据''', 'https://q.yingjiesheng.com/jobdetail/154551774.html?property', 9000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '南京', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374569.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析-用户策略', '南京', 10500, 'T3出行', 
            '''民营'', ''500-1000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''sql''', 'https://q.yingjiesheng.com/jobdetail/153954362.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 7000, '上海联和金融信息服务', 
            '''国企'', ''150-500人'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科'', ''数据'', ''分析'', ''财务'', ''审计'', ''定期聚餐''', 'https://q.yingjiesheng.com/jobdetail/137687369.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('职能管培生', '深圳', 7950, '深圳市中燃科技', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153941800.html?property', 8000, 7900);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '温州', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374548.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '黄石', 12500, '东莞市欧纳光电科技', 
            '''民营'', ''计算机软件''', '''1年及以上'', ''本科'', ''java'', ''mysql'', ''数据库'', ''数据分析'', ''sql'', ''大数据'', ''hadoop'', ''etl'', ''建模'', ''hive'', ''五险一金''', 'https://q.yingjiesheng.com/jobdetail/154567758.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '西安', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/151571514.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('中国学生计划-环球银行业务部（北京）', '北京', 3000, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/141485901.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '贵阳', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374561.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商务管理专员', '苏州', 7000, '沃太能源', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/143659216.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '贵阳', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/151571534.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管理专员（哈尔滨）', '哈尔滨', 4750, '许昌智能继电器', 
            '''民营'', ''电气/电力/水利''', '''在校生/应届生'', ''本科'', ''市场营销'', ''市场管理'', ''市场专员'', ''市场''', 'https://q.yingjiesheng.com/jobdetail/138809377.html?property', 6000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '兰州', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374550.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('通信算法工程师', '西安', 7500, '国家无线电频谱管理研究所', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士'', ''通信工程'', ''数学与应用数学'', ''数据分析'', ''建模'', ''算法'', ''通信''', 'https://q.yingjiesheng.com/jobdetail/150612450.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '太原', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/151571533.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '温州', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374566.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('客户满意度助理', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''市场营销'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150694016.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '成都', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/151571524.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('研发工程师', '哈尔滨', 8500, '哈尔滨电气集团', 
            '''国企'', ''电气/电力/水利''', '''在校生/应届生'', ''硕士'', ''计算机科学与技术''', 'https://q.yingjiesheng.com/jobdetail/150902955.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '宁波', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374551.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('中国学生计划-环球银行业务部（上海）', '上海', 3000, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/141485903.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '洛阳', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/151571532.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('应用系统管理', '上海', 12499, '上海临港经济发展（集团）', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''本科'', ''计算机科学与技术'', ''软件工程'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/151023392.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '长春', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374563.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('订单专员', '赣州', 8250, '孚能科技（镇江）', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科'', ''国际经济与贸易'', ''国际贸易'', ''统计学'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/150514613.html?property', 11000, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '青岛', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/152688796.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管理专员（长沙）', '长沙', 4750, '许昌智能继电器', 
            '''民营'', ''电气/电力/水利''', '''在校生/应届生'', ''本科'', ''市场营销'', ''市场管理'', ''市场专员'', ''市场''', 'https://q.yingjiesheng.com/jobdetail/138809368.html?property', 6000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '泰州', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374542.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '厦门', 8500, '福建安飞电子', 
            '''民营'', ''电子技术/半导体/集成电路''', '''无需经验'', ''大专'', ''需求分析'', ''office'', ''数据支持'', ''时间管理'', ''数据库软件'', ''运营决策'', ''运营数据模型'', ''五险一金'', ''补充医疗保险'', ''年终奖金'', ''绩效奖金''', 'https://q.yingjiesheng.com/jobdetail/152837109.html?property', 9000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '昆明', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/152688809.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '扬州', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374564.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 7500, '商水县创鑫商贸', 
            '''民营'', ''少于50人'', ''餐饮业''', '''无需经验'', ''本科'', ''医学相关行业''', 'https://q.yingjiesheng.com/jobdetail/154581703.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '厦门', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/152688841.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商业分析师', '深圳', 18500, '深圳市雨禾伟业实业', 
            '''民营'', ''1000-5000人'', ''家具/家电/玩具/礼品''', '''无需经验'', ''本科'', ''传播学'', ''经济学'', ''英语'', ''excel'', ''sql'', ''power'', ''bi'', ''python'', ''5天8小时'', ''包中晚餐'', ''五险一金'', ''年终奖金'', ''定期体检'', ''七大社团'', ''24小时健身房''', 'https://q.yingjiesheng.com/jobdetail/154568095.html?property', 22000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '无锡', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374544.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管理专员（大连）', '大连', 4750, '许昌智能继电器', 
            '''民营'', ''电气/电力/水利''', '''在校生/应届生'', ''本科'', ''市场营销'', ''市场管理'', ''市场专员'', ''市场''', 'https://q.yingjiesheng.com/jobdetail/138809364.html?property', 6000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '福州', 11000, '陕西腾运信息科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数学'', ''理工'', ''分析报告'', ''算法'', ''数据支持'', ''数据模型'', ''数据敏感度'', ''分析软件'', ''产品沟通''', 'https://q.yingjiesheng.com/jobdetail/152688822.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 10100, '北京迈捷映博科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''补充商业保险'', ''证券休市假'', ''节日礼物'', ''过节礼金'', ''免费食堂''', 'https://q.yingjiesheng.com/jobdetail/149459170.html?property', 13000, 7200);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '呼和浩特', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374560.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管理专员（淄博）', '淄博', 4750, '许昌智能继电器', 
            '''民营'', ''电气/电力/水利''', '''在校生/应届生'', ''本科'', ''市场营销'', ''市场管理'', ''市场专员'', ''市场''', 'https://q.yingjiesheng.com/jobdetail/138809392.html?property', 6000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('奇瑞股份-EXEED事业部-销售助理', '芜湖', 10000, '奇瑞汽车', 
            '''民营'', ''汽车''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150825097.html?property', 13000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台运营助理（温州）', '温州', 9000, '南京冠盛汽配', 
            '''民营'', ''贸易/进出口''', '''在校生/应届生'', ''本科'', ''市场营销'', ''供应链管理'', ''英语'', ''数据分析'', ''营销'', ''电子商务'', ''异常处理'', ''营销策划'', ''分析报告'', ''平台运营'', ''计算机软件''', 'https://q.yingjiesheng.com/jobdetail/151102066.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '无锡', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374557.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管理专员（武汉）', '武汉', 4750, '许昌智能继电器', 
            '''民营'', ''电气/电力/水利''', '''在校生/应届生'', ''本科'', ''市场营销'', ''市场管理'', ''市场专员'', ''市场''', 'https://q.yingjiesheng.com/jobdetail/138809360.html?property', 6000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生', '大连', 3750, '费斯托（中国）有限公司大连分', 
            '''外资（欧美）'', ''1000-5000人'', ''互联网/电子商务''', '''在校生/应届生'', ''大专'', ''4天/周'', ''vba''', 'https://q.yingjiesheng.com/jobdetail/132659473.html?property', 3750, 3750);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生', '佛山', 3750, '中国太平洋财产保险股份有限公司华南运营中心', 
            '''国企'', ''500-1000人'', ''保险''', '''在校生/应届生'', ''本科'', ''人工智能'', ''统计学'', ''数据'', ''分析'', ''数据挖掘'', ''大数据'', ''统计'', ''包三餐'', ''住房补贴'', ''做五休二''', 'https://q.yingjiesheng.com/jobdetail/122650903.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '南通', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374562.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('国内电商运营专员（秦皇岛）', '秦皇岛', 5500, '康泰医学系统（秦皇岛）', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''电子商务'', ''商务数据分析与应用'', ''英语'', ''销售'', ''数据分析'', ''推广'', ''活动策划'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150461528.html?property', 7000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析岗', '武汉', 13500, '天马微电子', 
            '''已上市'', ''10000人以上'', ''电子技术/半导体/集成电路''', '''1-5年'', ''本科'', ''数据分析'', ''etl'', ''bi'', ''finereport'', ''数据逻辑'', ''帆软'', ''报表开发'', ''数据仓库'', ''数据模型'', ''数据对接'', ''五险一金'', ''员工旅游'', ''餐饮补贴'', ''免费班车'', ''专业培训'', ''定期体检''', 'https://q.yingjiesheng.com/jobdetail/154593348.html?property', 18000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗', '常州', 7300, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374545.html?property', 8600, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管理专员（济南）', '济南', 4750, '许昌智能继电器', 
            '''民营'', ''电气/电力/水利''', '''在校生/应届生'', ''本科'', ''市场营销'', ''市场管理'', ''市场专员'', ''市场''', 'https://q.yingjiesheng.com/jobdetail/138809375.html?property', 6000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('赛莱默-数据分析师-北京', '北京', 8500, '上海前锦众程人力资源', 
            '''民营'', ''专业服务(咨询、人力资源、财会)''', '''1-3年'', ''本科'', ''英语'', ''计算机'', ''英语'', ''给排水'', ''统计'', ''数据采集'', ''水利'', ''处理数据'', ''深度分析'', ''排查系统故障'', ''数据处理'', ''周末双休''', 'https://q.yingjiesheng.com/jobdetail/154545437.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析培训生（物流方向）', '惠州', 6500, '前程无忧校园', 
            '''外资（非欧美）'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154479777.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万象生-会员运营岗（南昌万象城）', '南昌', 8200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374567.html?property', 9600, 6800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（实习）', '上海', 4500, '上海联和金融信息服务', 
            '''国企'', ''150-500人'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科'', ''办公软件'', ''office'', ''解决方案'', ''数据支持'', ''数据维护'', ''逻辑梳理'', ''价值挖掘'', ''数据深度分析'', ''数据模块'', ''定期聚餐''', 'https://q.yingjiesheng.com/jobdetail/152683231.html?property', 4500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大模型开发工程师', '北京', 23749, '中国电信股份有限公司研究院', 
            '''国企'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''硕士'', ''大数据工程技术'', ''软件工程技术'', ''英语'', ''人工智能'', ''数据分析'', ''编程''', 'https://q.yingjiesheng.com/jobdetail/153505699.html?property', 29166, 18333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员（周末双休）', '广州', 11500, '广州腾劲网络科技', 
            '''民营'', ''计算机软件''', '''1年'', ''本科'', ''数据分析'', ''sql数据库'', ''数据可视化'', ''数据提取'', ''数据处理''', 'https://q.yingjiesheng.com/jobdetail/151012391.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万悦生-环境岗', '厦门', 5200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374752.html?property', 6600, 3800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('设备工程师(软件)', '太原', 8500, '中电科半导体材料', 
            '''国企'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151378348.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析-赛莱默', '北京', 8500, '上海前锦众程人力资源', 
            '''民营'', ''专业服务(咨询、人力资源、财会)''', '''无需经验'', ''本科'', ''英语'', ''计算机'', ''英语'', ''市政'', ''给排水'', ''软件'', ''维护'', ''分析报告'', ''巡查'', ''水利'', ''信息'', ''周末双休''', 'https://q.yingjiesheng.com/jobdetail/154544700.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('技术类（上海）', '上海', 15000, '银联智策顾问（上海）', 
            '''国企'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''经济学'', ''金融数学''', 'https://q.yingjiesheng.com/jobdetail/152693155.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万悦生-环境岗', '嘉兴', 4500, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374751.html?property', 5700, 3300);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析（包中晚餐）', '深圳', 10000, '深圳市创企驿站科技', 
            '''民营'', ''150-500人'', ''互联网/电子商务''', '''1-3年'', ''本科'', ''经济学'', ''统计学'', ''计算机'', ''数据分析'', ''数学'', ''统计'', ''经济学'', ''编程语言'', ''数据支持'', ''验证数据'', ''跟踪业务数据'', ''exce1'', ''免费中晚餐''', 'https://q.yingjiesheng.com/jobdetail/154564699.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('赛莱默-数据分析师-北京', '北京', 8500, '上海前锦众程人力资源', 
            '''民营'', ''专业服务(咨询、人力资源、财会)''', '''1-3年'', ''本科'', ''英语'', ''计算机'', ''英语'', ''给排水'', ''统计'', ''数据采集'', ''水利'', ''处理数据'', ''深度分析'', ''排查系统故障'', ''水循环'', ''周末双休''', 'https://q.yingjiesheng.com/jobdetail/154562241.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Power BI 数据科学实习生', '广州', 5000, '广州国盛财务咨询', 
            '''民营'', ''少于50人'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科'', ''数据分析'', ''财务分析'', ''数据报表'', ''统计'', ''powerbi'', ''机器学习'', ''python'', ''vlookup'', ''预测''', 'https://q.yingjiesheng.com/jobdetail/131564514.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万悦生-环境岗', '厦门', 5200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374753.html?property', 6600, 3800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 16000, '北京象心力科技', 
            '''民营'', ''少于50人'', ''计算机服务(系统、数据服务、维修)''', '''无需经验'', ''本科'', ''linux'', ''人工智能'', ''机器学习'', ''电力'', ''深度学习'', ''功率预测'', ''python'', ''气象'', ''工作时间短''', 'https://q.yingjiesheng.com/jobdetail/147566306.html?property', 20000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('机械产品管理助理（温州）', '温州', 8500, '南京冠盛汽配', 
            '''民营'', ''贸易/进出口''', '''在校生/应届生'', ''本科'', ''车辆工程'', ''机械设计制造及其自动化'', ''英语'', ''数据管理'', ''机械产品'', ''汽车零部件'', ''数据敏感''', 'https://q.yingjiesheng.com/jobdetail/142737107.html?property', 11000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('国内电商运营专员（长沙）', '秦皇岛', 5500, '康泰医学系统（秦皇岛）', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''电子商务'', ''商务数据分析与应用'', ''英语'', ''销售'', ''数据分析'', ''推广'', ''活动策划'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150461523.html?property', 7000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万悦生-物业环境岗', '成都', 5200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374818.html?property', 6600, 3800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务管理', '张家港', 8500, '永卓控股', 
            '''民营'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''审计学'', ''财务管理'', ''审计'', ''财务管理'', ''税务'', ''数据整理'', ''财务核算'', ''费用预算'', ''降本增效'', ''监盘''', 'https://q.yingjiesheng.com/jobdetail/151091201.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管理专员（吉林）', '吉林', 4750, '许昌智能继电器', 
            '''民营'', ''电气/电力/水利''', '''在校生/应届生'', ''本科'', ''市场营销'', ''市场管理'', ''市场专员'', ''市场''', 'https://q.yingjiesheng.com/jobdetail/138809384.html?property', 6000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('国内电商运营专员（杭州）', '秦皇岛', 5500, '康泰医学系统（秦皇岛）', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''电子商务'', ''商务数据分析与应用'', ''英语'', ''销售'', ''数据分析'', ''推广'', ''活动策划'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150461519.html?property', 7000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万悦生-物业环境岗', '青岛', 5200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374817.html?property', 6600, 3800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('计划工程师', '惠州', 9166, '惠州市德赛电池', 
            '''国企'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''本科'', ''物流管理'', ''机械工程'', ''生产计划'', ''分析'', ''统计'', ''sap''', 'https://q.yingjiesheng.com/jobdetail/152571273.html?property', 10833, 7500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('奇瑞股份-国际公司-国际营销-产品助理-车联网方向', '芜湖', 10000, '奇瑞汽车', 
            '''民营'', ''汽车''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150825133.html?property', 13000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('国内电商运营专员（深圳）', '秦皇岛', 5500, '康泰医学系统（秦皇岛）', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''电子商务'', ''商务数据分析与应用'', ''英语'', ''销售'', ''数据分析'', ''推广'', ''活动策划'', ''电子商务''', 'https://q.yingjiesheng.com/jobdetail/150461526.html?property', 7000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('万悦生-物业环境岗', '重庆', 5200, '华润置地控股', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150374819.html?property', 6600, 3800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务分析', '广州', 11500, '安利（中国）日用品', 
            '''外资（欧美）'', ''1000-5000人'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科'', ''市场营销'', ''管理'', ''excel'', ''财务'', ''sql'', ''市场营销'', ''金融'', ''经济'', ''数学'', ''统计'', ''英语听说读写'', ''周末双休''', 'https://q.yingjiesheng.com/jobdetail/154199275.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('龙智造-千丁数科-产品（北京）', '北京', 4000, '北京龙智工程咨询', 
            '''已上市'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153605297.html?property', 5000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务管培生', '上海', 7500, '永卓控股', 
            '''民营'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''会计学'', ''财务管理'', ''财务''', 'https://q.yingjiesheng.com/jobdetail/152144962.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('软件测试工程师', '上海', 8500, '上海司南卫星导航技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''导航工程'', ''计算机科学与技术'', ''测试'', ''软件测试'', ''Cass'', ''CAD'', ''数据采集'', ''数据处理分析'', ''测试用例'', ''APP测试'', ''产品测试''', 'https://q.yingjiesheng.com/jobdetail/150910094.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('中国学生计划-环球银行业务部', '深圳', 3000, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科'', ''外资银行'', ''高成长''', 'https://q.yingjiesheng.com/jobdetail/151720159.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('地产开发-客户关系（泉州）', '泉州', 4000, '北京龙智工程咨询', 
            '''已上市'', ''房地产''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153605083.html?property', 5000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '重庆', 6000, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数学'', ''统计'', ''数据支持'', ''六险两金''', 'https://q.yingjiesheng.com/jobdetail/153982361.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('工程技术类（广元）', '郑州', 6500, '河南中孚实业', 
            '''已上市'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151937559.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('运营管理岗-集团总部', '珠海', 15833, '珠海华发集团', 
            '''国企'', ''房地产''', '''在校生/应届生'', ''硕士'', ''管理'', ''数据分析'', ''运营'', ''金融'', ''经济'', ''财会'', ''跟踪管理''', 'https://q.yingjiesheng.com/jobdetail/153595381.html?property', 19166, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('算法工程师（杭州）', '杭州', 12500, '浙江可胜技术', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''硕士'', ''理工科'', ''matlab'', ''统计分析'', ''python'', ''诊断分析'', ''运行分析'', ''设备故障'', ''英文读写''', 'https://q.yingjiesheng.com/jobdetail/150775227.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('薪酬绩效助理', '上海', 7500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''应用统计学'', ''薪酬政策'', ''人力资源''', 'https://q.yingjiesheng.com/jobdetail/151652318.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('售后索赔专员', '赣州', 8250, '孚能科技（镇江）', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科'', ''汽车工程技术'', ''财务管理'', ''汽车工程'', ''财务''', 'https://q.yingjiesheng.com/jobdetail/150514688.html?property', 11000, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商务管培生（新兴业务）（厦门）', '厦门', 9500, '上海建发致新医疗科技集团', 
            '''国企'', ''1000-5000人'', ''医疗设备/器械''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150851783.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务培训生（海外出版）', '深圳', 7750, '当纳利（中国）投资', 
            '''外资（欧美）'', ''印刷/包装/造纸''', '''在校生/应届生'', ''本科'', ''财务管理'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/153753551.html?property', 9000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('品牌Branding', '上海', 7500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''本科'', ''经济学'', ''市场营销'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/152285905.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据治理岗', '内蒙古', 22500, '蒙商银行', 
            '''国企'', ''银行''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/148981719.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力管培生（上海）', '上海', 7500, '上海建发致新医疗科技集团', 
            '''国企'', ''1000-5000人'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''心理学'', ''数据分析'', ''人力资源'', ''员工关系'', ''心理学'', ''人才盘点'', ''数据敏感''', 'https://q.yingjiesheng.com/jobdetail/150766281.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('冶金研究院-职能管理(化学分析方向)（杭州）', '杭州', 10500, '杭州钢铁集团', 
            '''国企'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''化学'', ''验证'', ''分析报告'', ''实验操作'', ''维护'', ''点检'', ''统计分析'', ''成品检验''', 'https://q.yingjiesheng.com/jobdetail/151262040.html?property', 13000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('产品经理', '深圳', 14000, '深圳宝龙达信息技术', 
            '''民营'', ''计算机硬件''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153880536.html?property', 16000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '昆山', 9000, '苏州创世纪工业包装', 
            '''民营'', ''少于50人'', ''印刷/包装/造纸''', '''1年'', ''大专'', ''英语'', ''数据库'', ''CAD'', ''项目执行'', ''项目协调'', ''项目主管''', 'https://q.yingjiesheng.com/jobdetail/142828102.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商务管培生（新兴业务）（上海）', '厦门', 9500, '上海建发致新医疗科技集团', 
            '''国企'', ''1000-5000人'', ''医疗设备/器械''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150851781.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('投后管理专员', '赣州', 7250, '孚能科技（镇江）', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科'', ''金融''', 'https://q.yingjiesheng.com/jobdetail/152305542.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('科技数据管培生', '武汉', 8500, '湖北消费金融', 
            '''民营'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''大数据工程技术'', ''软件工程技术'', ''计算机'', ''数据分析'', ''电子'', ''风控模型'', ''信息'', ''互联网''', 'https://q.yingjiesheng.com/jobdetail/152269209.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('市场管培生', '深圳', 7950, '深圳市中燃科技', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154164547.html?property', 8000, 7900);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商务管培生（新兴业务）（广州）', '厦门', 9500, '上海建发致新医疗科技集团', 
            '''国企'', ''1000-5000人'', ''医疗设备/器械''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150851782.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('2025届-软件工程师/人工智能方向（暑期实习+全职）', '常州', 15000, '梅特勒-托利多（常州）测量技术', 
            '''外资（非欧美）'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/154534485.html?property', 16000, 14000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('绩效分析专员', '宁波', 7500, '金光纸业（中国）投资', 
            '''外资（非欧美）'', ''印刷/包装/造纸''', '''在校生/应届生'', ''本科'', ''工商管理'', ''统计与大数据分析''', 'https://q.yingjiesheng.com/jobdetail/154054173.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务分析', '广州', 11500, '安利（中国）日用品', 
            '''外资（欧美）'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154434454.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('品牌汽车数据分析师', '广州', 9000, '扬州汉风新能源汽车科技服务', 
            '''民营'', ''汽车''', '''无需经验'', ''大专'', ''数据分析'', ''汽车维修'', ''数据清洗'', ''仿真软件'', ''数据挖掘'', ''python'', ''matlab'', ''协商谈判'', ''数据库搭建'', ''车辆''', 'https://q.yingjiesheng.com/jobdetail/154405742.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('中国学生计划-财富规划部（上海）', '上海', 1750, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科'', ''金融学'', ''经济统计学'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/143367167.html?property', 2000, 1500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('浙江联华-大健康管培生', '杭州', 6000, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/151334290.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('知识产权工程师（秦皇岛）', '秦皇岛', 6000, '康泰医学系统（秦皇岛）', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''电子信息科学与技术'', ''计算机科学与技术'', ''英语'', ''计算机'', ''电子'', ''专利法'', ''专利审查'', ''英文读写'', ''机械设计'', ''技术交底书'', ''检索分析''', 'https://q.yingjiesheng.com/jobdetail/150461534.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '昆明', 9000, '昆明信息港传媒', 
            '''国企'', ''150-500人'', ''互联网/电子商务''', '''1年及以上'', ''本科'', ''计算机'', ''linux'', ''机器学习算法'', ''六险一金''', 'https://q.yingjiesheng.com/jobdetail/154477016.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('中国学生计划-健康财富中心 (上海）', '上海', 1750, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科'', ''保险学'', ''保险实务'', ''数据分析'', ''保险产品设计''', 'https://q.yingjiesheng.com/jobdetail/143367250.html?property', 2000, 1500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('浙江联华-采购管培生', '杭州', 6000, '百联集团', 
            '''国企'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151334190.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('新青年-财务类', '上海', 7500, '上海宝尊电子商务', 
            '''民营'', ''5000-10000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/153375015.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('2024届星乘管培生（数据）', '泉州', 7000, '中国平安财产保险股份有限公司福建分', 
            '''已上市'', ''1000-5000人'', ''保险''', '''在校生/应届生'', ''本科'', ''报表体系'', ''业务运营'', ''业务决策'', ''数据分析'', ''六险二金''', 'https://q.yingjiesheng.com/jobdetail/153942001.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('选矿工程', '三门峡', 9500, '灵宝黄金集团', 
            '''合资'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科'', ''矿物加工工程'', ''矿物资源工程''', 'https://q.yingjiesheng.com/jobdetail/150711880.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('中国学生计划-数字化业务服务部(天津)', '天津', 3600, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151756597.html?property', 3600, 3600);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗', '上海', 9000, '上海皖江实业', 
            '''民营'', ''50-150人'', ''机械/设备/重工''', '''1年'', ''本科'', ''数学'', ''数据敏感'', ''vba'', ''机器学习'', ''数据挖掘'', ''统计学'', ''spss''', 'https://q.yingjiesheng.com/jobdetail/150179908.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('化工（分化）技术员（长沙）', '黄石', 7900, '中国有色矿业集团', 
            '''国企'', ''采掘业/冶炼''', '''在校生/应届生'', ''本科'', ''应用化工技术'', ''分析检验技术''', 'https://q.yingjiesheng.com/jobdetail/151057498.html?property', 10000, 5800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('标定工程师', '赣州', 11250, '孚能科技（镇江）', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''硕士'', ''电气工程及其自动化'', ''电气工程''', 'https://q.yingjiesheng.com/jobdetail/150514227.html?property', 15000, 7500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('品牌专员', '上海', 10500, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''市场营销'', ''全媒体广告策划与营销'', ''英语''', 'https://q.yingjiesheng.com/jobdetail/151025493.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('高级软件工程师', '深圳', 23000, '西部数据', 
            '''外资（欧美）'', ''5000-10000人'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154322473.html?property', 28000, 18000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 4500, '上海硕恩网络科技', 
            '''民营'', ''50-150人'', ''计算机服务(系统、数据服务、维修)''', '''在校生/应届生'', ''本科'', ''5天/周·12个月'', ''数据分析'', ''数据结构'', ''sql'', ''机器学习'', ''数据挖掘'', ''python'', ''统计学'', ''逻辑回归'', ''数据处理'', ''可视化''', 'https://q.yingjiesheng.com/jobdetail/150405734.html?property', 4500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('多学科轻量化一体设计分析岗专员（上海）', '上海', 13000, '合众新能源汽车', 
            '''民营'', ''5000-10000人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''车辆工程'', ''工程力学''', 'https://q.yingjiesheng.com/jobdetail/150695654.html?property', 17000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('中国学生计划-IT项目管理 (上海）', '上海', 3600, '汇丰银行（中国）', 
            '''外资（欧美）'', ''银行''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151788415.html?property', 3600, 3600);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('营销业务分析', '肇庆', 7000, '中国联合网络通信有限公司肇庆市分', 
            '''已上市'', ''500-1000人'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''统计学'', ''sql'', ''数据统计'', ''晋升激励'', ''七险一金''', 'https://q.yingjiesheng.com/jobdetail/154190739.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数学算法开发实习生（大连）', '大连', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803913.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '无锡', 4500, '江苏沃开汽车技术', 
            '''外资（欧美）'', ''50-150人'', ''汽车''', '''在校生/应届生'', ''硕士'', ''matlab'', ''python'', ''算法模型'', ''数据分析'', ''加班补贴''', 'https://q.yingjiesheng.com/jobdetail/152509070.html?property', 4500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('智慧应用工程师', '武汉', 10000, '中冶武勘工程技术', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''硕士'', ''软件工程'', ''计算机科学与技术'', ''大数据分析'', ''软件工程'', ''计算机技术''', 'https://q.yingjiesheng.com/jobdetail/150531997.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('风险管理岗', '杭州', 9500, '万向集团', 
            '''民营'', ''多元化业务集团公司''', '''在校生/应届生'', ''本科'', ''金融学'', ''法学'', ''风险评估管理'', ''数据统计'', ''信贷审查''', 'https://q.yingjiesheng.com/jobdetail/153462648.html?property', 11000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生（采购部）', '无锡', 5400, '希捷国际科技（无锡）', 
            '''外资（欧美）'', ''5000-10000人'', ''计算机硬件''', '''在校生/应届生'', ''本科'', ''5天/周·6个月'', ''统计学'', ''计算机科学与技术'', ''英语'', ''数据分析'', ''english'', ''优化报告'', ''专业培训'', ''工作餐'', ''周末双休'', ''厂车''', 'https://q.yingjiesheng.com/jobdetail/154313704.html?property', 5400, 5400);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗', '上海', 9000, '上海倍爱健康管理', 
            '''民营'', ''150-500人'', ''美容/保健''', '''1年'', ''本科'', ''数据敏感'', ''数学'', ''spss'', ''机器学习'', ''数据挖掘'', ''统计学'', ''vba'', ''住房补贴''', 'https://q.yingjiesheng.com/jobdetail/150151648.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数学算法开发实习生（济南）', '济南', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803918.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('初级数据分析师', '杭州', 10000, '北京经世万方信息技术', 
            '''民营'', ''50-150人'', ''计算机软件''', '''无需经验'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/149983624.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析员', '海口', 5000, '海南卓岩商贸', 
            '''民营'', ''少于50人'', ''贸易/进出口''', '''在校生/应届生'', ''本科'', ''管理'', ''数据分析'', ''期货'', ''编程语言'', ''数据收集'', ''数据'', ''pandas'', ''数据支撑'', ''numpy'', ''期货交易''', 'https://q.yingjiesheng.com/jobdetail/153234417.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '大连', 3500, '大连劳服劳务服务', 
            '''民营'', ''少于50人'', ''专业服务(咨询、人力资源、财会)''', '''无需经验'', ''大专'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/153943167.html?property', 4000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数学算法开发实习生（郑州）', '郑州', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803919.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据管培生（23或24届）', '深圳', 14000, '深圳标普云科技', 
            '''民营'', ''150-500人'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''计算机'', ''数据分析'', ''运营'', ''excel'', ''需求分析'', ''sql'', ''数学'', ''数据挖掘'', ''数据可视化'', ''风控''', 'https://q.yingjiesheng.com/jobdetail/152317427.html?property', 16000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '郑州', 7000, '郑州酚蓝智能科技', 
            '''民营'', ''150-500人'', ''计算机硬件''', '''无需经验'', ''大专'', ''数据分析'', ''excel'', ''数学'', ''分析报告'', ''数据处理'', ''统计学'', ''数据分析服务'', ''大数据分析''', 'https://q.yingjiesheng.com/jobdetail/150625056.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('智能信息化工程师', '武汉', 10000, '中冶武勘工程技术', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''硕士'', ''软件工程'', ''电气工程及其自动化'', ''大数据分析'', ''软件工程'', ''计算机技术'', ''电气自动化'', ''机械工程'', ''钢铁冶金'', ''虚拟仿真'', ''地理信息系统'', ''通信工程'', ''矿业工程''', 'https://q.yingjiesheng.com/jobdetail/150533696.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数学算法开发实习生（合肥）', '合肥', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803917.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析员', '成都', 4000, '中天浩会计师事务所', 
            '''民营'', ''150-500人'', ''会计/审计''', '''在校生/应届生'', ''本科'', ''oracle'', ''mysql'', ''大数据'', ''数据分析'', ''python'', ''t_sql''', 'https://q.yingjiesheng.com/jobdetail/154328109.html?property', 4500, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析及运营专员', '杭州', 11500, '上海欧泛实业', 
            '''民营'', ''少于50人'', ''家具/家电/玩具/礼品''', '''1-3年'', ''本科'', ''统计学'', ''供应链管理'', ''英语'', ''数据分析'', ''电商数据分析'', ''数据分析模型'', ''ai'', ''python'', ''跨境电商'', ''数据挖掘'', ''电商运营'', ''编程'', ''sql'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/154344551.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('（研究院）分析研究员', '珠海', 9000, '丽珠医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''硕士'', ''药物分析'', ''药学''', 'https://q.yingjiesheng.com/jobdetail/142288715.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据挖掘分析师', '广州', 8500, '广州龙骐贸易', 
            '''民营'', ''50-150人'', ''互联网/电子商务''', '''1年'', ''本科'', ''数据'', ''数据分析'', ''数据挖掘''', 'https://q.yingjiesheng.com/jobdetail/88573922.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('算法工程师', '杭州', 14000, '杭州联华华商集团', 
            '''国企'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科'', ''人工智能'', ''计算机科学与技术'', ''机器学习'', ''算法'', ''人工智能'', ''深度学习'', ''数据结构算法''', 'https://q.yingjiesheng.com/jobdetail/150942112.html?property', 18000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 15000, '上海硕恩网络科技', 
            '''民营'', ''50-150人'', ''计算机服务(系统、数据服务、维修)''', '''1年'', ''本科'', ''运营商'', ''python'', ''模型研发'', ''数据提取'', ''数据结构''', 'https://q.yingjiesheng.com/jobdetail/150524121.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师+年终奖+年底十三薪+5号准时发薪', '惠州', 10000, '深圳市融臻科技管理', 
            '''民营'', ''500-1000人'', ''金融/投资/证券''', '''无需经验'', ''本科'', ''计算机'', ''数据库'', ''数据分析'', ''sql'', ''office'', ''数学'', ''经济学'', ''企业管理'', ''建模'', ''tableau'', ''员工旅游'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''定期体检'', ''年底十三薪'', ''带薪年假'', ''带薪病假'', ''部门氛围活跃''', 'https://q.yingjiesheng.com/jobdetail/152697689.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 12500, '上海荣特达智能科技', 
            '''合资'', ''50-150人'', ''电子技术/半导体/集成电路''', '''无需经验'', ''本科'', ''数据分析'', ''sql'', ''hadoop'', ''数据仓库'', ''技术开发'', ''指标体系'', ''社交平台'', ''线上营销推广'', ''数据分析报告'', ''五险一金'', ''交通补贴'', ''通讯补贴'', ''绩效奖金'', ''年终奖金'', ''弹性工作'', ''餐饮补贴'', ''补充医疗保险'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/153149530.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BI数据分析（2024届校招）(J10715)', '绍兴', 8000, '振德医疗用品', 
            '''已上市'', ''5000-10000人'', ''医疗/护理/卫生''', '''在校生/应届生'', ''本科'', ''bi报表平台'', ''数据处理'', ''可视化开发'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''定期体检''', 'https://q.yingjiesheng.com/jobdetail/153955668.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数学算法开发实习生（杭州）', '杭州', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803915.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('营销数据分析师', '常州', 11000, '常州悠科物联科技', 
            '''民营'', ''150-500人'', ''贸易/进出口''', '''1年'', ''本科'', ''数据分析'', ''数据可视化'', ''在线广告投放'', ''传播数据分析''', 'https://q.yingjiesheng.com/jobdetail/143895925.html?property', 12000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（拉萨）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317533.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（车险产品运营方向）', '上海', 16000, '中国太平洋财产保险股份有限公司上海分', 
            '''国企'', ''500-1000人'', ''保险''', '''无需经验'', ''本科'', ''数据分析'', ''产品运营'', ''用户洞察''', 'https://q.yingjiesheng.com/jobdetail/154510018.html?property', 20000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '石家庄', 7900, '北京京铭宏硕科技', 
            '''民营'', ''150-500人'', ''计算机软件''', '''无需经验'', ''大专'', ''计算机'', ''办公软件'', ''excel'', ''运筹学'', ''标注'', ''应用数学'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/152384854.html?property', 9800, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（乌鲁木齐）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317534.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('鹅厂本部直招数据分析岗', '深圳', 11500, '深圳市招联人力资源服务', 
            '''民营'', ''少于50人'', ''专业服务(咨询、人力资源、财会)''', '''1年'', ''本科'', ''数据分析'', ''数据监控'', ''建模'', ''统计学'', ''数据决策'', ''分析框架'', ''用户行为分析'', ''数据分析挖掘'', ''用户分群''', 'https://q.yingjiesheng.com/jobdetail/149445003.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据产品（平台及数据分析）', '北京', 22500, '北京三星通信技术研究', 
            '''外资（非欧美）'', ''500-1000人'', ''通信/电信/网络设备''', '''无需经验'', ''硕士'', ''计算机'', ''数据分析'', ''需求分析'', ''项目管理'', ''sql'', ''ppt'', ''市场调研'', ''通信'', ''解决方案'', ''产品开发''', 'https://q.yingjiesheng.com/jobdetail/152768744.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 7900, '北京京铭宏硕科技', 
            '''民营'', ''150-500人'', ''计算机软件''', '''无需经验'', ''大专'', ''计算机'', ''办公软件'', ''excel'', ''运筹学'', ''标注'', ''应用数学'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/152384851.html?property', 9800, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（哈尔滨）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317521.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '青岛', 12000, '市北区厚从商行', 
            '''民营'', ''少于50人'', ''学术/科研''', '''无需经验'', ''本科'', ''数据分析'', ''不坐班'', ''五险一金'', ''免费班车'', ''通讯补贴'', ''餐饮补贴'', ''员工旅游'', ''绩效奖金'', ''年终奖金'', ''定期体检''', 'https://q.yingjiesheng.com/jobdetail/154486437.html?property', 16000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师/数据挖掘（石景山办公区）', '北京', 12500, '立信会计师事务所（特殊普通合伙）-北京分所', 
            '''民营'', ''5000-10000人'', ''会计/审计''', '''1年'', ''本科'', ''大数据'', ''数据挖掘'', ''数据分析师'', ''Oracle'', ''SQL'', ''MySQL''', 'https://q.yingjiesheng.com/jobdetail/130812903.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '天津', 7900, '北京京铭宏硕科技', 
            '''民营'', ''150-500人'', ''计算机软件''', '''无需经验'', ''大专'', ''计算机'', ''办公软件'', ''excel'', ''运筹学'', ''标注'', ''应用数学'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/152384848.html?property', 9800, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（长春）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317522.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '广州', 9000, '广州享骊投资服务', 
            '''民营'', ''少于50人'', ''金融/投资/证券''', '''无需经验'', ''大专'', ''分析数据''', 'https://q.yingjiesheng.com/jobdetail/152287896.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176473.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '上海', 13500, '深圳市博悦数字科技', 
            '''民营'', ''专业服务(咨询、人力资源、财会)''', '''1年'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150430582.html?property', 15000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（石家庄）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317526.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '成都', 15000, '成都普赛睿生物医药科技', 
            '''民营'', ''50-150人'', ''制药/生物工程''', '''无需经验'', ''硕士'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/147245932.html?property', 18000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176474.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '银川', 10500, '北京迈捷映博科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''节日礼物'', ''免费食堂''', 'https://q.yingjiesheng.com/jobdetail/149677115.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（呼和浩特）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317531.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务专员', '广州', 9250, '联油工业集团', 
            '''外资（欧美）'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科'', ''化学工程与工艺'', ''高分子材料工程技术'', ''普通话'', ''市场调研'', ''关系维护'', ''开拓新客户'', ''分析市场数据'', ''销售管理'', ''免费午餐'', ''学历津贴'', ''司龄津贴''', 'https://q.yingjiesheng.com/jobdetail/153104559.html?property', 10000, 8500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176493.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '哈尔滨', 9750, '北京迈捷映博科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''节日礼物''', 'https://q.yingjiesheng.com/jobdetail/149868701.html?property', 13000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（西宁）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317535.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('跨境电商数据分析及运营专员', '杭州', 10000, '上海欧泛实业', 
            '''民营'', ''少于50人'', ''家具/家电/玩具/礼品''', '''1-3年'', ''本科'', ''统计学'', ''供应链管理'', ''英语'', ''数据分析'', ''sql'', ''编程'', ''ai'', ''供应链管理'', ''电商平台'', ''产品运营'', ''英语六级'', ''数据挖掘'', ''报告撰写'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/154342366.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176459.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '天津', 10000, '北京迈捷映博科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''补充商业保险'', ''证券休市假'', ''节日礼物'', ''过节礼金'', ''免费食堂''', 'https://q.yingjiesheng.com/jobdetail/149578618.html?property', 13000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（太原）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317527.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 15000, '上海硕恩网络科技', 
            '''民营'', ''50-150人'', ''计算机服务(系统、数据服务、维修)''', '''1年'', ''本科'', ''SQL'', ''数据'', ''数据开发'', ''数据提取'', ''分析大数据'', ''挖掘'', ''统计'', ''ETL''', 'https://q.yingjiesheng.com/jobdetail/137276906.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176453.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '南通', 11000, '江苏嘉盟电力设备', 
            '''民营'', ''500-1000人'', ''贸易/进出口''', '''无需经验'', ''本科'', ''统计学'', ''数据分析'', ''数据收集'', ''免费班车'', ''专业培训'', ''定期体检''', 'https://q.yingjiesheng.com/jobdetail/153760556.html?property', 14000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（兰州）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317530.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('自然语言处理工程师', '成都', 17500, '中国电子科技集团公司第十研究所', 
            '''事业单位'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士'', ''计算机'', ''电子'', ''通信'', ''时序分析'', ''测试文档'', ''vhdl'', ''modelsim'', ''代码审查'', ''高温假'', ''单身公寓'', ''午餐津贴'', ''分红权'', ''住房补贴'', ''安居辅助计划'', ''防暑降温费''', 'https://q.yingjiesheng.com/jobdetail/150407170.html?property', 20000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176454.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('医药分析研究员', '无锡', 10500, '红豆集团', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''硕士'', ''药学'', ''化学''', 'https://q.yingjiesheng.com/jobdetail/142165530.html?property', 12000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（南京）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317511.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('产品经理', '南京', 13333, '国睿科技', 
            '''国企'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''硕士'', ''信息与计算科学'', ''软件技术'', ''测试计划'', ''需求分析'', ''架构设计'', ''系统架构'', ''客户端软件''', 'https://q.yingjiesheng.com/jobdetail/149935745.html?property', 15000, 11666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176470.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商业数据分析(J10021)', '广州', 15000, '广州广颖创网络科技', 
            '''民营'', ''500-1000人'', ''互联网/电子商务''', '''无需经验'', ''本科'', ''数学'', ''统计'', ''建模'', ''分析'', ''评估'', ''数据挖掘'', ''模型'', ''业务逻辑'', ''数据集'', ''带薪年假'', ''五险一金'', ''绩效奖金'', ''节日福利'', ''专业培训'', ''团队活动'', ''年终奖金'', ''周末双休'', ''包吃'', ''包住宿''', 'https://q.yingjiesheng.com/jobdetail/153259865.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（贵阳）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317529.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生-沈阳', '沈阳', 4800, '北京合力亿捷科技', 
            '''已上市'', ''500-1000人'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''5天/周·5个月'', ''统计学'', ''计算机'', ''sql'', ''数学'', ''分析报告'', ''eviews'', ''spss'', ''标注'', ''数据运营'', ''数据分析软件'', ''文本分析'', ''双休''', 'https://q.yingjiesheng.com/jobdetail/154096989.html?property', 4800, 4800);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176449.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 10100, '北京迈捷映博科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''补充商业保险'', ''证券休市假'', ''节日礼物'', ''过节礼金'', ''免费食堂''', 'https://q.yingjiesheng.com/jobdetail/149553723.html?property', 13000, 7200);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（合肥）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317518.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析工程师', '广州', 12500, '天盛供应链（广州）', 
            '''民营'', ''50-150人'', ''交通/运输/物流''', '''1-5年'', ''本科'', ''计算机'', ''数据分析'', ''excel'', ''物流行业'', ''数学'', ''数据收集'', ''数据支持'', ''机器学习'', ''数据挖掘'', ''大数据分析'', ''五险''', 'https://q.yingjiesheng.com/jobdetail/154384910.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176451.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析 （可实习）', '上海', 10000, '上海道合私募基金管理', 
            '''民营'', ''少于50人'', ''金融/投资/证券''', '''无需经验'', ''本科'', ''计算机'', ''sql'', ''金融'', ''数学'', ''数据统计'', ''物理'', ''统计分析'', ''金融工程'', ''投研'', ''爬虫''', 'https://q.yingjiesheng.com/jobdetail/154418734.html?property', 11000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（上海）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317509.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '西安', 9500, '北京迈捷映博科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''节日礼物''', 'https://q.yingjiesheng.com/jobdetail/149868528.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176467.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('AI研发实习生（光网络方向2024）', '北京', 3750, '中国电信研究院', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''人工智能'', ''通信工程'', ''计算机'', ''通信'', ''算法'', ''深度学习'', ''python'', ''java'', ''数据分析'', ''故障定位'', ''性能预测'', ''机器学习''', 'https://q.yingjiesheng.com/jobdetail/154372879.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（银川）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317532.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析培训生', '上海', 8000, '上海盛赢私募基金管理', 
            '''民营'', ''少于50人'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''基金'', ''数据分析'', ''培训'', ''理财'', ''会计''', 'https://q.yingjiesheng.com/jobdetail/142894039.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176465.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据创新工程师', '深圳', 15000, '东莞市拓能电子科技', 
            '''民营'', ''50-150人'', ''电子技术/半导体/集成电路''', '''1年'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/141261671.html?property', 18000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（北京）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317508.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '南通', 6750, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数据分析'', ''逻辑性强'', ''五险一金'', ''绩效奖金''', 'https://q.yingjiesheng.com/jobdetail/153767765.html?property', 7500, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176472.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析与开发工程师（Python）', '苏州', 15000, '前程无忧校园', 
            '''外资（非欧美）'', ''专业服务(咨询、人力资源、财会)''', '''无需经验'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/154520326.html?property', 18000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（长沙）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317520.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176479.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（SQL）', '上海', 11500, '合肥聚鼎信息咨询', 
            '''合资'', ''500-1000人'', ''专业服务(咨询、人力资源、财会)''', '''1年'', ''本科'', ''数据'', ''分析'', ''数据分析师'', ''sql''', 'https://q.yingjiesheng.com/jobdetail/126560145.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（南宁）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317525.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176477.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据统计分析员', '上海', 9000, '佐智（上海）医疗科技', 
            '''民营'', ''少于50人'', ''医疗/护理/卫生''', '''无需经验'', ''本科'', ''数据统计分析'', ''应用统计'', ''医疗健康'', ''免费咖啡零食'', ''领导好'', ''地铁站附近''', 'https://q.yingjiesheng.com/jobdetail/143676538.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（郑州）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317519.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176494.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '武汉', 9000, '“前程无忧”51job.com（光谷）', 
            '''外资（非欧美）'', ''1000-5000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''普通话'', ''数据分析'', ''数据统计'', ''分析'', ''调研人员'', ''数据整理'', ''报表开发''', 'https://q.yingjiesheng.com/jobdetail/109047473.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（西安）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317513.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '深圳', 6000, '深圳市荣汇盛科技', 
            '''民营'', ''计算机软件''', '''1年'', ''大专'', ''数据'', ''分析''', 'https://q.yingjiesheng.com/jobdetail/136024663.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176452.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '长春', 5500, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''英语'', ''用户培训'', ''数据支持'', ''数据报表'', ''信息系统'', ''数据模型'', ''mis'', ''提取数据'', ''数据分析报告''', 'https://q.yingjiesheng.com/jobdetail/153038747.html?property', 6000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（济南）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317517.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('分析员', '武汉', 6500, '上海建科集团', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''大专''', 'https://q.yingjiesheng.com/jobdetail/150237602.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176489.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '长春', 5500, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数据支持'', ''业务数据报表'', ''lcs'', ''数据分析报告''', 'https://q.yingjiesheng.com/jobdetail/153976976.html?property', 6000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（沈阳）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317516.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据合规实习生——北京', '北京', 6000, '北京市通商律师事务所', 
            '''民营'', ''法律''', '''在校生/应届生'', ''本科'', ''法学''', 'https://q.yingjiesheng.com/jobdetail/154004494.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176460.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（福州）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317524.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('仿真分析工程师', '绵阳', 9000, '四川长虹电子控股集团', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150741821.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176447.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析师', '郑州', 7000, '郑州酚蓝智能科技', 
            '''民营'', ''150-500人'', ''计算机硬件''', '''无需经验'', ''大专'', ''大数据'', ''行业洞察'', ''数据策略'', ''分析算法''', 'https://q.yingjiesheng.com/jobdetail/150625190.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（杭州）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317514.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师（供应链方向）', '无锡', 10500, '博世（上海）安保系统有限公司成都高新分公司（博世通讯中心）', 
            '''外资（欧美）'', ''500-1000人'', ''外包服务''', '''1-3年'', ''本科'', ''SQL'', ''Oracle'', ''PowerBI'', ''PowerQuery'', ''数据分析'', ''Python'', ''Java''', 'https://q.yingjiesheng.com/jobdetail/153243418.html?property', 13000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176462.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员', '上海', 6000, '前程无忧校园', 
            '''外资（非欧美）'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154479784.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（武汉）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317512.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('销售策略研究岗', '杭州', 13333, '浙江省交通投资集团', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''硕士'', ''保险学'', ''金融学'', ''市场调研'', ''竞品分析'', ''金融保险''', 'https://q.yingjiesheng.com/jobdetail/151744370.html?property', 14166, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176481.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('统计分析实习生', '苏州', 3250, '苏州法兰克曼医疗器械', 
            '''合资'', ''150-500人'', ''医疗设备/器械''', '''在校生/应届生'', ''大专'', ''统计学'', ''统计学'', ''统计分析'', ''实习生'', ''做五休二''', 'https://q.yingjiesheng.com/jobdetail/153383511.html?property', 3500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（南昌）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317523.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据合规实习生——上海', '上海', 6000, '北京市通商律师事务所', 
            '''民营'', ''法律''', '''在校生/应届生'', ''本科'', ''法学''', 'https://q.yingjiesheng.com/jobdetail/154005277.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176446.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '无锡', 7500, '青创科技无锡', 
            '''民营'', ''少于50人'', ''贸易/进出口''', '''无需经验'', ''大专'', ''数据分析'', ''excel'', ''数学'', ''统计'', ''hive'', ''数据'', ''tableau'', ''数据提取'', ''数据需求支持'', ''报表配置''', 'https://q.yingjiesheng.com/jobdetail/151448860.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（昆明）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317528.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（重庆）', '重庆', 11500, '新讯数字科技（杭州）', 
            '''民营'', ''1000-5000人'', ''通信/电信运营、增值服务''', '''1年'', ''本科'', ''数据分析'', ''sql'', ''python'', ''数据挖掘'', ''文档撰写'', ''业务分析''', 'https://q.yingjiesheng.com/jobdetail/138303215.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176458.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('应用软件设计师', '武汉', 11500, '武汉中元通信', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''通信工程'', ''电子信息科学与技术'', ''英语'', ''功能测试'', ''软件需求分析'', ''软件详细设计'', ''概要设计'', ''五险二金'', ''免费宿舍''', 'https://q.yingjiesheng.com/jobdetail/150622669.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（成都）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317515.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('初级数据分析师', '北京', 10000, '北京迈捷映博科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''运营报表'', ''自动化报表'', ''vba编程'', ''回归分析'', ''补充商业保险'', ''证券休市假'', ''节日礼物'', ''过节礼金'', ''免费食堂''', 'https://q.yingjiesheng.com/jobdetail/149508755.html?property', 13000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176444.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数字经济板块-设备运维(暖通方向)', '杭州', 10500, '杭州钢铁集团', 
            '''国企'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''管理'', ''水泵'', ''制冷'', ''数据分析'', ''给排水'', ''暖通空调'', ''运维管理'', ''暖通''', 'https://q.yingjiesheng.com/jobdetail/151245442.html?property', 13000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗（广州）', '武汉', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/150317510.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师 - HPC(J12018)', '青岛', 18000, '曙光信息产业', 
            '''国企'', ''1000-5000人'', ''计算机硬件''', '''1年及以上'', ''本科'', ''数据分析'', ''数据建模'', ''powerbi'', ''java''', 'https://q.yingjiesheng.com/jobdetail/153763661.html?property', 24000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176450.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '安庆', 7500, '安庆互连众信信息科技', 
            '''民营'', ''500-1000人'', ''外包服务''', '''1年及以上'', ''大专'', ''金融学'', ''经济学'', ''数据分析'', ''运营'', ''excel'', ''数学'', ''经济学'', ''分析报告'', ''产品运营'', ''项目执行'', ''业务系统'', ''运营业务'', ''五险'', ''提供住宿'', ''节假日福利'', ''团建活动'', ''生日惊喜'', ''带薪年假'', ''晋升快''', 'https://q.yingjiesheng.com/jobdetail/153825298.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('物流管理岗', '重庆', 6500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''物流管理'', ''物流工程'', ''数据分析'', ''管理'', ''物流运营''', 'https://q.yingjiesheng.com/jobdetail/151115285.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '青岛', 9000, '青岛诺宸尚迅信息技术', 
            '''民营'', ''150-500人'', ''计算机软件''', '''无需经验'', ''大专'', ''数据分析'', ''数据分析挖掘'', ''数据支持'', ''原型开发'', ''文档创建''', 'https://q.yingjiesheng.com/jobdetail/146972031.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176466.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生-中卫（经营分析）', '中卫', 5000, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数据分析'', ''excel'', ''财务'', ''金融'', ''编程'', ''经济'', ''统计'', ''经营管理'', ''经营分析'', ''优化方案''', 'https://q.yingjiesheng.com/jobdetail/154535814.html?property', 5500, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('校招-商业分析(A61015A)', '北京', 14000, '北京水滴科技集团', 
            '''已上市'', ''5000-10000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''数据库'', ''数据分析'', ''节日福利'', ''免费健身房'', ''带薪年假''', 'https://q.yingjiesheng.com/jobdetail/154196165.html?property', 15000, 13000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176471.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('校招职位-感知算法研究员', '上海', 32500, '商飞智能技术', 
            '''国企'', ''通信/电信/网络设备''', '''无需经验'', ''博士'', ''计算机科学与技术'', ''测控技术与仪器'', ''普通话'', ''数据结构'', ''深度学习'', ''量化'', ''代码'', ''深度分析'', ''算法研究'', ''目标检测'', ''语义分割''', 'https://q.yingjiesheng.com/jobdetail/152284705.html?property', 40000, 25000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '成都', 6000, '成都维创利星科技', 
            '''民营'', ''专业服务(咨询、人力资源、财会)''', '''无需经验'', ''大专'', ''计算机'', ''数据库'', ''数据分析'', ''excel'', ''财务'', ''金融'', ''经济'', ''数学'', ''统计'', ''大数据'', ''五险一金'', ''补充医疗保险'', ''补充公积金'', ''免费班车'', ''员工旅游'', ''交通补贴'', ''餐饮补贴'', ''通讯补贴'', ''专业培训'', ''年终奖金''', 'https://q.yingjiesheng.com/jobdetail/153210635.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '长春', 5500, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''英语'', ''用户培训'', ''数据支持'', ''数据报表'', ''信息系统'', ''数据模型'', ''mis'', ''提取数据'', ''数据分析报告''', 'https://q.yingjiesheng.com/jobdetail/153038748.html?property', 6000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176455.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('招证资本-场外衍生品数据开发实习生', '深圳', 3000, '招商期货', 
            '''国企'', ''150-500人'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''5天/周·3个月'', ''数据库'', ''sql'', ''c++'', ''前端开发'', ''大数据平台'', ''数据开发'', ''衍生品市场'', ''计算机硬件'', ''python'', ''商业保险''', 'https://q.yingjiesheng.com/jobdetail/153714351.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析及运营专员', '杭州', 11500, '杭州技数科技', 
            '''民营'', ''150-500人'', ''互联网/电子商务''', '''1-3年'', ''本科'', ''统计学'', ''供应链管理'', ''英语'', ''数据分析'', ''电商数据分析'', ''数据分析模型'', ''ai'', ''python'', ''跨境电商'', ''数据挖掘'', ''电商运营'', ''编程'', ''sql'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/154344659.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '长春', 5500, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''英语'', ''用户培训'', ''数据支持'', ''数据报表'', ''信息系统'', ''数据模型'', ''mis'', ''提取数据'', ''数据分析报告''', 'https://q.yingjiesheng.com/jobdetail/153038749.html?property', 6000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176482.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('2024届星乘管培生（数据、精算）', '重庆', 7000, '中国平安财产保险股份有限公司重庆分', 
            '''已上市'', ''1000-5000人'', ''保险''', '''在校生/应届生'', ''本科'', ''数据分析'', ''数学'', ''统计'', ''精算'', ''六险二金'', ''周末双休'', ''专业培训'', ''节日福利'', ''员工旅游'', ''定期体检'', ''带薪年假'', ''绩效奖金'', ''年终奖金''', 'https://q.yingjiesheng.com/jobdetail/153219168.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据管理工程师 （实习生）', '吉林', 5100, '吉林瑞能半导体', 
            '''合资'', ''150-500人'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''本科'', ''5天/周·12个月'', ''英语'', ''电子'', ''sap'', ''英文'', ''数据管理'', ''it系统'', ''数据更新'', ''邮件沟通'', ''数据更新维护'', ''enovia''', 'https://q.yingjiesheng.com/jobdetail/154414060.html?property', 5100, 5100);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176491.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师(J13460)', '深圳', 14500, '深圳市康哲药业', 
            '''已上市'', ''1000-5000人'', ''批发/零售''', '''1年及以上'', ''本科'', ''统计学'', ''工程管理'', ''数据分析'', ''sql'', ''数据管理'', ''数据建模'', ''数据对接'', ''bi报表'', ''预测模型'', ''数据字典'', ''sqlserver'', ''帆软'', ''下午茶'', ''五险一金'', ''年终奖金'', ''弹性工作'', ''定期体检''', 'https://q.yingjiesheng.com/jobdetail/153391782.html?property', 18000, 11000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据内容专员', '上海', 13000, '又冰信息科技（上海）', 
            '''民营'', ''50-150人'', ''互联网/电子商务''', '''1年'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/144392565.html?property', 16000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商业分析主管', '上海', 20000, '烟台欣和企业食品', 
            '''外资（欧美）'', ''1000-5000人'', ''快速消费品(食品、饮料、化妆品)''', '''1年及以上'', ''本科'', ''数据分析'', ''商业数据分析''', 'https://q.yingjiesheng.com/jobdetail/153614012.html?property', 25000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176476.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（西安）', '西安', 7000, '玛泽咨询（上海）', 
            '''外资（欧美）'', ''500-1000人'', ''会计/审计''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/136308673.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析 (MJ000437)', '上海', 8500, '上海水星电子商务', 
            '''已上市'', ''150-500人'', ''互联网/电子商务''', '''无需经验'', ''本科'', ''数据分析'', ''python'', ''统计学'', ''电商行业'', ''包三餐'', ''员工活动'', ''做五休二''', 'https://q.yingjiesheng.com/jobdetail/147718149.html?property', 9000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电商数据分析 五险一金(157593)', '上海', 13500, '上海艾杰飞人才管理咨询', 
            '''外资（非欧美）'', ''50-150人'', ''专业服务(咨询、人力资源、财会)''', '''1-2年'', ''本科'', ''数据分析'', ''市场营销'', ''电商运营'', ''消费者洞察'', ''数据洞察'', ''生意参谋'', ''数据银行'', ''店铺运营推广'', ''电商数据分析'', ''京东数坊'', ''法定休假''', 'https://q.yingjiesheng.com/jobdetail/153041433.html?property', 15000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176468.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '杭州', 8000, '上海欧泛实业', 
            '''民营'', ''少于50人'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''数据科学与大数据技术'', ''计算机科学与技术'', ''英语'', ''数据分析'', ''电商数据分析'', ''数据分析模型'', ''计算机科学'', ''统计学'', ''python'', ''ai'', ''sql'', ''编程'', ''跨境电商'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游''', 'https://q.yingjiesheng.com/jobdetail/154344407.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师(BI开发)', '宁波', 10000, '宁波凯越国际贸易', 
            '''民营'', ''1000-5000人'', ''贸易/进出口''', '''在校生/应届生'', ''本科'', ''计算机'', ''数据库'', ''sql'', ''文档编写'', ''数学'', ''报表'', ''资料整理'', ''etl'', ''建模'', ''数据仓库''', 'https://q.yingjiesheng.com/jobdetail/152161921.html?property', 13000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('现代流通板块-物流管理', '杭州', 10500, '杭州钢铁集团', 
            '''国企'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''办公软件'', ''运价'', ''仓储'', ''数据分析'', ''物流'', ''运输合同'', ''运输价格'', ''仓库管理''', 'https://q.yingjiesheng.com/jobdetail/151243172.html?property', 13000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176448.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗', '上海', 7250, '上海融玉汽车集团', 
            '''民营'', ''150-500人'', ''汽车''', '''1年'', ''大专'', ''excel'', ''数据分析'', ''统计'', ''分析报告'', ''运营策略'', ''数据敏感'', ''数据透视表'', ''汽车金融'', ''数据提取'', ''数据指标体系'', ''做五休二''', 'https://q.yingjiesheng.com/jobdetail/141460171.html?property', 7500, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '兰州', 7500, '甘肃金瑞鸿盛网络服务', 
            '''民营'', ''50-150人'', ''互联网/电子商务''', '''无需经验'', ''大专''', 'https://q.yingjiesheng.com/jobdetail/153702698.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('金佰利--电商数据分析师（三方）', '上海', 12500, '上海奥维思市场营销服务', 
            '''外资（非欧美）'', ''10000人以上'', ''公关/市场推广/会展''', '''1年及以上'', ''本科'', ''数据分析'', ''ps'', ''广告投放'', ''数据支持'', ''英文读写'', ''数据模型'', ''活动复盘'', ''竞争策略'', ''数据分析模型'', ''商业数据分析'', ''五险一金'', ''专业培训'', ''法定节假日'', ''节日福利''', 'https://q.yingjiesheng.com/jobdetail/154118721.html?property', 15000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176486.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（汽车行业）', '广州', 10500, '广东广信通信服务', 
            '''国企'', ''5000-10000人'', ''通信/电信运营、增值服务''', '''1年及以上'', ''本科'', ''统计学'', ''数据分析'', ''数据支撑'', ''数据敏感'', ''分析报告'', ''数据提取'', ''数据监控'', ''决策树'', ''运营分析报告'', ''在职培训'', ''文娱活动''', 'https://q.yingjiesheng.com/jobdetail/154170816.html?property', 12000, 9000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '贵阳', 7500, '贵州玉珏网络技术服务', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''网络工程'', ''计算机'', ''数据分析'', ''excel'', ''通信'', ''数据统计'', ''写作'', ''数据挖掘'', ''宣讲'', ''网络技术'', ''网络工程'', ''五险一金'', ''员工旅游'', ''交通补贴'', ''定期体检'', ''年终奖金''', 'https://q.yingjiesheng.com/jobdetail/154533875.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Planning Analyst (数据分析师)', '上海', 15000, '安靠封装测试（上海）', 
            '''外资（欧美）'', ''5000-10000人'', ''电子技术/半导体/集成电路''', '''无需经验'', ''本科'', ''python''', 'https://q.yingjiesheng.com/jobdetail/154288711.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176478.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('产品研发工程师', '马鞍山', 11500, '宝武特种冶金', 
            '''国企'', ''采掘业/冶炼''', '''在校生/应届生'', ''本科'', ''冶金工程'', ''金属材料工程'', ''材料'', ''钢铁冶金'', ''大数据'', ''央企平台'', ''大国重器'', ''使命产品'', ''企业年金'', ''综合保险''', 'https://q.yingjiesheng.com/jobdetail/153682918.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务分析', '广州', 11500, '安利（中国）日用品', 
            '''外资（非欧美）'', ''快速消费品(食品、饮料、化妆品)''', '''1年'', ''本科'', ''金融数学''', 'https://q.yingjiesheng.com/jobdetail/154298587.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析-AE', '上海', 8500, '上海迈睿数智营销服务', 
            '''外资（欧美）'', ''1000-5000人'', ''多元化业务集团公司''', '''1-2年'', ''本科'', ''英语'', ''数据分析'', ''excel'', ''汽车行业'', ''crm'', ''英语读写'', ''数据提取'', ''报告制作'', ''数据优化'', ''helpdesk'', ''深度分析'', ''做五休二''', 'https://q.yingjiesheng.com/jobdetail/153823256.html?property', 9000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176483.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('统计分析及系统管理', '深圳', 7500, '京北方信息技术股份有限公司BPO', 
            '''民营'', ''10000人以上'', ''计算机服务(系统、数据服务、维修)''', '''1年及以上'', ''大专'', ''计算机'', ''数据分析'', ''sql'', ''金融'', ''归档'', ''数学'', ''系统测试'', ''资料整理'', ''数据挖掘'', ''放款'', ''节日礼物礼金''', 'https://q.yingjiesheng.com/jobdetail/154272456.html?property', 8000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('助理化学分析工程师', '深圳', 18750, '深圳市卓力能技术', 
            '''民营'', ''电子技术/半导体/集成电路''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150401885.html?property', 25000, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176457.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('2024企管管培生（北京）', '北京', 8500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''经济学'', ''人力资源管理'', ''人力资源管理'', ''数据分析'', ''战略规划'', ''企业管理'', ''绩效管理体系'', ''招聘管理''', 'https://q.yingjiesheng.com/jobdetail/153773373.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BI数据分析专员', '广州', 7500, '广州市瑞琦老爹服饰', 
            '''民营'', ''50-150人'', ''服装/纺织/皮革''', '''无需经验'', ''大专'', ''销售'', ''数据分析'', ''excel'', ''sql'', ''服装行业'', ''研发'', ''数据管理'', ''战略规划'', ''分析'', ''devops'', ''绩效奖金'', ''加班费'', ''下午茶''', 'https://q.yingjiesheng.com/jobdetail/154481806.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析员', '苏州', 5500, '苏州松尚食品', 
            '''民营'', ''150-500人'', ''快速消费品(食品、饮料、化妆品)''', '''1年'', ''大专'', ''数学'', ''财务'', ''统计分析'', ''生产数据''', 'https://q.yingjiesheng.com/jobdetail/149359228.html?property', 6000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176461.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据管理岗', '宜昌', 9583, '湖北宜化集团', 
            '''国企'', ''石油/化工/矿产/地质''', '''在校生/应届生'', ''本科'', ''计算机'', ''大数据'', ''sql'', ''信息管理'', ''数学'', ''数据仓库'', ''it'', ''人工智能''', 'https://q.yingjiesheng.com/jobdetail/153307220.html?property', 12500, 6666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员', '上海', 6000, '英德知市场咨询（上海）', 
            '''合资'', ''50-150人'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科'', ''数据统计''', 'https://q.yingjiesheng.com/jobdetail/86405693.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '深圳', 16000, '深圳普瑞赛思检测科技', 
            '''民营'', ''150-500人'', ''检测，认证''', '''在校生/应届生'', ''硕士'', ''提供住宿''', 'https://q.yingjiesheng.com/jobdetail/150698512.html?property', 20000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176484.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商品企划（云锦）', '南京', 8500, '锦泓时装集团', 
            '''民营'', ''服装/纺织/皮革''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/151828563.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '太原', 6500, '太原育龙腾飞科技', 
            '''民营'', ''少于50人'', ''计算机服务(系统、数据服务、维修)''', '''无需经验'', ''本科'', ''oracle'', ''数据分析'', ''面试包住宿'', ''提供住宿'', ''学历提升基金''', 'https://q.yingjiesheng.com/jobdetail/150939083.html?property', 7000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('2024企管管培生（武汉）', '武汉', 8500, '九州通医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''经济学'', ''人力资源管理'', ''人力资源管理'', ''数据分析'', ''战略规划'', ''企业管理'', ''绩效管理体系'', ''招聘管理''', 'https://q.yingjiesheng.com/jobdetail/150476267.html?property', 10000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176443.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习', '南通', 3100, '前程无忧校园', 
            '''外资（非欧美）'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154479779.html?property', 3100, 3100);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（商业分析方向）', '上海', 14583, '上海第一财经传媒', 
            '''国企'', ''1000-5000人'', ''影视/媒体/艺术/文化传播''', '''1年及以上'', ''本科'', ''数据分析'', ''运维'', ''报告撰写'', ''arcgis'', ''研究报告'', ''商业分析'', ''地理信息'', ''经济金融'', ''逻辑分析'', ''总结分析''', 'https://q.yingjiesheng.com/jobdetail/152996636.html?property', 16666, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('统计分析实习生（广告分公司）', '广州', 3000, '广东广州日报传媒', 
            '''已上市'', ''1000-5000人'', ''影视/媒体/艺术/文化传播''', '''在校生/应届生'', ''本科'', ''统计学类'', ''财务会计类'', ''mysql'', ''办公软件'', ''数据分析'', ''excel'', ''会计'', ''财务管理'', ''office'', ''统计'', ''数据审核'', ''金融数学''', 'https://q.yingjiesheng.com/jobdetail/154435843.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176480.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('助理数据分析师', '苏州', 10000, '大健云仓科技（苏州）', 
            '''外资（欧美）'', ''150-500人'', ''互联网/电子商务''', '''1年及以上'', ''本科'', ''英语'', ''excel'', ''sql'', ''物流'', ''电商'', ''成本分析'', ''理工科'', ''仓储'', ''供应链'', ''cet_4'', ''英文文献'', ''集体***''', 'https://q.yingjiesheng.com/jobdetail/154164293.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析员', '北京', 10000, '河北开诚绽放信息科技', 
            '''民营'', ''通信/电信/网络设备''', '''无需经验'', ''本科'', ''英语'', ''数据支持'', ''数据分析'', ''数据统计分析'', ''系统流程'', ''单双轮休''', 'https://q.yingjiesheng.com/jobdetail/146556637.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗', '西安', 7000, '亿维融智软件科技（北京）有限公司西安分', 
            '''合资'', ''少于50人'', ''计算机软件''', '''无需经验'', ''本科'', ''java'', ''数据库'', ''sql'', ''编程'', ''计算机应用'', ''数据采集'', ''数据可视化'', ''数理统计'', ''业务监控'', ''数据分析报告''', 'https://q.yingjiesheng.com/jobdetail/154137530.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176464.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('伊利2024年校招-电商数据分析培训生（总部）', '北京', 14000, '内蒙古伊利实业集团', 
            '''已上市'', ''10000人以上'', ''快速消费品(食品、饮料、化妆品)''', '''无需经验'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150843278.html?property', 15000, 13000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('会计管培生', '盐城', 6000, '金光纸业（中国）投资', 
            '''外资（非欧美）'', ''印刷/包装/造纸''', '''在校生/应届生'', ''本科'', ''大数据与财务管理'', ''大数据与会计'', ''会计核算'', ''统计分析'', ''会计报表''', 'https://q.yingjiesheng.com/jobdetail/154380993.html?property', 6500, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师（城市研究方向）', '上海', 15000, '上海第一财经传媒', 
            '''国企'', ''1000-5000人'', ''影视/媒体/艺术/文化传播''', '''无需经验'', ''本科'', ''数据分析'', ''运维'', ''数据可视化'', ''报告撰写'', ''arcgis'', ''研究报告'', ''数字化'', ''成果输出'', ''python'', ''分析''', 'https://q.yingjiesheng.com/jobdetail/153933739.html?property', 18000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176469.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '北京', 20000, '万宝盛华企业管理咨询（上海）有限公司北京分', 
            '''外资（欧美）'', ''500-1000人'', ''专业服务(咨询、人力资源、财会)''', '''无需经验'', ''本科'', ''英语'', ''mysql'', ''excel'', ''tableau'', ''python''', 'https://q.yingjiesheng.com/jobdetail/139639128.html?property', 25000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '宁波', 4500, '华强方特（宁波）文化旅游发展', 
            '''民营'', ''500-1000人'', ''酒店/旅游''', '''1年及以上'', ''大专'', ''计算机'', ''经济'', ''统计'', ''台账'', ''信息'', ''安全库存'', ''库存周转'', ''经营数据'', ''数理'', ''资料汇总''', 'https://q.yingjiesheng.com/jobdetail/153690948.html?property', 5000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('营销培训专员（浙江省）', '南京', 6458, '昆明华润圣火药业', 
            '''国企'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''培训'', ''培训计划'', ''产品知识培训'', ''用药指导'', ''培训数据''', 'https://q.yingjiesheng.com/jobdetail/153983240.html?property', 7083, 5833);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176456.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '银川', 6000, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数据分析'', ''excel'', ''财务'', ''金融'', ''编程'', ''经济'', ''统计'', ''经营管理'', ''项目策划'', ''经营分析''', 'https://q.yingjiesheng.com/jobdetail/152965595.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理', '重庆', 3600, '重庆旺米会计服务', 
            '''民营'', ''50-150人'', ''计算机软件''', '''在校生/应届生'', ''大专'', ''5天/周'', ''excel'', ''数学'', ''数据统计'', ''数据收集'', ''数据模型'', ''数理统计'', ''数据体系'', ''商业数据分析'', ''数据库结构'', ''五险一金'', ''员工旅游'', ''餐饮补贴'', ''定期体检'', ''年终奖金''', 'https://q.yingjiesheng.com/jobdetail/152597256.html?property', 3600, 3600);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('星云知库-招采管理岗（北京）', '北京', 7000, '广州保利商业物业发展', 
            '''国企'', ''物业管理/商业中心''', '''在校生/应届生'', ''本科'', ''经济统计学'', ''国际经济与贸易'', ''项目咨询'', ''数据支持'', ''成本控制'', ''采购''', 'https://q.yingjiesheng.com/jobdetail/152481338.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176485.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('NS管培生（经营分析）', '烟台', 7000, '中国平安人寿保险', 
            '''已上市'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''数据分析'', ''数据支持'', ''经营分析'', ''经营分析报告'', ''五险一金'', ''年终奖金'', ''餐饮补贴'', ''专业培训'', ''定期体检'', ''生日福利'', ''高温补贴''', 'https://q.yingjiesheng.com/jobdetail/152957214.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析建模工程师', '杭州', 27500, '前程无忧校园', 
            '''外资（非欧美）'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/154542119.html?property', 35000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员', '广州', 5000, '广州润泽供应链管理', 
            '''民营'', ''50-150人'', ''交通/运输/物流''', '''无需经验'', ''大专'', ''数据分析'', ''excel'', ''sql'', ''数据可视化'', ''数据清洗'', ''tableau'', ''数据共享'', ''数据处理'', ''跟踪数据'', ''分析数据''', 'https://q.yingjiesheng.com/jobdetail/152598585.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176445.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '北京', 9000, '北京外企人力资源服务', 
            '''国企'', ''10000人以上'', ''专业服务(咨询、人力资源、财会)''', '''1年及以上'', ''本科'', ''英语'', ''数据分析'', ''Excel熟练'', ''咨询公司'', ''国贸'', ''英文良好'', ''带薪年假'', ''带薪病假'', ''节假日福利''', 'https://q.yingjiesheng.com/jobdetail/153686544.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析', '重庆', 6500, '重庆朗聚科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''大专'', ''统计学'', ''普通话'', ''计算机'', ''sql'', ''数据结构'', ''数学'', ''统计'', ''大数据'', ''需求文档'', ''hadoop'', ''编程语言'', ''建模'', ''带薪年假'', ''高温补贴'', ''双休''', 'https://q.yingjiesheng.com/jobdetail/154016912.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('智慧应用工程师（博士）', '武汉', 29166, '中冶武勘工程技术', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''博士'', ''计算机科学与技术'', ''软件工程'', ''软件工程'', ''大数据'', ''架构设计'', ''人工智能'', ''技术选型'', ''编码实现''', 'https://q.yingjiesheng.com/jobdetail/150533673.html?property', 33333, 25000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176490.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '广州', 6500, '广州易察市场研究', 
            '''民营'', ''少于50人'', ''计算机服务(系统、数据服务、维修)''', '''无需经验'', ''本科'', ''分析'', ''数据处理'', ''统计'', ''大数据''', 'https://q.yingjiesheng.com/jobdetail/142284826.html?property', 7000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据挖掘(实习生）+双休+住宿', '青岛', 7500, '青岛资博互动信息技术', 
            '''民营'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''数据分析'', ''数据模型'', ''大数据分析'', ''数据仓库建模'', ''早九晚六''', 'https://q.yingjiesheng.com/jobdetail/151181417.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('策略研究员（实习生）', '上海', 7000, '上海皓晨投资', 
            '''民营'', ''少于50人'', ''金融/投资/证券''', '''在校生/应届生'', ''本科'', ''实习生'', ''数据'', ''金融'', ''物理'', ''统计'', ''数学'', ''计算机'', ''理工科'', ''交易'', ''C++''', 'https://q.yingjiesheng.com/jobdetail/128510420.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176488.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('高级数据分析师—今日头条', '北京', 22500, '字节跳动', 
            '''民营'', ''10000人以上'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''六险一金'', ''用户过亿'', ''免费三餐'', ''租房补贴''', 'https://q.yingjiesheng.com/jobdetail/120102550.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '广州', 6500, '广州易察市场研究', 
            '''民营'', ''少于50人'', ''计算机服务(系统、数据服务、维修)''', '''无需经验'', ''本科'', ''需求分析'', ''解决方案'', ''数据支持'', ''五险一金'', ''绩效奖金'', ''弹性工作''', 'https://q.yingjiesheng.com/jobdetail/153383853.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('材料分析员', '昆明', 6300, '中国通用技术（集团）控股', 
            '''国企'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''材料成型及控制工程'', ''金属材料工程'', ''化学分析'', ''物理分析'', ''材料''', 'https://q.yingjiesheng.com/jobdetail/152355381.html?property', 7300, 5300);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176475.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('初级数据分析师（沈阳）', '沈阳', 6000, '上海六坊信息科技', 
            '''民营'', ''少于50人'', ''计算机软件''', '''1年及以上'', ''本科'', ''数据分析'', ''教育'', ''sql'', ''数学'', ''大数据'', ''统计分析'', ''数据收集'', ''数据支持''', 'https://q.yingjiesheng.com/jobdetail/154328464.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电商数据分析专员', '宁波', 4999, '宁波果壳电子商务', 
            '''民营'', ''1000-5000人'', ''互联网/电子商务''', '''在校生/应届生'', ''本科'', ''数据处理'', ''excel'', ''数据分析'', ''数据敏感'', ''数据支持'', ''电商''', 'https://q.yingjiesheng.com/jobdetail/137726442.html?property', 5833, 4166);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '无锡', 6000, '海澜之家集团', 
            '''已上市'', ''10000人以上'', ''服装/纺织/皮革''', '''无需经验'', ''本科'', ''数据分析'', ''数据运营''', 'https://q.yingjiesheng.com/jobdetail/134893922.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT技术类管培生（工作地：昆山）', '昆山', 12499, '江苏杰士德精密工业', 
            '''民营'', ''仪器仪表/工业自动化''', '''在校生/应届生'', ''本科'', ''网络工程'', ''电子与计算机工程'', ''计算机'', ''测试'', ''金蝶'', ''通信'', ''需求分析'', ''需求调研'', ''软件开发'', ''IT''', 'https://q.yingjiesheng.com/jobdetail/154176492.html?property', 16666, 8333);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('检测分析工程师', '上海', 6000, '上海建科集团', 
            '''国企'', ''建筑/建材/工程''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150237626.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理', '阜阳', 4250, '安徽云通天下电子信息技术', 
            '''民营'', ''少于50人'', ''计算机服务(系统、数据服务、维修)''', '''1年及以上'', ''本科'', ''数据分析'', ''分析报告'', ''数据支持'', ''数据导出'', ''周末双休'', ''生日福利'', ''等''', 'https://q.yingjiesheng.com/jobdetail/154441755.html?property', 5000, 3500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359031.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '厦门', 9500, '硕橙（厦门）科技', 
            '''创业公司'', ''50-150人'', ''计算机服务(系统、数据服务、维修)''', '''无需经验'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/116693191.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '无锡', 7083, '海澜智云科技', 
            '''民营'', ''150-500人'', ''多元化业务集团公司''', '''无需经验'', ''本科'', ''数据'', ''分析'', ''数据处理'', ''数据挖掘'', ''统计'', ''数据分析师''', 'https://q.yingjiesheng.com/jobdetail/139135961.html?property', 8333, 5833);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '佛山', 9000, '广东海洋卫浴', 
            '''民营'', ''150-500人'', ''家居/室内设计/装潢''', '''1年'', ''本科'', ''经济学'', ''统计学'', ''计算机'', ''金融'', ''统计数据'', ''统计分析'', ''统计'', ''大数据挖掘'', ''python'', ''住房补贴'', ''社会保险''', 'https://q.yingjiesheng.com/jobdetail/139684460.html?property', 12000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359030.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师 (MJ002102)', '成都', 13500, '极米科技', 
            '''民营'', ''1000-5000人'', ''计算机硬件''', '''在校生/应届生'', ''本科'', ''业务分析'', ''五险一金''', 'https://q.yingjiesheng.com/jobdetail/153780417.html?property', 15000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '上海', 9000, '安利（中国）日用品', 
            '''外资（欧美）'', ''1000-5000人'', ''快速消费品(食品、饮料、化妆品)''', '''在校生/应届生'', ''本科'', ''营运数据'', ''维度分析'', ''数据洞察'', ''周末双休''', 'https://q.yingjiesheng.com/jobdetail/154199342.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('策略运营实习生（商分方向）', '北京', 6000, '美团', 
            '''已上市'', ''10000人以上'', ''互联网/电子商务''', '''无需经验''', 'https://q.yingjiesheng.com/jobdetail/154548912.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359032.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据标注开发实习生（沈阳）', '沈阳', 3750, '亚信科技(中国)', 
            '''民营'', ''通信/电信运营、增值服务''', '''在校生/应届生'', ''本科'', ''开发/研发''', 'https://q.yingjiesheng.com/jobdetail/153803898.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生', '北京', 6600, '北京清能互联科技', 
            '''民营'', ''150-500人'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''5天/周·4个月'', ''计算机'', ''java'', ''c++'', ''编程'', ''数学'', ''数据挖掘'', ''数据清洗'', ''电气工程'', ''特征分析'', ''python''', 'https://q.yingjiesheng.com/jobdetail/151613429.html?property', 6600, 6600);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '嘉兴', 5750, '嘉兴市索贝进出口', 
            '''民营'', ''50-150人'', ''贸易/进出口''', '''无需经验'', ''本科'', ''统计学'', ''计算机'', ''数据分析'', ''sql'', ''数据收集'', ''数据报表'', ''数据驱动'', ''决策支持'', ''统计学'', ''数据分析报告'', ''数据科学'', ''五险一金'', ''员工旅游'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''定期体检'', ''文体活动'', ''弹性工作''', 'https://q.yingjiesheng.com/jobdetail/154492184.html?property', 6500, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359036.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '广州', 8000, '上海新炬网络信息技术', 
            '''已上市'', ''1000-5000人'', ''计算机服务(系统、数据服务、维修)''', '''1年'', ''本科'', ''数据分析'', ''excel'', ''可视化工具''', 'https://q.yingjiesheng.com/jobdetail/149796267.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '上海', 7000, '上海飞羽环保科技', 
            '''民营'', ''少于50人'', ''环保''', '''1年'', ''本科'', ''英语'', ''数学'', ''算法'', ''大数据分析'', ''统计分析'', ''维度分析'', ''mysql'', ''软件开发''', 'https://q.yingjiesheng.com/jobdetail/130191817.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据应用分析工程师', '黄石', 5750, '超颖电子电路', 
            '''外资（非欧美）'', ''1000-5000人'', ''电子技术/半导体/集成电路''', '''无需经验'', ''本科'', ''数据统计分析'', ''数据呈现'', ''统计学'', ''免费住宿'', ''转正加薪'', ''其它福利'', ''法定加班费''', 'https://q.yingjiesheng.com/jobdetail/149941954.html?property', 7000, 4500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359037.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '扬州', 5000, '万得信息技术', 
            '''民营'', ''1000-5000人'', ''计算机软件''', '''无需经验'', ''本科'', ''计算机'', ''数据库'', ''数据分析'', ''excel'', ''财务'', ''金融'', ''经济'', ''数学'', ''统计'', ''互联网''', 'https://q.yingjiesheng.com/jobdetail/151703389.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析员', '重庆', 7500, '重庆旺米会计服务', 
            '''民营'', ''50-150人'', ''计算机软件''', '''无需经验'', ''本科'', ''数据分析'', ''excel'', ''sql'', ''mysql数据库'', ''数据可视化'', ''图表'', ''运营报表'', ''数据提供'', ''方差分析'', ''vba编程'', ''五险一金'', ''员工旅游'', ''餐饮补贴'', ''定期体检'', ''年终奖金''', 'https://q.yingjiesheng.com/jobdetail/152597426.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359033.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('软件开发工程师', '广州', 10000, '广州市虎头电池集团', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科'', ''计算机'', ''设计师'', ''软件'', ''数据对接'', ''编程语言'', ''系统分析师'', ''技术文档'', ''软硬件对接'', ''五险二金'', ''免费工服'', ''节假日福利'', ''住房补贴''', 'https://q.yingjiesheng.com/jobdetail/153826382.html?property', 12500, 7500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('职教数据分析员', '成都', 7000, '四川华夏博康教育科技', 
            '''民营'', ''少于50人'', ''教育/培训/院校''', '''无需经验'', ''本科'', ''分析'', ''统计'', ''数据收集整理'', ''数据搜集'', ''数据分析'', ''数学'', ''数据统计分析'', ''汇总分析'', ''模型搭建'', ''可视化'', ''带薪事假'', ''双休''', 'https://q.yingjiesheng.com/jobdetail/144475759.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('部门助理-数据分析方向', '上海', 7000, '安永华明会计师事务所（特殊普通合伙）上海分所', 
            '''合资'', ''会计/审计''', '''在校生/应届生'', ''本科'', ''医药销售'', ''财务'', ''数据分析'', ''sql'', ''金融'', ''英语四级'', ''tableau'', ''vlookup'', ''powerbi'', ''管理咨询''', 'https://q.yingjiesheng.com/jobdetail/150683580.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359038.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电商数据分析(J10022)', '广州', 6500, '广州广颖创网络科技', 
            '''民营'', ''500-1000人'', ''互联网/电子商务''', '''无需经验'', ''本科'', ''数据分析'', ''excel'', ''统计'', ''数据支持'', ''报告制作'', ''销售数据统计'', ''统计报表'', ''运营数据'', ''带薪年假'', ''五险一金'', ''绩效奖金'', ''节日福利'', ''专业培训'', ''团队活动'', ''年终奖金'', ''周末双休'', ''包吃'', ''包住宿''', 'https://q.yingjiesheng.com/jobdetail/153270044.html?property', 7000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('产品数据分析', '宁波', 7000, '宁波傲文进出口', 
            '''民营'', ''50-150人'', ''贸易/进出口''', '''无需经验'', ''本科'', ''sql'', ''python'', ''数据库'', ''数据分析'', ''电商数据分析'', ''产品数据分析'', ''数据分析助理''', 'https://q.yingjiesheng.com/jobdetail/140055116.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('外贸财务专员', '南通', 8000, '江苏东成机电工具', 
            '''民营'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''财务管理'', ''财务'', ''word'', ''价格管理'', ''数据统计'', ''sap'', ''办公软件''', 'https://q.yingjiesheng.com/jobdetail/150300579.html?property', 9000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359034.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务专员（青岛）', '苏州', 7000, '苏州欧圣电气', 
            '''外资（欧美）'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''财务管理'', ''会计学'', ''英语'', ''财务'', ''财务管理'', ''英语6级'', ''资金预算'', ''财务软件'', ''财务报表'', ''费用分析''', 'https://q.yingjiesheng.com/jobdetail/152834022.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('星云知库-市场拓展岗（北京）', '北京', 7000, '广州保利商业物业发展', 
            '''国企'', ''物业管理/商业中心''', '''在校生/应届生'', ''本科'', ''市场营销'', ''物业管理'', ''市场分析'', ''项目拓展'', ''项目外拓'', ''业务拓展''', 'https://q.yingjiesheng.com/jobdetail/152481306.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Planning Data Analyst 计划数据分析师', '苏州', 11500, '基美电子（苏州）', 
            '''外资（欧美）'', ''1000-5000人'', ''电子技术/半导体/集成电路''', '''1-4年'', ''本科'', ''数据'', ''分析'', ''统计'', ''sql'', ''大数据''', 'https://q.yingjiesheng.com/jobdetail/137503892.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('IT咨询顾问-数据分析方向(J13528)', '上海', 8000, '上海汉得信息技术', 
            '''已上市'', ''10000人以上'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''统计'', ''信息化服务'', ''现场交付''', 'https://q.yingjiesheng.com/jobdetail/153359035.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务专员（杭州）', '苏州', 7000, '苏州欧圣电气', 
            '''外资（欧美）'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''财务管理'', ''会计学'', ''英语'', ''财务'', ''财务管理'', ''英语6级'', ''资金预算'', ''财务软件'', ''财务报表'', ''费用分析''', 'https://q.yingjiesheng.com/jobdetail/152834023.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('计划员（江苏省）', '淮安', 6500, '深圳市理士新能源发展', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科'', ''工商企业管理'', ''产能负荷分析'', ''文科'', ''物流管理''', 'https://q.yingjiesheng.com/jobdetail/150985446.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师 五险一金', '潍坊', 7500, '山东途易商贸', 
            '''民营'', ''150-500人'', ''互联网/电子商务''', '''1年'', ''本科'', ''python'', ''统计'', ''数学'', ''数据分析'', ''excel'', ''供应链'', ''spss'', ''数据分析报告'', ''office'', ''不定期团建'', ''饮品提供''', 'https://q.yingjiesheng.com/jobdetail/150939791.html?property', 10000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('平台数据运营', '苏州', 11500, '大健云仓科技（苏州）', 
            '''外资（欧美）'', ''150-500人'', ''互联网/电子商务''', '''1年及以上'', ''本科'', ''数据分析'', ''excel'', ''数学'', ''统计'', ''数据挖掘'', ''数据分析报告'', ''python''', 'https://q.yingjiesheng.com/jobdetail/153115240.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '深圳', 11500, '上海微创软件', 
            '''民营'', ''计算机软件''', '''1年及以上'', ''本科'', ''英语'', ''计算机'', ''数据库'', ''数据分析'', ''excel'', ''sql'', ''英语'', ''编程'', ''数学'', ''供应链管理'', ''英语六级'', ''五险一金'', ''专业培训'', ''弹性工作'', ''绩效奖金'', ''年终奖金'', ''定期体检''', 'https://q.yingjiesheng.com/jobdetail/153149174.html?property', 13000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 13500, '合肥聚鼎信息咨询', 
            '''合资'', ''500-1000人'', ''专业服务(咨询、人力资源、财会)''', '''无需经验'', ''本科'', ''市场'', ''经济'', ''商业分析'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/129275291.html?property', 15000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务推动岗', '杭州', 5000, '浙江省交通投资集团', 
            '''国企'', ''多元化业务集团公司''', '''在校生/应届生'', ''本科'', ''保险'', ''英语'', ''保险'', ''金融'', ''经营数据分析'', ''业务管理'', ''业务推动'', ''业务'', ''业务发展''', 'https://q.yingjiesheng.com/jobdetail/150745150.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务专员（苏州）', '苏州', 7000, '苏州欧圣电气', 
            '''外资（欧美）'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''财务管理'', ''会计学'', ''英语'', ''财务'', ''财务管理'', ''英语6级'', ''资金预算'', ''财务软件'', ''财务报表'', ''费用分析''', 'https://q.yingjiesheng.com/jobdetail/152834020.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('国内市场策划专员', '广州', 10000, '广州市虎头电池集团', 
            '''民营'', ''新能源''', '''在校生/应届生'', ''本科'', ''活动策划'', ''excel'', ''市场营销'', ''市场调研'', ''营销'', ''工商管理'', ''ppt'', ''分析报告'', ''五险二金'', ''住房补贴'', ''节假日福利''', 'https://q.yingjiesheng.com/jobdetail/153826441.html?property', 12500, 7500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析 (MJ015408)', '宁波', 6000, '宁波杉杉奥莱跨境贸易', 
            '''民营'', ''150-500人'', ''贸易/进出口''', '''在校生/应届生'', ''本科'', ''数据分析'', ''销售数据分析'', ''进销存数据''', 'https://q.yingjiesheng.com/jobdetail/147536952.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '常州', 5500, '杭州品通互联科技', 
            '''民营'', ''500-1000人'', ''互联网/电子商务''', '''无需经验'', ''本科'', ''数据分析'', ''excel'', ''理科'', ''统计学''', 'https://q.yingjiesheng.com/jobdetail/153043776.html?property', 7000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('财务专员（郑州）', '苏州', 7000, '苏州欧圣电气', 
            '''外资（欧美）'', ''机械/设备/重工''', '''在校生/应届生'', ''本科'', ''财务管理'', ''会计学'', ''英语'', ''财务'', ''财务管理'', ''英语6级'', ''资金预算'', ''财务软件'', ''财务报表'', ''费用分析''', 'https://q.yingjiesheng.com/jobdetail/152834021.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员', '广州', 8750, '江西希布信息服务', 
            '''民营'', ''150-500人'', ''通信/电信/网络设备''', '''无需经验'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/141132827.html?property', 9500, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师', '上海', 30000, '交银金融科技', 
            '''国企'', ''150-500人'', ''金融/投资/证券''', '''1年及以上'', ''硕士'', ''数据分析'', ''统计'', ''大数据'', ''数据挖掘'', ''商业分析'', ''数据模型设计'', ''数据挖掘模型''', 'https://q.yingjiesheng.com/jobdetail/130178465.html?property', 40000, 20000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '无锡', 6500, '江苏红豆实业', 
            '''已上市'', ''1000-5000人'', ''服装/纺织/皮革''', '''无需经验'', ''本科'', ''文体活动''', 'https://q.yingjiesheng.com/jobdetail/143166699.html?property', 7000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('研发类-电池数据分析助理工程师（校招）', '长沙', 11500, '湖南德赛电池', 
            '''国企'', ''150-500人'', ''新能源''', '''在校生/应届生'', ''本科'', ''计算机'', ''大数据平台'', ''数据分析'', ''数据平台搭建'', ''sql'', ''python'', ''检测''', 'https://q.yingjiesheng.com/jobdetail/150087710.html?property', 15000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BI大数据助理/应届生（提供食宿）', '深圳', 6500, '深圳市蔚佳莱科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''本科'', ''办公软件'', ''互联网'', ''五险一金'', ''免费班车'', ''餐饮补贴'', ''专业培训'', ''定期体检''', 'https://q.yingjiesheng.com/jobdetail/154539306.html?property', 7500, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析师', '长沙', 9500, '贵州瀚溯信息咨询服务', 
            '''民营'', ''通信/电信/网络设备''', '''无需经验'', ''本科'', ''数据库'', ''数据提取'', ''数据处理''', 'https://q.yingjiesheng.com/jobdetail/154420770.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('研究员（大数据分析处理）', '深圳', 9583, '深圳市住房研究会', 
            '''非营利组织'', ''少于50人'', ''政府/公共事业''', '''无需经验'', ''本科'', ''数据分析'', ''sql'', ''ppt'', ''建模'', ''hive'', ''职级晋升'', ''考察'', ''资格审查'', ''大数据处理'', ''政府部门'', ''做五休二''', 'https://q.yingjiesheng.com/jobdetail/154063548.html?property', 12500, 6666);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('工程采购经理', '天津', 10000, '华海智汇技术', 
            '''民营'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''船舶与海洋工程'', ''工程管理'', ''数据分析'', ''采购'', ''合同签署'', ''工程管理'', ''评估'', ''评标'', ''机电'', ''询价'', ''中长期激励'', ''津贴补助''', 'https://q.yingjiesheng.com/jobdetail/153433353.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理', '长沙', 6500, '贵州鹏莱信息咨询服务', 
            '''民营'', ''150-500人'', ''计算机服务(系统、数据服务、维修)''', '''1年'', ''本科'', ''sql'', ''python'', ''数据库'', ''可视化'', ''bi'', ''hadoop'', ''大数据'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/140385714.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('大数据分析师', '南昌', 9500, '贵州瀚溯信息咨询服务', 
            '''民营'', ''通信/电信/网络设备''', '''无需经验'', ''本科'', ''数据库'', ''数据提取'', ''数据处理''', 'https://q.yingjiesheng.com/jobdetail/154346923.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BI数据分析师/应届生岗', '深圳', 6500, '深圳市云时代软件', 
            '''民营'', ''计算机软件''', '''无需经验'', ''本科'', ''excel'', ''word'', ''数据支持'', ''电脑办公软件'', ''数据统计分析'', ''数据监控'', ''pdf'', ''指标监控'', ''运营分析报告'', ''报表体系''', 'https://q.yingjiesheng.com/jobdetail/153635514.html?property', 8000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('体系专员（浙江省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''数据分析'', ''文案写作'', ''能力评估'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210073.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('业务管培生（分销方向-上海）', '上海', 9500, '上海建发致新医疗科技集团', 
            '''国企'', ''1000-5000人'', ''医疗设备/器械''', '''在校生/应届生'', ''本科'', ''基础医学'', ''生物医学'', ''运营'', ''业务拓展'', ''医疗器械'', ''流通服务平台'', ''数据分析'', ''客户信息调查'', ''六险一金''', 'https://q.yingjiesheng.com/jobdetail/151166731.html?property', 11000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理', '贵阳', 6000, '贵州鹏莱信息咨询服务', 
            '''民营'', ''150-500人'', ''计算机服务(系统、数据服务、维修)''', '''1年'', ''本科'', ''sql'', ''python'', ''数据库'', ''bi'', ''数据分析''', 'https://q.yingjiesheng.com/jobdetail/140362726.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('助理研究员（仪器分析）', '珠海', 7000, '丽珠医药集团', 
            '''民营'', ''医疗设备/器械''', '''在校生/应届生'', ''本科''', 'https://q.yingjiesheng.com/jobdetail/150771478.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（湖北省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210085.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据运营', '广州', 15000, '广东南方网络信息科技', 
            '''国企'', ''150-500人'', ''计算机软件''', '''无需经验'', ''本科'', ''计算机'', ''数据分析'', ''运营'', ''数学'', ''统计'', ''数据统计'', ''平台运营'', ''数据治理'', ''统计工具'', ''数据探查''', 'https://q.yingjiesheng.com/jobdetail/153112926.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员', '深圳', 7500, '深圳市索爱无线互联科技', 
            '''民营'', ''150-500人'', ''电子技术/半导体/集成电路''', '''1年'', ''本科'', ''计算机'', ''数据分析'', ''数据仓库'', ''数据收集'', ''数据支持'', ''数据可视化'', ''可视化'', ''数据驱动'', ''定期体检'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''员工旅游'', ''五险一金''', 'https://q.yingjiesheng.com/jobdetail/152693682.html?property', 9000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('BI数据分析', '佛山', 10500, '广东省袁记食品集团', 
            '''民营'', ''1000-5000人'', ''餐饮业''', '''1年'', ''本科'', ''excel'', ''财务'', ''sql'', ''市场营销'', ''word'', ''office'', ''数学'', ''统计'', ''powerpoint'', ''算法'', ''企业年金'', ''工会活动''', 'https://q.yingjiesheng.com/jobdetail/151693865.html?property', 14000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（山西省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210088.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员', '广州', 6500, '广东广信通信服务', 
            '''国企'', ''5000-10000人'', ''通信/电信/网络设备''', '''1年及以上'', ''本科'', ''统计学'', ''计算机'', ''办公软件'', ''数据分析'', ''excel'', ''sql'', ''word'', ''ppt'', ''数学'', ''分析报告'', ''写作'', ''带薪年假'', ''节日福利''', 'https://q.yingjiesheng.com/jobdetail/153898416.html?property', 7000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析工程师', '广州', 6000, '宜通世纪科技', 
            '''已上市'', ''10000人以上'', ''通信/电信运营、增值服务''', '''1年及以上'', ''本科'', ''数据分析'', ''hive'', ''oracle'', ''数据挖掘'', ''数据挖掘算法''', 'https://q.yingjiesheng.com/jobdetail/138590770.html?property', 7000, 5000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('助理大数据分析师', '北京', 8000, '北京居家科技', 
            '''民营'', ''50-150人'', ''计算机软件''', '''无需经验'', ''本科'', ''统计学'', ''数据分析'', ''sql'', ''数学'', ''编程语言'', ''数据收集'', ''数据挖掘'', ''数据可视化'', ''tableau''', 'https://q.yingjiesheng.com/jobdetail/154536159.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（湖南省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210086.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗 (MJ002396)', '佛山', 7000, '中国太平洋财产保险股份有限公司华南运营中心', 
            '''国企'', ''500-1000人'', ''保险''', '''无需经验'', ''本科'', ''计算机'', ''办公软件'', ''sql'', ''数学'', ''理赔'', ''大数据'', ''客户服务'', ''matlab'', ''人工智能'', ''数据挖掘'', ''包三餐''', 'https://q.yingjiesheng.com/jobdetail/154044099.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析岗', '武汉', 5000, '湖北行大道供应链管理', 
            '''民营'', ''150-500人'', ''交通/运输/物流''', '''无需经验'', ''本科'', ''计算机'', ''数据分析'', ''excel'', ''sql'', ''统计'', ''数据整理'', ''数据可视化'', ''业务分析'', ''tableau'', ''数据驱动'', ''免住宿费''', 'https://q.yingjiesheng.com/jobdetail/152919369.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析师助理', '合肥', 5000, '安徽鹏玖科技', 
            '''民营'', ''50-150人'', ''电子技术/半导体/集成电路''', '''无需经验'', ''本科'', ''计算机'', ''数据库'', ''数据分析'', ''财务'', ''会计'', ''经济'', ''数学'', ''统计'', ''etl'', ''数据可视化'', ''五险一金'', ''专业培训'', ''绩效奖金'', ''年终奖金'', ''免费住宿'', ''餐饮补贴''', 'https://q.yingjiesheng.com/jobdetail/153183734.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（江苏省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210083.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据专员', '昆明', 5000, '云南吴氏嘉美医疗美容医院集团', 
            '''民营'', ''500-1000人'', ''医疗/护理/卫生''', '''1年'', ''本科'', ''数据统计'', ''社保五险'', ''带薪培训'', ''免费中晚餐''', 'https://q.yingjiesheng.com/jobdetail/126673057.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析高级专员', '上海', 9500, '烟台欣和企业食品', 
            '''外资（欧美）'', ''1000-5000人'', ''快速消费品(食品、饮料、化妆品)''', '''1年及以上'', ''本科'', ''电商数据分析'', ''线上营销''', 'https://q.yingjiesheng.com/jobdetail/153949109.html?property', 12000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（安徽省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210084.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据挖掘 国企核心岗位', '佛山', 8124, '中国太平洋财产保险股份有限公司华南运营中心', 
            '''国企'', ''500-1000人'', ''保险''', '''无需经验'', ''本科'', ''机器人技术'', ''人工智能'', ''数据'', ''分析'', ''大数据'', ''数据处理'', ''数据挖掘'', ''数据分析师'', ''统计'', ''国企编制'', ''重点项目''', 'https://q.yingjiesheng.com/jobdetail/125456473.html?property', 9166, 7083);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析培训生（仓储运营方向）', '惠州', 6000, '创颖峻网络科技（深圳）', 
            '''外资（非欧美）'', ''500-1000人'', ''互联网/电子商务''', '''无需经验'', ''本科'', ''统计学'', ''计算机'', ''数学'', ''大数据'', ''财务会计'', ''统计学'', ''五险一金'', ''员工旅游'', ''年终奖金'', ''定期体检'', ''节日福利'', ''带薪假期''', 'https://q.yingjiesheng.com/jobdetail/154330993.html?property', 8000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('助理数据分析师专员', '深圳', 6000, '深圳世联行集团', 
            '''已上市'', ''10000人以上'', ''房地产''', '''1年'', ''本科'', ''计算机'', ''数据分析'', ''excel'', ''sql'', ''数学'', ''统计分析'', ''建模'', ''数据采集'', ''数据分析处理'', ''数据维护''', 'https://q.yingjiesheng.com/jobdetail/151354938.html?property', 6500, 5500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（陕西省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210087.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('客户服务数据分析实习生', '佛山', 3000, '中国太平洋财产保险股份有限公司华南运营中心', 
            '''国企'', ''500-1000人'', ''保险''', '''在校生/应届生'', ''本科'', ''数据'', ''分析'', ''大数据'', ''数据挖掘'', ''统计'', ''数据分析师'', ''包三餐''', 'https://q.yingjiesheng.com/jobdetail/138284690.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('Bi数据分析师', '上海', 13500, '上海旺旺食品集团', 
            '''外资（非欧美）'', ''10000人以上'', ''快速消费品(食品、饮料、化妆品)''', '''1年及以上'', ''本科'', ''大数据''', 'https://q.yingjiesheng.com/jobdetail/131466621.html?property', 15000, 12000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('电商数据分析专员', '广州', 7000, '广州沃芙科技', 
            '''民营'', ''150-500人'', ''服装/纺织/皮革''', '''1年及以上'', ''本科'', ''数据分析'', ''统计分析'', ''excel'', ''五险一金'', ''员工旅游'', ''绩效奖金'', ''定期体检'', ''下午茶'', ''定期团建''', 'https://q.yingjiesheng.com/jobdetail/154358298.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（浙江省）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210080.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生', '兰州', 3000, '北京艾瑞数智科技', 
            '''民营'', ''计算机软件''', '''无需经验'', ''本科'', ''统计学'', ''普通话'', ''数据库'', ''sql'', ''数据统计'', ''统计学'', ''专业培训'', ''双休''', 'https://q.yingjiesheng.com/jobdetail/154347851.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('制剂-研发分析员', '台州', 8000, '浙江天宇药业', 
            '''民营'', ''制药/生物工程''', '''在校生/应届生'', ''本科'', ''药学'', ''药物制剂''', 'https://q.yingjiesheng.com/jobdetail/146709287.html?property', 10000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析主管', '上海', 13000, '三养食品（上海）', 
            '''外资（非欧美）'', ''150-500人'', ''快速消费品(食品、饮料、化妆品)''', '''无需经验'', ''本科'', ''办公软件'', ''excel'', ''word'', ''ppt'', ''数据收集'', ''费用管理'', ''报表分析'', ''业务决策'', ''过程跟进'', ''分析洞察'', ''五险一金'', ''补充医疗保险'', ''员工旅游'', ''定期体检'', ''福利假'', ''下午茶'', ''年终奖金''', 'https://q.yingjiesheng.com/jobdetail/153485514.html?property', 16000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('人力资源专员（宁波）', '宁波', 7250, '浙江帅康电气', 
            '''民营'', ''家具/家电/玩具/礼品''', '''在校生/应届生'', ''本科'', ''人力资源管理'', ''数据分析'', ''人力资源'', ''能力评估'', ''成长计划'', ''学习地图''', 'https://q.yingjiesheng.com/jobdetail/152210082.html?property', 8000, 6500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析专员(J14016)', '上海', 10000, '太平洋房屋', 
            '''外资（非欧美）'', ''5000-10000人'', ''房地产''', '''无需经验'', ''本科'', ''数据分析'', ''excel'', ''powerpoint'', ''运营维护''', 'https://q.yingjiesheng.com/jobdetail/153160049.html?property', 12000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析助理', '广州', 7000, '广东现代国际市场研究', 
            '''民营'', ''150-500人'', ''专业服务(咨询、人力资源、财会)''', '''在校生/应届生'', ''本科'', ''数据'', ''分析'', ''数据挖掘'', ''统计''', 'https://q.yingjiesheng.com/jobdetail/136274232.html?property', 8000, 6000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('校招职位-产品经理', '上海', 18750, '商飞智能技术', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''本科'', ''产品设计'', ''产品管理'', ''产品规划'', ''竞品分析'', ''产品策略''', 'https://q.yingjiesheng.com/jobdetail/152631386.html?property', 25000, 12500);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '苏州', 9000, '唯荷（苏州）数据服务', 
            '''外资（欧美）'', ''10000人以上'', ''外包服务''', '''1年及以上'', ''本科'', ''软件工程'', ''英语'', ''英语'', ''数据分析'', ''云计算'', ''B2B'', ''powerBI'', ''Excel'', ''Data'', ''英文'', ''SQL'', ''透视表'', ''定时团建''', 'https://q.yingjiesheng.com/jobdetail/149369020.html?property', 10000, 8000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('校招职位 - 产品经理（智能开发）', '上海', 21249, '商飞智能技术', 
            '''国企'', ''通信/电信/网络设备''', '''在校生/应届生'', ''硕士'', ''产品设计'', ''需求分析'', ''交互设计'', ''市场调研''', 'https://q.yingjiesheng.com/jobdetail/152352731.html?property', 23333, 19166);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析', '重庆', 5000, '重庆华侨城实业发展有限公司欢乐谷旅游分', 
            '''国企'', ''1000-5000人'', ''多元化业务集团公司''', '''1年'', ''本科'', ''数据库'', ''提供食宿'', ''季节补贴''', 'https://q.yingjiesheng.com/jobdetail/141179275.html?property', 6000, 4000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析实习生', '杭州', 3750, '浙江天正信息科技', 
            '''民营'', ''150-500人'', ''计算机软件''', '''在校生/应届生'', ''大专'', ''数据处理''', 'https://q.yingjiesheng.com/jobdetail/139275134.html?property', 4500, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('实习生数据', '苏州', 3000, '苏州城方信息技术', 
            '''民营'', ''50-150人'', ''计算机软件''', '''在校生/应届生'', ''本科'', ''5天/周·2个月'', ''中文'', ''计算机'', ''项目管理'', ''编程语言'', ''算法'', ''人工智能'', ''数据支持'', ''数据可视化'', ''分析'', ''数据'', ''数据处理'', ''园区五险一金''', 'https://q.yingjiesheng.com/jobdetail/151733603.html?property', 3000, 3000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('光学检测工艺工程师（LZ）', '柳州', 15000, '联合汽车电子', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150273031.html?property', 20000, 10000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('数据分析 数据运营 双休 正式', '深圳', 8000, '中南国际服务外包（深圳）', 
            '''民营'', ''500-1000人'', ''专业服务(咨询、人力资源、财会)''', '''1年及以上'', ''本科'', ''普通话'', ''计算机'', ''办公软件'', ''数据分析'', ''excel'', ''sql'', ''开发'', ''word'', ''ppt'', ''大数据'', ''crm'', ''年轻团队'', ''过节费'', ''其他福利等''', 'https://q.yingjiesheng.com/jobdetail/153761411.html?property', 9000, 7000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('新能源匹配工程师（电力电子）(SH)', '上海', 22500, '联合汽车电子', 
            '''合资'', ''汽车零配件''', '''在校生/应届生'', ''硕士''', 'https://q.yingjiesheng.com/jobdetail/150273110.html?property', 30000, 15000);
    

    INSERT INTO job_positions (name, position, money, corporation_name, trait, demand, url, max_money, min_money)
    VALUES ('商业分析-商品策略', '北京', 37500, '美团', 
            '''已上市'', ''10000人以上'', ''互联网/电子商务''', '''无需经验''', 'https://q.yingjiesheng.com/jobdetail/154506911.html?property', 50000, 25000);
    