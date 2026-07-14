import pandas as pd
from sqlalchemy import create_engine, text
from db_config import get_db_config
import logging

def check_data():
    """检查数据库中的数据情况"""
    # 配置日志
    logging.basicConfig(
        level=logging.INFO,
        format='%(asctime)s - %(levelname)s - %(message)s'
    )
    logger = logging.getLogger(__name__)
    
    try:
        # 获取数据库配置
        config = get_db_config()
        
        # 创建数据库引擎
        engine = create_engine(
            config['url'],
            **config['engine_config']
        )
        
        # 执行查询
        with engine.connect() as conn:
            # 1. 基本统计信息
            query = text("""
            SELECT 
                COUNT(*) as total_records,
                COUNT(DISTINCT job_title) as unique_jobs,
                COUNT(DISTINCT city) as unique_cities,
                COUNT(DISTINCT company_name) as unique_companies,
                AVG(avg_salary) as avg_salary,
                MIN(avg_salary) as min_salary,
                MAX(avg_salary) as max_salary
            FROM cleaned_jobs
            WHERE avg_salary > 0
            """)
            result = conn.execute(query).fetchone()
            
            logger.info("数据基本统计:")
            logger.info(f"总记录数: {result.total_records}")
            logger.info(f"不同职位数: {result.unique_jobs}")
            logger.info(f"不同城市数: {result.unique_cities}")
            logger.info(f"不同公司数: {result.unique_companies}")
            logger.info(f"平均薪资: {result.avg_salary:.2f}")
            logger.info(f"最低薪资: {result.min_salary}")
            logger.info(f"最高薪资: {result.max_salary}")
            
            # 2. 城市分布
            query = text("""
            SELECT city, COUNT(*) as count
            FROM cleaned_jobs
            GROUP BY city
            ORDER BY count DESC
            LIMIT 10
            """)
            results = conn.execute(query).fetchall()
            
            logger.info("\n城市分布 (Top 10):")
            for row in results:
                logger.info(f"{row.city}: {row.count}")
                
            # 3. 职位分布
            query = text("""
            SELECT job_title, COUNT(*) as count
            FROM cleaned_jobs
            GROUP BY job_title
            ORDER BY count DESC
            LIMIT 10
            """)
            results = conn.execute(query).fetchall()
            
            logger.info("\n职位分布 (Top 10):")
            for row in results:
                logger.info(f"{row.job_title}: {row.count}")
                
            # 4. 薪资区间分布
            query = text("""
            SELECT 
                CASE 
                    WHEN avg_salary <= 5000 THEN '0-5k'
                    WHEN avg_salary <= 10000 THEN '5k-10k'
                    WHEN avg_salary <= 15000 THEN '10k-15k'
                    WHEN avg_salary <= 20000 THEN '15k-20k'
                    WHEN avg_salary <= 30000 THEN '20k-30k'
                    ELSE '30k+'
                END as salary_range,
                COUNT(*) as count
            FROM cleaned_jobs
            WHERE avg_salary > 0
            GROUP BY salary_range
            ORDER BY 
                CASE salary_range
                    WHEN '0-5k' THEN 1
                    WHEN '5k-10k' THEN 2
                    WHEN '10k-15k' THEN 3
                    WHEN '15k-20k' THEN 4
                    WHEN '20k-30k' THEN 5
                    ELSE 6
                END
            """)
            results = conn.execute(query).fetchall()
            
            logger.info("\n薪资区间分布:")
            for row in results:
                logger.info(f"{row.salary_range}: {row.count}")
                
    except Exception as e:
        logger.error(f"检查数据失败: {str(e)}")

if __name__ == "__main__":
    check_data() 