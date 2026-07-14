import pymysql
import logging

# 配置日志
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def test_connection():
    try:
        connection = pymysql.connect(
            host='localhost',
            user='root',
            password='123456',
            charset='utf8mb4'
        )
        
        if connection:
            db_info = connection.get_server_info()
            logger.info(f"已连接到MySQL服务器，版本: {db_info}")
            
            # 创建数据库
            cursor = connection.cursor()
            cursor.execute("CREATE DATABASE IF NOT EXISTS salary_prediction")
            logger.info("数据库 'salary_prediction' 创建成功")
            
            # 切换到salary_prediction数据库
            cursor.execute("USE salary_prediction")
            
            # 创建表
            create_table_query = """
            CREATE TABLE IF NOT EXISTS salary_data (
                id INT AUTO_INCREMENT PRIMARY KEY,
                job_title VARCHAR(100) NOT NULL,
                city VARCHAR(50) NOT NULL,
                district VARCHAR(50) NOT NULL,
                education_level VARCHAR(20) NOT NULL,
                work_years INT NOT NULL,
                company_type VARCHAR(50) NOT NULL,
                company_size VARCHAR(50) NOT NULL,
                industry VARCHAR(50) NOT NULL,
                avg_salary DECIMAL(10, 2) NOT NULL,
                min_salary DECIMAL(10, 2) NOT NULL,
                max_salary DECIMAL(10, 2) NOT NULL,
                predicted_salary DECIMAL(10, 2) NULL,
                is_training BOOLEAN DEFAULT TRUE,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                INDEX idx_job_title (job_title),
                INDEX idx_city (city),
                INDEX idx_education (education_level),
                INDEX idx_industry (industry)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
            """
            cursor.execute(create_table_query)
            logger.info("表 'salary_data' 创建成功")
            
            connection.commit()
            
    except Exception as e:
        logger.error(f"连接数据库时出错: {e}")
    finally:
        if 'connection' in locals() and connection:
            cursor.close()
            connection.close()
            logger.info("MySQL连接已关闭")

if __name__ == "__main__":
    test_connection() 