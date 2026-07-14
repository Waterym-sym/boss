# 薪资预测算法模型构建模板
import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from sklearn.linear_model import LinearRegression, Ridge, Lasso, ElasticNet
from sklearn.svm import SVR
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
from xgboost import XGBRegressor
from lightgbm import LGBMRegressor
from catboost import CatBoostRegressor
from sklearn.feature_extraction.text import TfidfVectorizer
from gensim.models import Word2Vec
import shap

# ============================ 数据预处理 ============================
def preprocess_features(df):
    # 数值标准化
    scaler = StandardScaler()
    df['salary_median'] = scaler.fit_transform(df[['salary_median']])
    df['experience_years'] = scaler.fit_transform(df[['experience_years']])

    # 工作年限分箱
    def bin_experience(years):
        if years < 1:
            return 0
        elif years < 3:
            return 1
        elif years < 5:
            return 2
        elif years < 10:
            return 3
        else:
            return 4
    df['experience_bin'] = df['experience_years'].apply(bin_experience)

    # 类别特征 target 编码
    df['industry_encoded'] = df.groupby('industry')['salary'].transform('mean')

    # 文本特征：TF-IDF + Word2Vec
    tfidf = TfidfVectorizer(max_features=50)
    tfidf_matrix = tfidf.fit_transform(df['company_intro'].fillna(''))
    tfidf_df = pd.DataFrame(tfidf_matrix.toarray(), columns=tfidf.get_feature_names_out())

    sentences = df['skills'].fillna('').apply(lambda x: x.split())
    w2v_model = Word2Vec(sentences, vector_size=100, window=5, min_count=1)
    df['skill_vec'] = sentences.apply(lambda s: np.mean([w2v_model.wv[w] for w in s if w in w2v_model.wv], axis=0))
    skill_vec_df = pd.DataFrame(df['skill_vec'].tolist()).fillna(0)

    # 合并所有特征
    feature_df = pd.concat([
        df[['experience_bin', 'industry_encoded']],
        tfidf_df.reset_index(drop=True),
        skill_vec_df.reset_index(drop=True)
    ], axis=1)

    return feature_df, df['salary']

# ============================ 模型训练与评估 ============================
def train_and_evaluate_models(X, y):
    models = {
        'linear': LinearRegression(),
        'ridge': Ridge(alpha=1.0),
        'lasso': Lasso(alpha=0.1),
        'elastic_net': ElasticNet(alpha=0.5),
        'svr': SVR(kernel='rbf'),
        'xgboost': XGBRegressor(),
        'lightgbm': LGBMRegressor(),
        'catboost': CatBoostRegressor(verbose=0)
    }

    results = {}
    for name, model in models.items():
        X_train, X_val, y_train, y_val = train_test_split(X, y, test_size=0.2, random_state=42)
        model.fit(X_train, y_train)
        y_pred = model.predict(X_val)
        results[name] = {
            'MAE': mean_absolute_error(y_val, y_pred),
            'RMSE': np.sqrt(mean_squared_error(y_val, y_pred)),
            'R2': r2_score(y_val, y_pred)
        }
    return results

# ============================ SHAP 可解释性分析 ============================
def shap_feature_importance(model, X):
    explainer = shap.Explainer(model, X)
    shap_values = explainer(X)
    shap.summary_plot(shap_values, X)

# 示例入口
if __name__ == '__main__':
    df = pd.read_csv('job_salary_dataset.csv')  # 假设已清洗后的数据集
    X, y = preprocess_features(df)
    results = train_and_evaluate_models(X, y)
    for model_name, metrics in results.items():
        print(f"{model_name}: {metrics}")
