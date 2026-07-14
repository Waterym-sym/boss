$(document).ready(function () {
  // 获取CSRF token
  var csrfToken = $('meta[name=csrf-token]').attr('content');

  // 设置AJAX默认headers
  $.ajaxSetup({
    headers: {
      'X-CSRFToken': csrfToken
    }
  });

  // 表单提交处理
  $('#salaryPredictForm').on('submit', function (e) {
    e.preventDefault();

    // 显示加载状态
    $('#submitBtn').prop('disabled', true).html('<i class="fas fa-spinner fa-spin"></i> 预测中...');
    $('#resultSection').hide();
    $('#errorMessage').hide();

    // 获取表单数据
    var formData = new FormData(this);

    // 发送预测请求
    $.ajax({
      url: '/salary_submit',
      method: 'POST',
      data: formData,
      processData: false,
      contentType: false,
      success: function (response) {
        if (response.success) {
          // 显示预测结果
          $('#predictedSalary').text(response.predicted_salary);
          $('#salaryRange').text(response.salary_range.min + ' - ' + response.salary_range.max);
          $('#accuracy').text(response.accuracy + '%');
          $('#algorithm').text(response.algorithm);

          // 显示结果区域
          $('#resultSection').slideDown();

          // 滚动到结果区域
          $('html, body').animate({
            scrollTop: $('#resultSection').offset().top - 100
          }, 1000);
        } else {
          showError(response.message);
        }
      },
      error: function (xhr) {
        let errorMsg = '预测失败，请稍后重试';
        if (xhr.responseJSON && xhr.responseJSON.message) {
          errorMsg = xhr.responseJSON.message;
        }
        showError(errorMsg);
      },
      complete: function () {
        // 恢复按钮状态
        $('#submitBtn').prop('disabled', false).html('开始预测');
      }
    });
  });

  function showError(message) {
    $('#errorMessage')
      .text(message)
      .removeClass('d-none')
      .addClass('alert-danger')
      .show();
  }
}); 