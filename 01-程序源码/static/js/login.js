$(document).ready(function () {
  const signUpButton = $('#signUp');
  const signInButton = $('#signIn');
  const container = $('.login-register-container');

  signUpButton.on('click', () => {
    container.addClass('right-panel-active');
  });

  signInButton.on('click', () => {
    container.removeClass('right-panel-active');
  });

  // 获取CSRF token
  var csrfToken = $('meta[name=csrf-token]').attr('content');

  // 设置AJAX默认headers
  $.ajaxSetup({
    beforeSend: function (xhr, settings) {
      if (!/^(GET|HEAD|OPTIONS|TRACE)$/i.test(settings.type) && !this.crossDomain) {
        xhr.setRequestHeader("X-CSRFToken", csrfToken);
      }
    }
  });

  // 登录表单提交
  $('.sign-in-form').on('submit', function (e) {
    e.preventDefault();

    // 清除之前的错误提示
    $('#loginAlert').hide();

    if (!$('#agreement').is(':checked')) {
      showError('请同意服务条款和隐私政策');
      return;
    }

    // 显示加载状态
    const submitBtn = $(this).find('button[type="submit"]');
    const originalText = submitBtn.text();
    submitBtn.html('<i class="fa fa-spinner fa-spin"></i> 登录中...').prop('disabled', true);

    // 收集表单数据
    const loginData = {
      username: $('#loginUsername').val().trim(),
      password: $('#loginPassword').val().trim()
    };

    // 表单验证
    if (!loginData.username || !loginData.password) {
      showError('请输入用户名和密码');
      submitBtn.html(originalText).prop('disabled', false);
      return;
    }

    $.ajax({
      url: '/login',
      method: 'POST',
      contentType: 'application/json',
      data: JSON.stringify(loginData),
      success: function (response) {
        if (response.status === 'success') {
          showSuccess('登录成功，正在跳转...');
          setTimeout(function () {
            // 使用后端返回的重定向URL
            window.location.href = response.redirect;
          }, 1000);
        } else {
          showError(response.message);
          submitBtn.html(originalText).prop('disabled', false);
        }
      },
      error: function (xhr) {
        let errorMsg = '登录失败，请稍后重试';
        try {
          const response = xhr.responseJSON;
          if (response && response.message) {
            errorMsg = response.message;
          }
        } catch (e) {
          console.error('解析错误响应失败:', e);
        }
        showError(errorMsg);
        submitBtn.html(originalText).prop('disabled', false);
      }
    });
  });

  // 显示错误信息
  function showError(message) {
    $('#loginAlert')
      .removeClass('alert-success')
      .addClass('alert-danger')
      .html('<i class="fas fa-exclamation-circle"></i> ' + message)
      .fadeIn();
  }

  // 显示成功信息
  function showSuccess(message) {
    $('#loginAlert')
      .removeClass('alert-danger')
      .addClass('alert-success')
      .html('<i class="fas fa-check-circle"></i> ' + message)
      .fadeIn();
  }

  // 注册表单提交
  $('.sign-up-form').on('submit', function (e) {
    e.preventDefault();
    console.log('注册表单提交');

    const password = $('#registerPassword').val();
    const confirmPassword = $('#confirmPassword').val();

    if (password !== confirmPassword) {
      $('#registerAlert').removeClass('alert-success').addClass('alert-danger')
        .text('两次输入的密码不一致').show();
      return;
    }

    // 显示加载状态
    const submitBtn = $(this).find('button[type="submit"]');
    const originalText = submitBtn.text();
    submitBtn.html('<i class="fa fa-spinner fa-spin"></i> 注册中...').prop('disabled', true);

    // 收集表单数据
    const formData = {
      username: $('#registerUsername').val().trim(),
      email: $('#registerEmail').val().trim(),
      password: password,
      role: 'user'  // 默认为普通用户
    };

    // 表单验证
    if (!formData.username || !formData.email || !formData.password) {
      $('#registerAlert').removeClass('alert-success').addClass('alert-danger')
        .text('请填写所有必填字段').show();
      submitBtn.html(originalText).prop('disabled', false);
      return;
    }

    $.ajax({
      url: '/register',
      method: 'POST',
      contentType: 'application/json',
      data: JSON.stringify(formData),
      headers: {
        'X-CSRFToken': $('meta[name=csrf-token]').attr('content')
      },
      success: function (response) {
        console.log('注册响应:', response);
        if (response.status === 'success') {
          $('#registerAlert').removeClass('alert-danger').addClass('alert-success')
            .text('注册成功！请登录').show();
          setTimeout(function () {
            // 切换到登录面板
            $('.login-register-container').removeClass('right-panel-active');
            // 重置注册表单
            $('.sign-up-form')[0].reset();
          }, 1500);
        } else {
          $('#registerAlert').removeClass('alert-success').addClass('alert-danger')
            .text(response.message || '注册失败，请稍后重试').show();
        }
      },
      error: function (xhr) {
        console.error('注册错误:', xhr);
        let errorMsg = '注册失败，请稍后重试';
        try {
          const response = xhr.responseJSON;
          if (response && response.message) {
            errorMsg = response.message;
          }
        } catch (e) {
          console.error('解析错误响应失败:', e);
        }

        $('#registerAlert').removeClass('alert-success').addClass('alert-danger')
          .text(errorMsg).show();
      },
      complete: function () {
        // 恢复按钮状态
        submitBtn.html(originalText).prop('disabled', false);
      }
    });
  });

  // 角色切换处理
  $('input[name="role"]').change(function () {
    const role = $(this).val();
    let titleText;

    switch (role) {
      case 'company':
        titleText = '企业';
        break;
      case 'admin':
        titleText = '管理者';
        break;
      default:
        titleText = '用户';
    }

    $('#registerTitle').text(`${titleText}注册`);
    $('#loginTitle').text(`${titleText}登录`);
  });

  // 隐藏警告信息
  $('input').on('focus', function () {
    $('.alert').hide();
  });
}); 