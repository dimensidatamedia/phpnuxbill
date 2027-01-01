{* Dimensi Template: adminpanel/partial/scripts.php *}
<script src="{$app_url}/ui/ui_custom/admin/assets/js/jquery.min.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/bootstrap/bootstrap.bundle.min.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/icons/feather-icon/feather.min.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/icons/feather-icon/feather-icon.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/scrollbar/simplebar.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/scrollbar/custom.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/config.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/chart/apex-chart/apex-chart.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/chart/apex-chart/stock-prices.js"></script>
<script id="menu" src="{$app_url}/ui/ui_custom/admin/assets/js/sidebar-menu.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/slick/slick.min.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/slick/slick.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/header-slick.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/script.js"></script>
<script src="{$app_url}/ui/ui_custom/admin/assets/js/theme-customizer/customizer.js"></script>
<script>
(function () {
    var form = document.getElementById('adminLoginForm');
    var submit = document.getElementById('submitBtn');
    var password = document.getElementById('password');
    var toggle = document.getElementById('passwordToggle');

    if (toggle && password) {
        toggle.addEventListener('click', function () {
            var visible = password.type === 'password';
            password.type = visible ? 'text' : 'password';
            toggle.classList.toggle('show', !visible);
        });
    }
    if (form && submit) {
        form.addEventListener('submit', function () {
            submit.disabled = true;
            var text = document.getElementById('btnText');
            if (text) text.textContent = 'Signing in...';
        });
    }
})();
</script>