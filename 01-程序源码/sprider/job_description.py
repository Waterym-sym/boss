from DrissionPage import ChromiumOptions, SessionPage, ChromiumPage
import pandas as pd
import json
import time
import random
import os
from concurrent.futures import ThreadPoolExecutor, as_completed
from queue import Queue
from threading import Lock
import requests
from urllib.parse import urlparse
from pathlib import Path

def load_custom_config():
    """加载自定义配置"""
    config_path = os.path.join(os.path.dirname(__file__), 'custom_config.json')
    with open(config_path, 'r', encoding='utf-8') as f:
        return json.load(f)

def get_city_district_codes():
    """获取城市和地区代码列表"""
    config = load_custom_config()
    city_districts = []
    
    for city_name, city_info in config['cities'].items():
        city_code = city_info['code']
        # 添加城市级别的代码
        city_districts.append({
            'city_name': city_name,
            'district_name': city_name,
            'city_code': city_code,
            'district_code': None
        })
        # 添加地区级别的代码
        for district_name, district_code in city_info['districts'].items():
            city_districts.append({
                'city_name': city_name,
                'district_name': district_name,
                'city_code': city_code,
                'district_code': district_code
            })
    
    return city_districts

def get_position_codes():
    """获取职位代码列表和名称"""
    config = load_custom_config()
    position_codes = []
    position_names = []
    
    for category, positions in config['positions'].items():
        for name, code in positions.items():
            position_names.append(f"{category}-{name}")
            position_codes.append(code)
    
    return position_names, position_codes

def json_read_city():
    # 打开 JSON 文件并读取数据
    c_id = []
    with open('D:\专升本数科23\毕业设计\ZB23030T0125+水永明\boss_job_spider_flask_nb2022\sprider\city_id.json', 'r', encoding='utf-8') as file:
        data = json.load(file)
    # 提取省级单位及其编号
    province_list = [[province, list(details.keys())[0]] for province, details in data.items()]
    for i in province_list:
        c_id.append(i[1])
    return c_id

def json_read_p():
    # 打开 JSON 文件并读取数据
    position_names = []
    position_codes = []
    with open(r'D:\专升本数科23\毕业设计\ZB23030T0125+水永明\boss_job_spider_flask_nb2022\sprider\job_name.json', 'r', encoding='utf-8') as file:
        data = json.load(file)
        for _, subdomains in data.items():
            for _, subdomain_info in subdomains.items():
                for _, jobs in subdomain_info.items():
                    for _, job_info in jobs.items():
                        for job_title, job_code in job_info.items():
                            position_names.append(job_title)
                            position_codes.append(job_code)
    return position_names, position_codes

def check_login_status(driver):
    """检查是否已经登录"""
    try:
        driver.get("https://www.zhipin.com/web/geek/recommend")
        time.sleep(3)
        
        if "推荐职位" in driver.html:
            print("检测到已登录状态！")
            return True
        return False
    except Exception as e:
        print(f"检查登录状态时发生错误: {str(e)}")
        return False

def handle_login(driver):
    """处理登录流程"""
    # 首先检查是否已经登录
    if check_login_status(driver):
        return True
        
    print("未检测到登录状态，正在打开登录页面...")
    driver.get("https://www.zhipin.com/web/user/?ka=header-login")
    print("请在60秒内完成扫码登录...")
    time.sleep(60)  # 等待60秒让用户扫码登录
    
    # 再次验证登录状态
    if check_login_status(driver):
        return True
    else:
        print("登录可能未完成，请检查登录状态！")
        return False

