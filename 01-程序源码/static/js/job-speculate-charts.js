// 图表初始化函数
function initializeCharts() {
  initSkillRadarChart();
  initMatchMatrixChart();
  initTrendChart();
  initSkillNetworkChart();
}

// 岗位分类全景图
function initJobSunburstChart() {
  const jobSunburstChart = echarts.init(document.getElementById('jobSunburstChart'));

  const data = {
    name: '岗位分类',
    children: [
      {
        name: '开发岗',
        children: [
          {
            name: '后端开发',
            children: [
              { name: 'Java', value: 30 },
              { name: 'Python', value: 25 },
              { name: 'C++', value: 15 }
            ]
          },
          {
            name: '前端开发',
            children: [
              { name: 'JavaScript', value: 20 },
              { name: 'Vue', value: 15 },
              { name: 'React', value: 15 }
            ]
          },
          {
            name: '移动开发',
            children: [
              { name: 'Android', value: 10 },
              { name: 'iOS', value: 10 }
            ]
          }
        ]
      },
      {
        name: '非开发岗',
        children: [
          {
            name: '算法',
            children: [
              { name: '机器学习', value: 15 },
              { name: '深度学习', value: 10 },
              { name: '计算机视觉', value: 8 }
            ]
          },
          {
            name: '测试',
            children: [
              { name: '功能测试', value: 12 },
              { name: '自动化测试', value: 10 },
              { name: '性能测试', value: 8 }
            ]
          },
          {
            name: '运维',
            children: [
              { name: '系统运维', value: 10 },
              { name: '网络运维', value: 8 },
              { name: '云平台运维', value: 12 }
            ]
          }
        ]
      }
    ]
  };

  const option = {
    tooltip: {
      trigger: 'item',
      formatter: '{b}: {c}'
    },
    series: [{
      type: 'sunburst',
      data: [data],
      radius: ['0%', '95%'],
      emphasis: {
        focus: 'ancestor'
      },
      levels: [
        {},
        {
          r0: '15%',
          r: '35%',
          itemStyle: {
            borderRadius: 5
          },
          label: {
            rotate: 'tangential'
          }
        },
        {
          r0: '35%',
          r: '65%',
          label: {
            align: 'right'
          }
        },
        {
          r0: '65%',
          r: '95%',
          label: {
            position: 'outside',
            padding: 3,
            silent: false
          },
          itemStyle: {
            borderWidth: 3
          }
        }
      ]
    }]
  };

  jobSunburstChart.setOption(option);
}

