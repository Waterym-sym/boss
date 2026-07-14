$(document).ready(function () {
  // 初始隐藏匹配结果区域
  $('#matchResults').parent().parent().hide();

  // 分析按钮点击事件
  $('.btn-primary').click(function () {
    const description = $('textarea').val();
    const threshold = parseFloat($('input[type="number"]').val()) / 100;
    const prioritySkills = $('input[placeholder="如：JavaScript, Python"]').val().split(',').map(s => s.trim());

    if (!description) {
      alert('请输入职位描述');
      return;
    }

    // 显示加载状态
    $(this).prop('disabled', true).html('<i class="fas fa-spinner fa-spin mr-2"></i> 分析中...');

    // 发送分析请求
    $.ajax({
      url: '/api/job-speculate/analyze',
      method: 'POST',
      contentType: 'application/json',
      data: JSON.stringify({
        description: description,
        threshold: threshold,
        priority_skills: prioritySkills
      }),
      success: function (response) {
        if (response.success) {
          // 显示匹配结果区域
          $('#matchResults').parent().parent().fadeIn();
          // 更新匹配结果
          updateMatchResults(response.matches);
          // 更新筛选选项
          if (response.filters) {
            updateFilters(response.filters);
          }
        } else {
          alert('分析失败：' + response.message);
        }
      },
      error: function (xhr) {
        alert('请求失败：' + xhr.responseJSON?.message || '未知错误');
      },
      complete: function () {
        // 恢复按钮状态
        $('.btn-primary').prop('disabled', false).html('<i class="fas fa-search mr-2"></i> 开始匹配');
      }
    });
  });

  // 筛选条件变更事件
  $('select').change(function () {
    const sortBy = $(this).val();
    const threshold = parseFloat($('input[type="number"]').val()) / 100;

    // 发送筛选请求
    $.ajax({
      url: '/api/job-speculate/filter',
      method: 'POST',
      contentType: 'application/json',
      data: JSON.stringify({
        sort_by: sortBy,
        threshold: threshold
      }),
      success: function (response) {
        if (response.success) {
          updateMatchResults(response.matches);
        } else {
          alert('筛选失败：' + response.message);
        }
      },
      error: function (xhr) {
        alert('请求失败：' + xhr.responseJSON?.message || '未知错误');
      }
    });
  });

  // 更新匹配结果
  function updateMatchResults(matches) {
    const $results = $('#matchResults');
    $results.empty();

    if (matches.length === 0) {
      $results.append('<div class="text-center text-gray-500 py-8">未找到匹配的职位</div>');
      return;
    }

    matches.forEach(function (job) {
      const matchCard = `
                <div class="border rounded-lg p-4 hover:border-primary cursor-pointer transition-all card mb-4">
                    <div class="flex flex-col sm:flex-row justify-between items-start gap-2">
                        <div>
                            <h3 class="text-lg font-medium text-dark">${job.job_title}</h3>
                            <div class="flex items-center mt-1">
                                <span class="text-sm text-gray-600 mr-3">${job.company_name}</span>
                                <span class="text-xs px-2 py-0.5 bg-gray-100 text-gray-600 rounded">${job.location}</span>
                            </div>
                        </div>
                        <span class="px-3 py-1 text-sm font-medium match-badge rounded-full">匹配度 ${(job.match_score * 100).toFixed(1)}%</span>
                    </div>
                    <div class="mt-3 space-y-2">
                        <div class="flex flex-wrap gap-2">
                            ${job.skills.map(skill =>
        `<span class="bg-yellow-100 px-1.5 py-0.5 rounded">${skill}</span>`
      ).join('')}
                        </div>
                        <p class="text-sm text-gray-600">${job.job_description}</p>
                    </div>
                    <div class="mt-3 pt-3 border-t flex justify-between items-center">
                        <span class="text-sm font-medium text-primary">${job.salary}</span>
                        <span class="text-xs text-gray-500">发布于${job.publish_date}</span>
                    </div>
                </div>
            `;
      $results.append(matchCard);
    });
  }

  // 更新筛选选项
  function updateFilters(filters) {
    // 更新行业选项
    const $industry = $('#industry');
    $industry.find('option:not(:first)').remove();
    filters.industries.forEach(function (industry) {
      $industry.append(`<option value="${industry}">${industry}</option>`);
    });

    // 更新岗位类别选项
    const $jobCategory = $('#jobCategory');
    $jobCategory.find('option:not(:first)').remove();
    filters.job_categories.forEach(function (category) {
      $jobCategory.append(`<option value="${category}">${category}</option>`);
    });
  }

  // 文件上传处理
  $('.upload-area').on('dragover', function (e) {
    e.preventDefault();
    $(this).addClass('dragging');
  }).on('dragleave', function () {
    $(this).removeClass('dragging');
  }).on('drop', function (e) {
    e.preventDefault();
    $(this).removeClass('dragging');

    const file = e.originalEvent.dataTransfer.files[0];
    if (file) {
      handleFileUpload(file);
    }
  }).on('click', function () {
    $('<input type="file" accept=".pdf,.doc,.docx" style="display:none">')
      .on('change', function (e) {
        const file = e.target.files[0];
        if (file) {
          handleFileUpload(file);
        }
      })
      .click();
  });

  // 文件上传函数
  function handleFileUpload(file) {
    const formData = new FormData();
    formData.append('file', file);

    $.ajax({
      url: '/api/job-speculate/upload',
      method: 'POST',
      data: formData,
      processData: false,
      contentType: false,
      success: function (response) {
        if (response.success) {
          $('textarea').val(response.data.content);
          alert('文件上传成功并已解析内容');
        } else {
          alert('文件处理失败：' + response.message);
        }
      },
      error: function (xhr) {
        alert('上传失败：' + xhr.responseJSON?.message || '未知错误');
      }
    });
  }
}); 