def get_job_detail(driver, job_id):
    """获取职位详细信息"""
    try:
        url = f"https://www.zhipin.com/job_detail/{job_id}.html"
        driver.get(url)
        time.sleep(random.uniform(2, 3))  # 增加等待时间确保页面加载
        
        # 获取职位描述
        job_desc = driver.ele('.job-detail-section', timeout=5)
        job_desc_text = job_desc.text.strip() if job_desc else "未找到职位描述"
        
        # 获取工作经验要求
        experience = driver.ele('.job-primary .tag-list', timeout=5)
        experience_text = experience.text.strip() if experience else "未知"

        # 获取福利待遇
        welfare_tags = []
        try:
            # 打印当前页面URL，用于调试
            
            # 获取页面HTML内容
            html_content = driver.html
            
            # 使用正则表达式直接从HTML中提取福利标签
            import re
            # 匹配两种可能的结构
            patterns = [
                r'<div class="tag-all job-tags">(.*?)</div>',
                r'<div class="job-tags">(.*?)</div>'
            ]
            
            for pattern in patterns:
                matches = re.findall(pattern, html_content, re.DOTALL)
                if matches:
                    for match in matches:
                        # 提取span标签中的文本
                        span_pattern = r'<span[^>]*?>(.*?)</span>'
                        spans = re.findall(span_pattern, match)
                        welfare_tags.extend([tag.strip() for tag in spans if tag.strip()])
                    if welfare_tags:
                        break
            
            # 如果正则表达式方法失败，尝试使用选择器
            if not welfare_tags:
                # 尝试多个选择器
                selectors = [
                    '.tag-all.job-tags span',
                    '.job-tags span',
                    'div[class*="job-tags"] span'
                ]
                
                for selector in selectors:
                    welfare_elems = driver.eles(selector, timeout=2)
                    if welfare_elems:
                        welfare_tags = [tag.text.strip() for tag in welfare_elems if tag.text.strip()]
                        if welfare_tags:
                            break
            
            
            if not welfare_tags:
                if '<div class="tag-all job-tags">' in html_content:
                    # 打印包含福利待遇的HTML片段
                    start_idx = html_content.find('<div class="tag-all job-tags">')
                    if start_idx != -1:
                        end_idx = html_content.find('</div>', start_idx) + 6
                        print(html_content[start_idx:end_idx])
                
        except Exception as e:
            print(f"获取福利待遇时发生错误: {str(e)}")

        # 获取发布时间
        update_time = "未知"
        time_elem = driver.ele('.gray', timeout=2)
        if time_elem:
            update_time = time_elem.text.replace('页面更新时间：', '').strip()
        
        return job_desc_text, experience_text, welfare_tags, update_time
    except Exception as e:
        print(f"获取职位描述时发生错误: {str(e)}\n错误类型: {type(e)}\n错误详情: {e.__traceback__}")
        return "获取描述失败", "获取经验要求失败", [], "未知"

def get_job_list(driver, city_info, position):
    """获取职位列表
    Args:
        driver: 浏览器驱动
        city_info: 包含城市和地区信息的字典
        position: 职位代码
    """
    try:
        base_url = f"https://www.zhipin.com/web/geek/job"
        params = [f"city={city_info['city_code']}"]
        
        # 如果有地区代码，添加地区参数
        if city_info['district_code']:
            params.append(f"district={city_info['district_code']}")
        
        # 添加职位参数
        params.append(f"position={position}")
        
        # 构建完整URL
        url = f"{base_url}?{'&'.join(params)}"
        
        print(f"正在爬取: {city_info['city_name']}-{city_info['district_name']} 的职位信息")
        print(f"请求URL: {url}")
        
        driver.listen.start('/wapi/zpgeek/search/joblist.json')
        driver.get(url)
        resp = driver.listen.wait()
        time.sleep(random.uniform(0.5, 1))
        
        # 确保返回的是字符串格式的JSON
        if isinstance(resp.response.body, dict):
            return json.dumps(resp.response.body)
        return resp.response.body
    except Exception as e:
        print(f"获取职位列表时发生错误: {str(e)}")
        return None

