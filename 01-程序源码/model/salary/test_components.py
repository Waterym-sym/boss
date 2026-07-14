# 测试组件
import pandas as pd
import numpy as np
from model.salary.enhanced_data_processor import EnhancedSalaryDataProcessor
from model.salary.enhanced_model_trainer import EnhancedModelTrainer, EnhancedSalaryPredictor, ModelMonitor
from model.salary.gradient_boosting_models import GradientBoostingEnsemble
import logging
import os
from sklearn.metrics import mean_squared_error, r2_score
from sklearn.model_selection import train_test_split, cross_val_score, GridSearchCV
from sklearn.linear_model import LinearRegression, Ridge, Lasso, ElasticNet
from sklearn.ensemble import RandomForestRegressor
from sklearn.svm import SVR
from sklearn.neural_network import MLPRegressor
from sklearn.preprocessing import StandardScaler
from sklearn.ensemble import AdaBoostRegressor
from sklearn.ensemble import GradientBoostingRegressor
from sklearn.ensemble import VotingRegressor
from sklearn.ensemble import StackingRegressor
from sklearn.tree import DecisionTreeRegressor
from sklearn.linear_model import HuberRegressor
from sklearn.linear_model import RANSACRegressor
from sklearn.linear_model import TheilSenRegressor
import warnings
from catboost import CatBoostRegressor
import xgboost as xgb
from sklearn.model_selection import train_test_split, cross_val_score, GridSearchCV
from sklearn.linear_model import RidgeCV
from model.salary.model_optimizer import ModelOptimizer
from model.salary.feature_optimizer import FeatureOptimizer

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    encoding='utf-8'  # 添加UTF-8编码支持
)
logger = logging.getLogger(__name__)

