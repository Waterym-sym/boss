import os

def create_directory_structure():
    base_dir = 'app'
    directories = [
        'core',
        'core/models',
        'core/database',
        'api',
        'services',
        'services/job_match',
        'services/salary_predict', 
        'services/job_recommend',
        'utils'
    ]
    
    for dir_path in directories:
        full_path = os.path.join(base_dir, dir_path)
        os.makedirs(full_path, exist_ok=True)
        init_file = os.path.join(full_path, '__init__.py')
        if not os.path.exists(init_file):
            open(init_file, 'a').close()
            
if __name__ == '__main__':
    create_directory_structure() 