def main():
    # 初始化参数
    start = 0  # 起始职位索引
    end = None   # 结束职位索引，设为None表示获取所有职位
    max_jobs = 10  # 设置最大爬取职位数量
    save_interval = 10  # 每爬取10条数据保存一次
    
    # 获取城市和地区信息
    city_districts = get_city_district_codes()
    position_names, position_codes = get_position_codes()
    
    # 初始化ChromiumPage
    co = ChromiumOptions()
    co.set_argument('--disable-blink-features=AutomationControlled')
    driver = ChromiumPage(co)
    
    # 处理登录
    if not handle_login(driver):
        print("登录失败，程序退出")
        return
    
    # 创建数据存储目录
    os.makedirs('job_descriptions', exist_ok=True)
    
    # 遍历每个城市和地区
    for city_info in city_districts:
        # 遍历每个职位
        for i, (position_name, position_code) in enumerate(zip(position_names, position_codes)):
            if end is not None and i >= end:
                break
                
            if i < start:
                continue
            
            # 构建文件名
            filename = f"job_descriptions/{city_info['city_name']}_{city_info['district_name']}_{position_name}.json"
            
            # 如果文件已存在，跳过
            if os.path.exists(filename):
                print(f"文件 {filename} 已存在，跳过")
                continue
            
            try:
                # 获取职位列表
                job_list = get_job_list(driver, city_info, position_code)
                if not job_list:
                    print(f"未获取到职位列表数据，跳过: {position_name}")
                    continue
                
                # 解析职位列表
                jobs_data = []
                try:
                    job_items = json.loads(job_list) if isinstance(job_list, str) else job_list
                    
                    if 'zpData' in job_items and 'jobList' in job_items['zpData']:
                        jobs = job_items['zpData']['jobList']
                        print(f"获取到 {len(jobs)} 个职位信息")
                        
                        for idx, job in enumerate(jobs):
                            if idx >= max_jobs:
                                break
                                
                            job_id = job.get('encryptJobId', '')
                            if not job_id:
                                continue
                                
                            # 获取职位详细信息
                            desc, exp, welfare, update_time = get_job_detail(driver, job_id)
                            
                            # 构建职位数据
                            job_data = {
                                'job_id': job_id,
                                'position_name': job.get('jobName', ''),
                                'salary': job.get('salaryDesc', ''),
                                'company_name': job.get('brandName', ''),
                                'city': city_info['city_name'],
                                'district': city_info['district_name'],
                                'experience': exp,
                                'education': job.get('jobDegree', ''),
                                'company_type': job.get('brandIndustry', ''),
                                'company_size': job.get('brandScaleName', ''),
                                'description': desc,
                                'welfare': welfare,
                                'update_time': update_time
                            }
                            
                            jobs_data.append(job_data)
                            print(f"已处理第 {idx + 1} 个职位: {job_data['position_name']}")
                            
                            # 每save_interval条数据保存一次
                            if len(jobs_data) % save_interval == 0:
                                with open(filename, 'w', encoding='utf-8') as f:
                                    json.dump(jobs_data, f, ensure_ascii=False, indent=2)
                                print(f"已保存 {len(jobs_data)} 条数据到 {filename}")
                    else:
                        print(f"职位列表数据格式不正确: {job_items}")
                        
                except json.JSONDecodeError as e:
                    print(f"JSON解析错误: {str(e)}")
                    print(f"原始数据: {job_list[:200]}...")  # 只打印前200个字符
                    continue
                
                # 保存最终数据
                if jobs_data:
                    with open(filename, 'w', encoding='utf-8') as f:
                        json.dump(jobs_data, f, ensure_ascii=False, indent=2)
                    print(f"已保存 {len(jobs_data)} 条职位数据到 {filename}")
                else:
                    print(f"未获取到有效的职位数据: {position_name}")
                
            except Exception as e:
                print(f"处理职位 {position_name} 时发生错误: {str(e)}")
                continue
            
            # 随机延时，避免请求过于频繁
            time.sleep(random.uniform(2, 4))
    
    driver.quit()
    print("爬取完成！")

if __name__ == "__main__":
    main() 