def generate_test_data(n_samples=1000):
    """生成测试数据"""
    np.random.seed(42)
    
    # 基础数据
    job_titles = ['软件工程师', '数据分析师', 'Python开发工程师', '前端工程师', '后端工程师',
                 'Java开发工程师', '算法工程师', '运维工程师', '测试工程师', 'AI工程师',
                 '全栈工程师', '数据库工程师', '网络工程师', '系统工程师', '安全工程师']
    cities = ['北京', '上海', '深圳', '广州', '杭州', '南京', '成都', '武汉', '西安', '苏州',
             '天津', '重庆', '长沙', '青岛', '厦门']
    districts = ['海淀', '朝阳', '浦东', '南山', '福田', '天河', '滨江', '玄武', '高新', '姑苏',
                '和平', '渝中', '岳麓', '市南', '思明']
    education_levels = ['本科', '硕士', '博士', '大专']
    experience_years = [1, 2, 3, 5, 7, 10, 15]
    company_types = ['外企', '国企', '民营', '创业', '上市公司', '合资企业']
    company_sizes = ['少于15人', '15-50人', '50-150人', '150-500人', '500-2000人', '2000人以上']
    industries = ['互联网', '金融', 'IT服务', '电商', '人工智能', '云计算', '区块链', '大数据',
                '物联网', '游戏', '教育', '医疗', '制造业', '咨询', '通信']
    
    # 生成随机数据
    data = {
        'job_title': np.random.choice(job_titles, n_samples),
        'city': np.random.choice(cities, n_samples),
        'district': np.random.choice(districts, n_samples),
        'education_level': np.random.choice(education_levels, n_samples),
        'work_years': np.random.choice(experience_years, n_samples),
        'company_type': np.random.choice(company_types, n_samples),
        'company_size': np.random.choice(company_sizes, n_samples),
        'industry': np.random.choice(industries, n_samples)
    }
    
    # 生成更真实的薪资数据
    base_salaries = {
        '本科': (8000, 25000),
        '硕士': (12000, 35000),
        '博士': (20000, 50000),
        '大专': (5000, 15000)
    }
    
    experience_multipliers = {
        1: (1.0, 1.2),
        2: (1.2, 1.4),
        3: (1.4, 1.6),
        5: (1.6, 1.8),
        7: (1.8, 2.0),
        10: (2.0, 2.5),
        15: (2.5, 3.0)
    }
    
    city_multipliers = {
        '北京': 1.3, '上海': 1.3, '深圳': 1.2, '广州': 1.2, '杭州': 1.1,
        '南京': 1.0, '成都': 0.9, '武汉': 0.9, '西安': 0.8, '苏州': 0.9,
        '天津': 0.8, '重庆': 0.8, '长沙': 0.8, '青岛': 0.8, '厦门': 0.9
    }
    
    min_salaries = []
    max_salaries = []
    
    for i in range(n_samples):
        edu = data['education_level'][i]
        exp = data['work_years'][i]
        city = data['city'][i]
        
        base_min, base_max = base_salaries[edu]
        exp_min, exp_max = experience_multipliers[exp]
        city_mult = city_multipliers[city]
        
        # 添加随机波动
        min_salary = int(base_min * exp_min * city_mult * (1 + np.random.uniform(-0.1, 0.1)))
        max_salary = int(base_max * exp_max * city_mult * (1 + np.random.uniform(-0.1, 0.1)))
        
        min_salaries.append(min_salary)
        max_salaries.append(max_salary)
    
    data['min_salary'] = min_salaries
    data['max_salary'] = max_salaries
    
    # 计算平均薪资
    data['avg_salary'] = (np.array(min_salaries) + np.array(max_salaries)) / 2
    
    # 生成关键词
    skills = {
        '软件工程师': ['Java', 'Spring', 'MySQL', 'Redis', 'Linux', 'Git'],
        '数据分析师': ['Python', 'SQL', 'Excel', 'Tableau', 'R', 'SPSS'],
        'Python开发工程师': ['Python', 'Django', 'Flask', 'MySQL', 'Redis', 'Linux'],
        '前端工程师': ['JavaScript', 'Vue', 'React', 'HTML', 'CSS', 'Webpack'],
        '后端工程师': ['Java', 'Spring', 'MySQL', 'Redis', 'Linux', 'Git'],
        'Java开发工程师': ['Java', 'Spring', 'MySQL', 'Redis', 'Linux', 'Git'],
        '算法工程师': ['Python', 'TensorFlow', 'PyTorch', 'OpenCV', 'Linux', 'Git'],
        '运维工程师': ['Linux', 'Shell', 'Docker', 'Kubernetes', 'Jenkins', 'Git'],
        '测试工程师': ['Python', 'Selenium', 'JMeter', 'TestNG', 'Jenkins', 'Git'],
        'AI工程师': ['Python', 'TensorFlow', 'PyTorch', 'OpenCV', 'Linux', 'Git'],
        '全栈工程师': ['JavaScript', 'Vue', 'Node.js', 'Python', 'MySQL', 'Redis'],
        '数据库工程师': ['MySQL', 'Redis', 'MongoDB', 'Oracle', 'Linux', 'Shell'],
        '网络工程师': ['TCP/IP', 'HTTP', 'Linux', 'Shell', 'Python', 'Git'],
        '系统工程师': ['Linux', 'Shell', 'Python', 'Docker', 'Kubernetes', 'Git'],
        '安全工程师': ['Linux', 'Python', 'Shell', 'Wireshark', 'Nmap', 'Git']
    }
    
    additional_skills = ['AWS', 'Azure', 'GCP', 'Nginx', 'Apache', 'RESTful',
                        'GraphQL', 'TypeScript', 'Rust', 'Go', 'C++', 'Scala']
    
    def generate_keywords(job_title):
        base_skills = skills.get(job_title, [])
        # 从基础技能中随机选择3-5个
        n_base = np.random.randint(3, 6)
        selected_base = np.random.choice(base_skills, n_base, replace=False)
        
        # 从额外技能中随机选择0-2个
        n_additional = np.random.randint(0, 3)
        selected_additional = np.random.choice(additional_skills, n_additional, replace=False)
        
        # 合并并打乱顺序
        all_skills = list(selected_base) + list(selected_additional)
        np.random.shuffle(all_skills)
        return ','.join(all_skills)
        
    data['keywords'] = [generate_keywords(job) for job in data['job_title']]
    
    # 创建DataFrame
    df = pd.DataFrame(data)
    
    # 对分类变量进行编码
    categorical_columns = ['job_title', 'city', 'district', 'education_level', 
                         'company_type', 'company_size', 'industry']
    for col in categorical_columns:
        df[f'{col}_encoded'] = pd.factorize(df[col])[0]
    
    # 选择用于训练的特征
    feature_columns = [col for col in df.columns if col.endswith('_encoded')]
    feature_columns.extend(['work_years'])
    
    X = df[feature_columns]
    y = df['avg_salary']
    
    return X, y

