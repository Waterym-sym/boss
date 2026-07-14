// 初始化变量
let currentPage = 1;
let totalPages = 1;
let matchResults = [];

// 初始化图表
let categoryChart = null;
let trendChart = null;

// DOM加载完成后执行
document.addEventListener('DOMContentLoaded', function () {
  // 初始化图表
  initCharts();

  // 加载分类分析数据
  loadCategoryAnalysis();

  // 加载匹配趋势数据
  loadMatchTrends();

  // 绑定表单提交事件
  document.getElementById('job-match-form').addEventListener('submit', handleFormSubmit);

  // 绑定文件上传事件
  setupFileUpload();

  // 绑定分页事件
  setupPagination();
});

// 初始化图表
function initCharts() {
  // 初始化岗位分布图表
  const categoryCtx = document.getElementById('category-distribution-chart').getContext('2d');
  categoryChart = new Chart(categoryCtx, {
    type: 'bar',
    data: {
      labels: [],
      datasets: [{
        label: '职位类别分布',
        data: [],
        backgroundColor: 'rgba(54, 162, 235, 0.5)',
        borderColor: 'rgba(54, 162, 235, 1)',
        borderWidth: 1
      }]
    },
    options: {
      responsive: true,
      scales: {
        y: {
          beginAtZero: true
        }
      }
    }
  });

  // 初始化匹配趋势图表
  const trendCtx = document.getElementById('match-trend-chart').getContext('2d');
  trendChart = new Chart(trendCtx, {
    type: 'line',
    data: {
      labels: [],
      datasets: [{
        label: '匹配趋势',
        data: [],
        borderColor: 'rgba(75, 192, 192, 1)',
        tension: 0.1
      }]
    },
    options: {
      responsive: true
    }
  });
}

// 加载分类分析数据
function loadCategoryAnalysis() {
  fetch('/api/job-match/category-analysis')
    .then(response => response.json())
    .then(data => {
      if (data.status === 'success' && data.statistics && data.statistics.distribution) {
        updateCategoryChart(data.statistics.distribution);
      }
    })
    .catch(error => console.error('加载分类分析数据失败:', error));
}

// 加载匹配趋势数据
function loadMatchTrends() {
  fetch('/api/job-match/match-trends')
    .then(response => response.json())
    .then(data => {
      if (data.status === 'success' && data.statistics && data.statistics.match_rates) {
        updateTrendChart(data.statistics.match_rates);
      }
    })
    .catch(error => console.error('加载匹配趋势数据失败:', error));
}

// 更新分类分布图表
function updateCategoryChart(distribution) {
  categoryChart.data.labels = Object.keys(distribution);
  categoryChart.data.datasets[0].data = Object.values(distribution);
  categoryChart.update();
}

// 更新匹配趋势图表
function updateTrendChart(matchRates) {
  trendChart.data.labels = Object.keys(matchRates);
  trendChart.data.datasets[0].data = Object.values(matchRates);
  trendChart.update();
}

// 处理表单提交
async function handleFormSubmit(event) {
  event.preventDefault();
  showLoading();

  const formData = new FormData(event.target);
  const jobDescription = formData.get('job_description');
  const threshold = formData.get('threshold') || 0.5;

  try {
    const response = await fetch('/analyze_job_match', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        job_description: jobDescription,
        threshold: threshold
      })
    });

    const data = await response.json();
    hideLoading();

    if (data.success) {
      displayResults(data.matches);
      updateCharts(data.matches);
    } else {
      showError(data.error || '分析过程出错');
    }
  } catch (error) {
    hideLoading();
    showError('请求失败: ' + error.message);
  }
}

// 显示匹配结果
function displayResults(matches) {
  const resultsContainer = document.getElementById('results-container');
  resultsContainer.innerHTML = '';

  if (!matches || matches.length === 0) {
    resultsContainer.innerHTML = '<div class="alert alert-info">未找到匹配的职位</div>';
    return;
  }

  const resultsList = document.createElement('div');
  resultsList.className = 'results-list';

  matches.forEach((match, index) => {
    const matchCard = createMatchCard(match, index);
    resultsList.appendChild(matchCard);
  });

  resultsContainer.appendChild(resultsList);
}

// 创建匹配卡片
function createMatchCard(match, index) {
  const card = document.createElement('div');
  card.className = 'match-card';

  const probability = (match.probability * 100).toFixed(1);
  const skills = match.required_skills.join(', ') || '未指定';

  card.innerHTML = `
      <div class="card mb-3">
          <div class="card-body">
              <h5 class="card-title">${match.category}</h5>
              <div class="progress mb-3">
                  <div class="progress-bar" role="progressbar" 
                       style="width: ${probability}%" 
                       aria-valuenow="${probability}" 
                       aria-valuemin="0" 
                       aria-valuemax="100">
                      ${probability}%
                  </div>
              </div>
              <p class="card-text">
                  <strong>所需技能：</strong><br>
                  ${skills}
              </p>
          </div>
      </div>
  `;

  return card;
}