// 岗位分布热力图
function initJobHeatmapChart() {
  const jobHeatmapChart = echarts.init(document.getElementById('jobHeatmapChart'));

  const hours = ['12a', '1a', '2a', '3a', '4a', '5a', '6a',
    '7a', '8a', '9a', '10a', '11a',
    '12p', '1p', '2p', '3p', '4p', '5p',
    '6p', '7p', '8p', '9p', '10p', '11p'];
  const days = ['周六', '周五', '周四',
    '周三', '周二', '周一', '周日'];

  const data = [[0, 0, 5], [0, 1, 1], [0, 2, 0], [0, 3, 0], [0, 4, 0], [0, 5, 0], [0, 6, 0], [0, 7, 0],
  [0, 8, 0], [0, 9, 0], [0, 10, 0], [0, 11, 2], [0, 12, 4], [0, 13, 1], [0, 14, 1], [0, 15, 3],
  [0, 16, 4], [0, 17, 6], [0, 18, 4], [0, 19, 4], [0, 20, 3], [0, 21, 3], [0, 22, 2], [0, 23, 5],
  [1, 0, 7], [1, 1, 0], [1, 2, 0], [1, 3, 0], [1, 4, 0], [1, 5, 0], [1, 6, 0], [1, 7, 0], [1, 8, 0],
  [1, 9, 0], [1, 10, 5], [1, 11, 2], [1, 12, 2], [1, 13, 6], [1, 14, 9], [1, 15, 11], [1, 16, 6],
  [1, 17, 7], [1, 18, 8], [1, 19, 12], [1, 20, 5], [1, 21, 5], [1, 22, 7], [1, 23, 2], [2, 0, 1],
  [2, 1, 1], [2, 2, 0], [2, 3, 0], [2, 4, 0], [2, 5, 0], [2, 6, 0], [2, 7, 0], [2, 8, 0], [2, 9, 0],
  [2, 10, 3], [2, 11, 2], [2, 12, 1], [2, 13, 9], [2, 14, 8], [2, 15, 10], [2, 16, 6], [2, 17, 5],
  [2, 18, 5], [2, 19, 5], [2, 20, 7], [2, 21, 4], [2, 22, 2], [2, 23, 4], [3, 0, 7], [3, 1, 3],
  [3, 2, 0], [3, 3, 0], [3, 4, 0], [3, 5, 0], [3, 6, 0], [3, 7, 0], [3, 8, 1], [3, 9, 0], [3, 10, 5],
  [3, 11, 4], [3, 12, 7], [3, 13, 14], [3, 14, 13], [3, 15, 12], [3, 16, 9], [3, 17, 5], [3, 18, 5],
  [3, 19, 10], [3, 20, 6], [3, 21, 4], [3, 22, 4], [3, 23, 1], [4, 0, 1], [4, 1, 3], [4, 2, 0],
  [4, 3, 0], [4, 4, 0], [4, 5, 1], [4, 6, 0], [4, 7, 0], [4, 8, 0], [4, 9, 2], [4, 10, 4], [4, 11, 4],
  [4, 12, 2], [4, 13, 4], [4, 14, 4], [4, 15, 14], [4, 16, 12], [4, 17, 1], [4, 18, 8], [4, 19, 5],
  [4, 20, 3], [4, 21, 7], [4, 22, 3], [4, 23, 0], [5, 0, 2], [5, 1, 1], [5, 2, 0], [5, 3, 3],
  [5, 4, 0], [5, 5, 0], [5, 6, 0], [5, 7, 0], [5, 8, 2], [5, 9, 0], [5, 10, 4], [5, 11, 1], [5, 12, 5],
  [5, 13, 10], [5, 14, 5], [5, 15, 7], [5, 16, 11], [5, 17, 6], [5, 18, 0], [5, 19, 5], [5, 20, 3],
  [5, 21, 4], [5, 22, 2], [5, 23, 0], [6, 0, 1], [6, 1, 0], [6, 2, 0], [6, 3, 0], [6, 4, 0], [6, 5, 0],
  [6, 6, 0], [6, 7, 0], [6, 8, 0], [6, 9, 0], [6, 10, 1], [6, 11, 0], [6, 12, 2], [6, 13, 1], [6, 14, 3],
  [6, 15, 4], [6, 16, 0], [6, 17, 0], [6, 18, 0], [6, 19, 0], [6, 20, 1], [6, 21, 2], [6, 22, 2], [6, 23, 6]];

  const option = {
    tooltip: {
      position: 'top'
    },
    grid: {
      height: '50%',
      top: '10%'
    },
    xAxis: {
      type: 'category',
      data: hours,
      splitArea: {
        show: true
      }
    },
    yAxis: {
      type: 'category',
      data: days,
      splitArea: {
        show: true
      }
    },
    visualMap: {
      min: 0,
      max: 10,
      calculable: true,
      orient: 'horizontal',
      left: 'center',
      bottom: '15%'
    },
    series: [{
      name: '岗位分布',
      type: 'heatmap',
      data: data,
      label: {
        show: true
      },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  };

  jobHeatmapChart.setOption(option);
}

// 岗位竞争力仪表盘
function initCompetitionGaugeChart() {
  const competitionGaugeChart = echarts.init(document.getElementById('competitionGaugeChart'));

  const option = {
    series: [{
      type: 'gauge',
      startAngle: 180,
      endAngle: 0,
      min: 0,
      max: 100,
      splitNumber: 10,
      axisLine: {
        lineStyle: {
          width: 30,
          color: [
            [0.3, '#67e0e3'],
            [0.7, '#37a2da'],
            [1, '#fd666d']
          ]
        }
      },
      pointer: {
        itemStyle: {
          color: 'inherit'
        }
      },
      axisTick: {
        distance: -30,
        length: 8,
        lineStyle: {
          color: '#fff',
          width: 2
        }
      },
      splitLine: {
        distance: -30,
        length: 30,
        lineStyle: {
          color: '#fff',
          width: 4
        }
      },
      axisLabel: {
        color: 'inherit',
        distance: 40,
        fontSize: 12
      },
      detail: {
        valueAnimation: true,
        formatter: '{value}',
        color: 'inherit',
        fontSize: 24
      },
      data: [{
        value: 70,
        name: '竞争指数'
      }]
    }]
  };

  competitionGaugeChart.setOption(option);
}

// 技能匹配雷达图
function initSkillRadarChart() {
  const skillRadarChart = echarts.init(document.getElementById('skillRadarChart'));

  const option = {
    legend: {
      data: ['个人技能', '岗位要求']
    },
    radar: {
      indicator: [
        { name: 'Java', max: 100 },
        { name: 'Python', max: 100 },
        { name: 'JavaScript', max: 100 },
        { name: '数据库', max: 100 },
        { name: '算法', max: 100 },
        { name: '系统设计', max: 100 }
      ]
    },
    series: [{
      name: '技能匹配度',
      type: 'radar',
      data: [
        {
          value: [80, 70, 60, 85, 75, 65],
          name: '个人技能',
          areaStyle: {
            color: 'rgba(54, 162, 235, 0.2)'
          }
        },
        {
          value: [90, 80, 70, 80, 85, 75],
          name: '岗位要求',
          areaStyle: {
            color: 'rgba(255, 99, 132, 0.2)'
          }
        }
      ]
    }]
  };

  skillRadarChart.setOption(option);
}

// 岗位匹配度矩阵
function initMatchMatrixChart() {
  const matchMatrixChart = echarts.init(document.getElementById('matchMatrixChart'));

  const option = {
    tooltip: {
      position: 'top'
    },
    grid: {
      top: '10%',
      bottom: '10%'
    },
    xAxis: {
      type: 'category',
      data: ['Java开发', 'Python开发', '前端开发', '算法工程师', '测试工程师'],
      splitArea: {
        show: true
      }
    },
    yAxis: {
      type: 'category',
      data: ['技术能力', '工作经验', '学历要求', '专业知识', '综合素质'],
      splitArea: {
        show: true
      }
    },
    visualMap: {
      min: 0,
      max: 100,
      calculable: true,
      orient: 'horizontal',
      left: 'center',
      bottom: '0%'
    },
    series: [{
      name: '匹配度',
      type: 'heatmap',
      data: [
        [0, 0, 85], [0, 1, 75], [0, 2, 90], [0, 3, 80], [0, 4, 85],
        [1, 0, 70], [1, 1, 80], [1, 2, 85], [1, 3, 75], [1, 4, 80],
        [2, 0, 65], [2, 1, 70], [2, 2, 80], [2, 3, 75], [2, 4, 75],
        [3, 0, 90], [3, 1, 85], [3, 2, 95], [3, 3, 85], [3, 4, 90],
        [4, 0, 75], [4, 1, 80], [4, 2, 85], [4, 3, 80], [4, 4, 85]
      ],
      label: {
        show: true
      },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  };

  matchMatrixChart.setOption(option);
}

// 岗位需求趋势图
function initTrendChart() {
  const trendChart = echarts.init(document.getElementById('trendChart'));

  const option = {
    tooltip: {
      trigger: 'axis'
    },
    legend: {
      data: ['岗位数量', '平均薪资']
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'category',
      boundaryGap: false,
      data: ['1月', '2月', '3月', '4月', '5月', '6月']
    },
    yAxis: [
      {
        type: 'value',
        name: '岗位数量'
      },
      {
        type: 'value',
        name: '平均薪资(k)',
        splitLine: {
          show: false
        }
      }
    ],
    series: [
      {
        name: '岗位数量',
        type: 'line',
        data: [120, 132, 101, 134, 90, 230]
      },
      {
        name: '平均薪资',
        type: 'line',
        yAxisIndex: 1,
        data: [15, 16, 15, 17, 18, 20]
      }
    ]
  };

  trendChart.setOption(option);
}

// 技能关联网络图
function initSkillNetworkChart() {
  const skillNetworkChart = echarts.init(document.getElementById('skillNetworkChart'));

  const option = {
    tooltip: {},
    animationDurationUpdate: 1500,
    animationEasingUpdate: 'quinticInOut',
    series: [{
      type: 'graph',
      layout: 'force',
      force: {
        repulsion: 100,
        edgeLength: 100
      },
      roam: true,
      label: {
        show: true
      },
      data: [
        { name: 'Java', value: 80, category: 0 },
        { name: 'Spring', value: 70, category: 0 },
        { name: 'MySQL', value: 60, category: 1 },
        { name: 'Python', value: 50, category: 2 },
        { name: 'Django', value: 40, category: 2 },
        { name: 'JavaScript', value: 45, category: 3 },
        { name: 'Vue', value: 35, category: 3 }
      ],
      links: [
        { source: 'Java', target: 'Spring' },
        { source: 'Java', target: 'MySQL' },
        { source: 'Python', target: 'Django' },
        { source: 'Python', target: 'MySQL' },
        { source: 'JavaScript', target: 'Vue' }
      ],
      categories: [
        { name: 'Java技术栈' },
        { name: '数据库' },
        { name: 'Python技术栈' },
        { name: '前端技术栈' }
      ]
    }]
  };

  skillNetworkChart.setOption(option);
}

// 监听窗口大小变化，调整图表大小
window.addEventListener('resize', function () {
  const charts = [
    document.getElementById('skillRadarChart'),
    document.getElementById('matchMatrixChart'),
    document.getElementById('trendChart'),
    document.getElementById('skillNetworkChart')
  ];

  charts.forEach(chart => {
    if (chart) {
      echarts.getInstanceByDom(chart)?.resize();
    }
  });
}); 