def test_data_processor():
    """测试数据处理器"""
    logger.info("测试数据处理器...")
    processor = EnhancedSalaryDataProcessor()
    
    # 生成测试数据
    test_data = generate_test_data(500)
    
    # 处理数据
    try:
        processor.df = test_data
        success = processor.preprocess_features()
        if not success:
            logger.error("特征预处理失败")
            return None, None
            
        X, y = processor.get_feature_matrix()
        if X is not None and y is not None:
            logger.info(f"数据处理成功: X shape = {X.shape}, y shape = {y.shape}")
            return X, y
        else:
            logger.error("特征矩阵生成失败")
            return None, None
    except Exception as e:
        logger.error(f"数据处理失败: {str(e)}")
        return None, None

def test_model_trainer(X, y):
    """测试模型训练器"""
    logger.info("测试模型训练器...")
    trainer = EnhancedModelTrainer()
    
    # 训练模型
    results = trainer.train_models(X, y)
    assert results is not None, "模型训练失败"
    
    logger.info("模型训练器测试通过")
    return trainer

def test_gradient_boosting():
    """测试梯度提升树模型"""
    logger.info("测试梯度提升树模型...")
    
    # 获取处理后的数据
    X, y = test_data_processor()
    if X is None or y is None:
        logger.error("无法获取测试数据")
        return None
    
    # 划分训练集和测试集
    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=0.2, random_state=42
    )
    logger.info(f"训练集大小: {X_train.shape}, 测试集大小: {X_test.shape}")
    
    # 训练模型
    try:
        model = GradientBoostingEnsemble()
        results = model.train_all_models(X_train, y_train)
        
        if results:
            logger.info("模型训练成功")
            
            # 在训练集上评估
            y_train_pred = model.predict(X_train)
            train_mse = mean_squared_error(y_train, y_train_pred)
            train_r2 = r2_score(y_train, y_train_pred)
            logger.info(f"训练集性能: MSE = {train_mse:.2f}, R2 = {train_r2:.4f}")
            
            # 在测试集上评估
            y_test_pred = model.predict(X_test)
            test_mse = mean_squared_error(y_test, y_test_pred)
            test_r2 = r2_score(y_test, y_test_pred)
            logger.info(f"测试集性能: MSE = {test_mse:.2f}, R2 = {test_r2:.4f}")
            
            # 计算过拟合程度
            r2_diff = train_r2 - test_r2
            logger.info(f"过拟合程度(训练集R2 - 测试集R2): {r2_diff:.4f}")
            
            # 获取特征重要性
            feature_importance = model.get_feature_importance(X.columns)
            if feature_importance:
                logger.info("特征重要性排序:")
                for feature in feature_importance[:5]:
                    logger.info(f"{feature['feature']}: {feature['importance']:.4f}")
            
            return results
    except Exception as e:
        logger.error(f"模型训练失败: {str(e)}")
        return None

def test_model_optimizer():
    """测试模型优化器"""
    logger.info("开始测试模型优化器...")
    
    # 生成测试数据
    X, y = generate_test_data(n_samples=500)
    
    # 检查数据
    logger.info("特征矩阵信息:")
    logger.info("形状: %s", str(X.shape))
    logger.info("特征列: %s", str(X.columns.tolist()))
    logger.info("数据类型:\n%s", X.dtypes)
    logger.info("目标变量统计:\n均值=%.2f\n标准差=%.2f\n最小值=%.2f\n最大值=%.2f",
               y.mean(), y.std(), y.min(), y.max())
    
    # 初始化模型优化器
    optimizer = ModelOptimizer()
    
    # 测试XGBoost优化
    logger.info("测试XGBoost优化...")
    best_params, best_score = optimizer.optimize_xgboost(X, y)
    logger.info("最佳参数: %s", str(best_params))
    logger.info("最佳得分: %s", str(best_score))
    
    if best_params is not None:
        # 测试特征重要性分析
        logger.info("\n测试特征重要性分析...")
        model = xgb.XGBRegressor(**best_params)
        model.fit(X, y)
        feature_importance = optimizer.analyze_feature_importance(model, X.columns)
        if feature_importance is not None:
            logger.info("特征重要性前10:")
            logger.info("\n%s", feature_importance.head(10))
        
        # 测试模型稳定性
        logger.info("\n测试模型稳定性...")
        stability_metrics = optimizer.check_model_stability(model, X, y)
        if stability_metrics is not None:
            logger.info("稳定性指标:")
            for metric, value in stability_metrics.items():
                logger.info("%s: %.4f", metric, value)
    
    logger.info("模型优化器测试完成")

