/**
 * 首页头像上传 & Toast 通知
 */
(function () {
    'use strict';

    var ctx = document.querySelector('meta[name="ctx"]')
        ? document.querySelector('meta[name="ctx"]').content
        : '';

    /* ---------- Toast ---------- */
    function showToast(msg, type) {
        var toast = document.getElementById('toast');
        if (!toast) return;
        toast.textContent = msg;
        toast.className = 'toast toast-' + (type || 'success') + ' show';
        clearTimeout(toast._timer);
        toast._timer = setTimeout(function () {
            toast.classList.remove('show');
        }, 2500);
    }

    /* ---------- 头像上传 ---------- */
    var avatarWrapper = document.getElementById('avatarWrapper');
    var avatarInput   = document.getElementById('avatarInput');
    var avatarImg     = document.getElementById('avatarImg');
    var avatarPH      = document.getElementById('avatarPlaceholder');

    if (avatarWrapper && avatarInput) {
        // 点击头像区域触发文件选择
        avatarWrapper.addEventListener('click', function () {
            avatarInput.click();
        });

        // 选择文件后自动上传
        avatarInput.addEventListener('change', function () {
            var file = avatarInput.files[0];
            if (!file) return;

            // 图片类型校验
            var validTypes = ['image/jpeg', 'image/png', 'image/gif', 'image/bmp', 'image/webp'];
            if (validTypes.indexOf(file.type) === -1) {
                showToast('仅支持 jpg、png、gif、bmp、webp 格式', 'error');
                avatarInput.value = '';
                return;
            }

            // 大小校验 5MB
            if (file.size > 5 * 1024 * 1024) {
                showToast('图片不能超过 5MB', 'error');
                avatarInput.value = '';
                return;
            }

            // 显示 loading
            avatarWrapper.classList.add('avatar-uploading');

            // 构造 FormData
            var formData = new FormData();
            formData.append('file', file);

            // AJAX 上传
            var xhr = new XMLHttpRequest();
            xhr.open('POST', ctx + '/api/uploadAvatar', true);

            xhr.onload = function () {
                avatarWrapper.classList.remove('avatar-uploading');
                avatarInput.value = '';

                try {
                    var data = JSON.parse(xhr.responseText);
                    if (data.code === 200) {
                        // 更新头像预览
                        var newSrc = ctx + data.data;
                        if (avatarImg) {
                            avatarImg.src = newSrc;
                        } else if (avatarPH) {
                            // 首次上传，用 img 替换 placeholder
                            var img = document.createElement('img');
                            img.src = newSrc;
                            img.alt = '头像';
                            img.className = 'avatar-img';
                            img.id = 'avatarImg';
                            avatarWrapper.insertBefore(img, avatarWrapper.firstChild);
                            avatarPH.style.display = 'none';
                        }
                        showToast('头像更新成功', 'success');
                    } else {
                        showToast(data.msg || '上传失败', 'error');
                    }
                } catch (e) {
                    showToast('服务器返回异常', 'error');
                }
            };

            xhr.onerror = function () {
                avatarWrapper.classList.remove('avatar-uploading');
                avatarInput.value = '';
                showToast('网络错误，请重试', 'error');
            };

            xhr.send(formData);
        });
    }
})();