// 更新图表
function updateCharts(matches) {
  if (!matches || matches.length === 0) return;

  // 更新类别分布图表
  if (categoryChart) {
    const categories = matches.map(m => m.category);
    const probabilities = matches.map(m => m.probability * 100);

    categoryChart.data.labels = categories;
    categoryChart.data.datasets[0].data = probabilities;
    categoryChart.update();
  }

  // 更新匹配趋势图表
  if (trendChart) {
    const timestamps = Array.from({ length: matches.length }, (_, i) => `匹配 ${i + 1}`);
    const probabilities = matches.map(m => m.probability * 100);

    trendChart.data.labels = timestamps;
    trendChart.data.datasets[0].data = probabilities;
    trendChart.update();
  }
}

// 设置分页
function setupPagination() {
  const pagination = document.getElementById('pagination');
  pagination.addEventListener('click', handlePaginationClick);
}

// 更新分页显示
function updatePagination() {
  const pagination = document.getElementById('pagination');
  pagination.innerHTML = '';

  if (totalPages <= 1) {
    pagination.style.display = 'none';
    return;
  }

  pagination.style.display = 'flex';

  // 添加上一页按钮
  const prevButton = createPaginationButton('上一页', currentPage > 1);
  prevButton.dataset.page = currentPage - 1;
  pagination.appendChild(prevButton);

  // 添加页码按钮
  for (let i = 1; i <= totalPages; i++) {
    const pageButton = createPaginationButton(i, true);
    pageButton.dataset.page = i;
    if (i === currentPage) {
      pageButton.classList.add('active');
    }
    pagination.appendChild(pageButton);
  }

  // 添加下一页按钮
  const nextButton = createPaginationButton('下一页', currentPage < totalPages);
  nextButton.dataset.page = currentPage + 1;
  pagination.appendChild(nextButton);
}

// 创建分页按钮
function createPaginationButton(text, enabled) {
  const button = document.createElement('button');
  button.className = `btn btn-outline-primary ${enabled ? '' : 'disabled'}`;
  button.textContent = text;
  button.disabled = !enabled;
  return button;
}

// 处理分页点击
function handlePaginationClick(event) {
  const button = event.target.closest('button');
  if (!button || button.disabled) return;

  const newPage = parseInt(button.dataset.page);
  if (newPage !== currentPage) {
    currentPage = newPage;
    displayResults();
  }
}

// 设置文件上传
function setupFileUpload() {
  const dropZone = document.getElementById('file-drop-zone');
  const fileInput = document.getElementById('file-input');
  const jobDescription = document.getElementById('job-description');

  // 处理拖放
  dropZone.addEventListener('dragover', (e) => {
    e.preventDefault();
    dropZone.classList.add('dragover');
  });

  dropZone.addEventListener('dragleave', () => {
    dropZone.classList.remove('dragover');
  });

  dropZone.addEventListener('drop', async (e) => {
    e.preventDefault();
    dropZone.classList.remove('dragover');

    const files = e.dataTransfer.files;
    if (files.length > 0) {
      await handleFileUpload(files[0]);
    }
  });

  // 处理点击上传
  dropZone.addEventListener('click', () => {
    fileInput.click();
  });

  fileInput.addEventListener('change', async (e) => {
    if (e.target.files.length > 0) {
      await handleFileUpload(e.target.files[0]);
    }
  });
}

// 处理文件上传
async function handleFileUpload(file) {
  // 检查文件类型
  const allowedTypes = ['application/pdf', 'application/msword', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document'];
  if (!allowedTypes.includes(file.type)) {
    showError('只支持PDF和Word文件');
    return;
  }

  // 检查文件大小（5MB限制）
  if (file.size > 5 * 1024 * 1024) {
    showError('文件大小不能超过5MB');
    return;
  }

  // 显示上传进度
  showProgress();

  try {
    const formData = new FormData();
    formData.append('file', file);

    const response = await fetch('/api/job-match/upload', {
      method: 'POST',
      body: formData
    });

    const data = await response.json();

    if (data.status === 'success') {
      // 更新职位描述输入框
      document.getElementById('job-description').value = data.data.content;
      showSuccess('文件上传成功');
    } else {
      showError(data.message || '文件上传失败');
    }
  } catch (error) {
    console.error('文件上传失败:', error);
    showError('文件上传失败，请稍后重试');
  } finally {
    hideProgress();
  }
}

// 显示/隐藏加载动画
function showLoading() {
  document.getElementById('loading-overlay').style.display = 'flex';
}

function hideLoading() {
  document.getElementById('loading-overlay').style.display = 'none';
}

// 显示/隐藏进度条
function showProgress() {
  document.getElementById('upload-progress').style.display = 'block';
}

function hideProgress() {
  document.getElementById('upload-progress').style.display = 'none';
}

// 显示错误消息
function showError(message) {
  const alert = document.createElement('div');
  alert.className = 'alert alert-danger alert-dismissible fade show';
  alert.innerHTML = `
        ${message}
        <button type="button" class="close" data-dismiss="alert">
            <span>&times;</span>
        </button>
    `;
  document.getElementById('alerts-container').appendChild(alert);
}

// 显示成功消息
function showSuccess(message) {
  const alert = document.createElement('div');
  alert.className = 'alert alert-success alert-dismissible fade show';
  alert.innerHTML = `
        ${message}
        <button type="button" class="close" data-dismiss="alert">
            <span>&times;</span>
        </button>
    `;
  document.getElementById('alerts-container').appendChild(alert);
} 