def check_feature_correlation(X, y, threshold=0.8):
    """检查特征与目标变量的相关性，识别潜在的数据泄露"""
    logger.info("检查特征与目标变量的相关性...")
    
    # 确保X是DataFrame
    if not isinstance(X, pd.DataFrame):
        X = pd.DataFrame(X)
    
    # 合并特征和目标变量
    data = pd.concat([X, pd.Series(y, name='target')], axis=1)
    
    # 计算相关性
    correlations = data.corr()['target'].sort_values(ascending=False)
    
    # 输出高相关性特征
    high_corr_features = correlations[abs(correlations) > threshold]
    if len(high_corr_features) > 1:  # 排除目标变量自身
        logger.warning("发现潜在的数据泄露:")
        for feature, corr in high_corr_features.items():
            if feature != 'target':
                logger.warning(f"{feature}: {corr:.4f}")
    
    return high_corr_features

def remove_high_correlation_features(X, high_corr_features):
    """移除高相关性特征"""
    # 确保X是DataFrame
    if not isinstance(X, pd.DataFrame):
        X = pd.DataFrame(X)
    
    features_to_remove = [f for f in high_corr_features.index if f != 'target']
    if features_to_remove:
        logger.info(f"移除以下特征: {features_to_remove}")
        X_filtered = X.drop(columns=features_to_remove)
        return X_filtered.values
    return X.values

def enhance_features(X):
    """增强特征工程"""
    logger.info("执行特征增强...")
    
    # 将NumPy数组转换为DataFrame
    df = pd.DataFrame(X)
    
    # 创建新特征
    enhanced_features = pd.DataFrame()
    
    # 保留原始特征
    enhanced_features = df.copy()
    
    # 经验分桶
    if 'experience_bin_encoded' in df.columns:
        enhanced_features['experience_bin_2'] = np.floor(df['experience_bin_encoded'] / 2)
    else:
        enhanced_features['experience_bin_2'] = np.floor(df.iloc[:, -2] / 2)
    
    # 公司规模分桶
    if 'company_size_encoded' in df.columns:
        enhanced_features['company_size_3'] = np.floor(df['company_size_encoded'] / 3)
        enhanced_features['company_size_log'] = np.log1p(df['company_size_encoded'])
    else:
        enhanced_features['company_size_3'] = np.floor(df.iloc[:, -4] / 3)
        enhanced_features['company_size_log'] = np.log1p(df.iloc[:, -4])
    
    # 经验与学历交互
    if all(col in df.columns for col in ['experience_bin_encoded', 'education_level_encoded']):
        enhanced_features['exp_edu_interaction'] = df['experience_bin_encoded'] * df['education_level_encoded']
    else:
        enhanced_features['exp_edu_interaction'] = df.iloc[:, -2] * df.iloc[:, -1]
    
    # 城市等级与公司规模交互
    if all(col in df.columns for col in ['city_tier_encoded', 'company_size_encoded']):
        enhanced_features['city_size_interaction'] = df['city_tier_encoded'] * df['company_size_encoded']
    else:
        enhanced_features['city_size_interaction'] = df.iloc[:, -3] * df.iloc[:, -4]
    
    logger.info(f"特征数量: {enhanced_features.shape[1]}")
    logger.info(f"新增特征: {list(set(enhanced_features.columns) - set(df.columns))}")
    
    return enhanced_features.values

