# 数据库连接
import pymysql
from dbutils.pooled_db import PooledDB

class MySql(object):
    def __init__(self):
        self.POOL = PooledDB(
            creator=pymysql,
            maxconnections=6,
            mincached=2,
            maxcached=5,
            maxshared=3,
            blocking=True,
            maxusage=None,
            setsession=[],
            ping=0,
            host='127.0.0.1',
            port=3306,
            user='root',
            password='123456',  # 修改为您的数据库密码
            database='recruitment',
            charset='utf8'
        )

    # 创建用户表
    def create_users_table(self):
        conn = self.POOL.connection()
        cursor = conn.cursor()
        try:
            sql = """
            CREATE TABLE IF NOT EXISTS users (
                id INT AUTO_INCREMENT PRIMARY KEY,
                username VARCHAR(80) UNIQUE NOT NULL,
                password_hash VARCHAR(255) NOT NULL,
                email VARCHAR(120) NOT NULL,
                role VARCHAR(20) NOT NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
            """
            cursor.execute(sql)
            conn.commit()
        except Exception as e:
            print(f"创建用户表失败: {e}")
            conn.rollback()
        finally:
            cursor.close()
            conn.close()

    # 添加新用户
    def add_user(self, username, password_hash, email, role):
        conn = self.POOL.connection()
        cursor = conn.cursor()
        try:
            sql = """
            INSERT INTO users (username, password_hash, email, role)
            VALUES (%s, %s, %s, %s)
            """
            cursor.execute(sql, (username, password_hash, email, role))
            conn.commit()
            return True
        except Exception as e:
            print(f"添加用户失败: {e}")
            conn.rollback()
            return False
        finally:
            cursor.close()
            conn.close()

    # 检查用户名是否存在
    def check_username_exists(self, username):
        conn = self.POOL.connection()
        cursor = conn.cursor()
        try:
            sql = "SELECT id FROM users WHERE username = %s"
            cursor.execute(sql, (username,))
            result = cursor.fetchone()
            return result is not None
        finally:
            cursor.close()
            conn.close()

    # 获取用户信息
    def get_user(self, username):
        conn = self.POOL.connection()
        cursor = conn.cursor(pymysql.cursors.DictCursor)
        try:
            sql = "SELECT * FROM users WHERE username = %s"
            cursor.execute(sql, (username,))
            return cursor.fetchone()
        finally:
            cursor.close()
            conn.close()

if __name__ == "__main__":
    # 初始化数据库
    sql = MySql()
    # 创建用户表
    sql.create_users_table()
    print("数据库初始化完成")
