$(document).ready(function () {
  // 退出登录按钮点击事件
  $('#logoutButton').click(function (e) {
    e.preventDefault();
    $.ajax({
      url: '/logout',
      method: 'GET',
      success: function (response) {
        if (response.success) {
          window.location.href = '/';  // 退出后返回登录页
        }
      }
    });
  });
}); 