def test_additional_models(X, y):
    """测试额外的机器学习模型"""
    logger.info("测试额外的机器学习模型...")
    
    # 检查特征相关性
    high_corr_features = check_feature_correlation(X, y)
    
    # 移除高相关性特征
    X_filtered = remove_high_correlation_features(X, high_corr_features)
    
    # 增强特征
    X_enhanced = enhance_features(X_filtered)
    
    # 划分训练集和测试集
    X_train, X_test, y_train, y_test = train_test_split(
        X_enhanced, y, test_size=0.2, random_state=42
    )
    
    # 标准化数据
    scaler = StandardScaler()
    X_train_scaled = scaler.fit_transform(X_train)
    X_test_scaled = scaler.transform(X_test)
    
    # 添加交互特征
    X_train_with_interactions = add_interaction_features(X_train_scaled)
    X_test_with_interactions = add_interaction_features(X_test_scaled)
    
    # 定义所有模型
    models = {
        'xgboost': xgb.XGBRegressor(
            n_estimators=500,
            learning_rate=0.01,
            max_depth=3,
            min_child_weight=3,
            subsample=0.8,
            colsample_bytree=0.8,
            gamma=0.1,
            reg_alpha=1.0,
            reg_lambda=1.0,
            eval_metric='rmse',
            early_stopping_rounds=50,
            random_state=42
        ),
        'catboost': CatBoostRegressor(
            iterations=500,
            learning_rate=0.01,
            depth=4,
            l2_leaf_reg=5,
            loss_function='RMSE',
            eval_metric='RMSE',
            early_stopping_rounds=50,
            verbose=100,
            random_state=42
        ),
        'stacking': StackingRegressor(
            estimators=[
                ('xgb', xgb.XGBRegressor(
                    n_estimators=300,
                    learning_rate=0.01,
                    max_depth=3,
                    subsample=0.8,
                    reg_alpha=1.0,
                    reg_lambda=1.0,
                    random_state=42,
                    verbose=0
                )),
                ('cat', CatBoostRegressor(
                    iterations=300,
                    learning_rate=0.01,
                    depth=4,
                    l2_leaf_reg=5,
                    verbose=0,
                    random_state=42
                ))
            ],
            final_estimator=Ridge(alpha=1.0),
            cv=5,
            verbose=0
        )
    }
    
    # 定义线性模型及其参数网格
    linear_models = {
        'ridge': {
            'model': Ridge(random_state=42),
            'params': {
                'alpha': [0.01, 0.1, 0.5, 1.0, 2.0, 5.0, 10.0],
                'solver': ['auto', 'svd', 'cholesky']
            }
        },
        'lasso': {
            'model': Lasso(random_state=42, max_iter=5000),
            'params': {
                'alpha': [0.0001, 0.001, 0.01, 0.1, 0.5],
                'selection': ['cyclic'],
                'tol': [1e-4]
            }
        },
        'elastic_net': {
            'model': ElasticNet(random_state=42, max_iter=5000),
            'params': {
                'alpha': [0.0001, 0.001, 0.01, 0.1],
                'l1_ratio': [0.1, 0.5, 0.9],
                'selection': ['cyclic'],
                'tol': [1e-4]
            }
        }
    }
    
    results = {}
    
    # 训练线性模型
    logger.info("开始训练线性模型...")
    best_linear_model = None
    best_linear_score = -float('inf')
    best_linear_name = None
    
    for name, model_info in linear_models.items():
        logger.info(f"训练 {name} 模型...")
        result = train_linear_model(name, model_info, X_train_scaled, X_test_scaled, y_train, y_test)
        
        if result is not None:
            results[name] = result
            
            # 更新最佳线性模型
            if result['test_r2'] > best_linear_score:
                best_linear_score = result['test_r2']
                best_linear_model = result['model']
                best_linear_name = name
    
    # 训练其他模型
    for name, model in models.items():
        try:
            logger.info(f"训练 {name} 模型...")
            
            # 选择合适的训练数据
            if name in ['catboost', 'xgboost', 'stacking']:
                X_train_current = X_train_with_interactions
                X_test_current = X_test_with_interactions
            else:
                X_train_current = X_train_scaled
                X_test_current = X_test_scaled
            
            # 训练模型
            if name == 'catboost':
                model.fit(
                    X_train_current, y_train,
                    eval_set=[(X_test_current, y_test)],
                    verbose=100
                )
            elif name == 'xgboost':
                model.fit(
                    X_train_current, y_train,
                    eval_set=[(X_test_current, y_test)],
                    verbose=100
                )
            else:
                model.fit(X_train_current, y_train)
            
            # 评估性能
            y_train_pred = model.predict(X_train_current)
            train_mse = mean_squared_error(y_train, y_train_pred)
            train_r2 = r2_score(y_train, y_train_pred)
            
            y_test_pred = model.predict(X_test_current)
            test_mse = mean_squared_error(y_test, y_test_pred)
            test_r2 = r2_score(y_test, y_test_pred)
            
            # 计算过拟合程度
            r2_diff = train_r2 - test_r2
            
            results[name] = {
                'train_mse': train_mse,
                'train_r2': train_r2,
                'test_mse': test_mse,
                'test_r2': test_r2,
                'r2_diff': r2_diff
            }
            
            # 输出特征重要性（如果模型支持）
            if hasattr(model, 'feature_importances_'):
                importances = model.feature_importances_
                logger.info(f"\n{name} 特征重要性:")
                for i, imp in enumerate(importances):
                    logger.info(f"特征 {i}: {imp:.4f}")
            
            logger.info(f"{name} 模型评估结果:")
            logger.info(f"训练集: MSE = {train_mse:.2f}, R2 = {train_r2:.4f}")
            logger.info(f"测试集: MSE = {test_mse:.2f}, R2 = {test_r2:.4f}")
            logger.info(f"过拟合程度: {r2_diff:.4f}")
            
        except Exception as e:
            logger.error(f"{name} 模型训练失败: {str(e)}")
            results[name] = None
    
    return results

def train_linear_model(name, model_info, X_train_scaled, X_test_scaled, y_train, y_test):
    """训练单个线性模型的辅助函数"""
    try:
        # 使用GridSearchCV进行参数选择
        grid_search = GridSearchCV(
            model_info['model'],
            model_info['params'],
            cv=5,
            scoring='r2',
            n_jobs=-1,
            verbose=0
        )
        
        # 静默训练
        with warnings.catch_warnings():
            warnings.simplefilter("ignore")
            grid_search.fit(X_train_scaled, y_train)
        
        # 获取最佳模型
        best_model = grid_search.best_estimator_
        best_params = grid_search.best_params_
        
        # 评估性能
        y_train_pred = best_model.predict(X_train_scaled)
        train_mse = mean_squared_error(y_train, y_train_pred)
        train_r2 = r2_score(y_train, y_train_pred)
        
        y_test_pred = best_model.predict(X_test_scaled)
        test_mse = mean_squared_error(y_test, y_test_pred)
        test_r2 = r2_score(y_test, y_test_pred)
        
        r2_diff = train_r2 - test_r2
        
        return {
            'model': best_model,
            'train_mse': train_mse,
            'train_r2': train_r2,
            'test_mse': test_mse,
            'test_r2': test_r2,
            'r2_diff': r2_diff,
            'best_params': best_params,
            'cv_score': grid_search.best_score_
        }
    except Exception as e:
        logger.error(f"{name} 模型训练失败: {str(e)}")
        return None

def add_interaction_features(X):
    """添加特征交互项"""
    X_interactions = X.copy()
    
    # 经验和教育水平的交互
    X_interactions[:, -2] = X[:, -2] * X[:, -1]  # experience_bin * education_level
    
    # 城市等级和公司规模的交互
    X_interactions[:, -3] = X[:, -3] * X[:, -4]  # city_tier * company_size
    
    # 行业和职位的交互
    X_interactions[:, -5] = X[:, -5] * X[:, -6]  # industry * job_title
    
    return X_interactions

def main():
    """主测试函数"""
    logger.info("开始测试组件...")
    
    # 确保输出目录存在
    os.makedirs('model/salary/gradient_boosting', exist_ok=True)
    os.makedirs('logs', exist_ok=True)
    
    # 获取处理后的数据
    X, y = test_data_processor()
    if X is None or y is None:
        logger.error("无法获取测试数据")
        return
    
    # 测试梯度提升树模型
    gb_results = test_gradient_boosting()
    assert gb_results is not None, "梯度提升树模型训练失败"
    
    # 测试额外的机器学习模型
    additional_results = test_additional_models(X, y)
    assert additional_results is not None, "额外模型训练失败"
    
    # 输出所有模型的比较结果
    logger.info("\n模型性能比较:")
    all_models = {**gb_results, **additional_results}
    for model_name, metrics in all_models.items():
        if metrics is not None:
            logger.info(f"\n{model_name}:")
            if isinstance(metrics, dict):
                if 'test_r2' in metrics:
                    logger.info(f"测试集 R2: {metrics['test_r2']:.4f}")
                    logger.info(f"过拟合程度: {metrics['r2_diff']:.4f}")
                else:
                    logger.info(f"平均 R2: {metrics.get('mean_score', 'N/A')}")
    
    logger.info("所有测试完成")

if __name__ == '__main__':
    test_model_optimizer() 