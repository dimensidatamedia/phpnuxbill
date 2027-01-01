<script>
(function () {
    var toggle = document.getElementById('togglePasswordBtn');
    var password = document.getElementById('password');
    var toggleText = document.getElementById('passwordToggleText');
    if (toggle && password && toggleText) {
        toggle.addEventListener('click', function () {
            var visible = password.type === 'password';
            password.type = visible ? 'text' : 'password';
            toggleText.classList.toggle('show', !visible);
            toggle.setAttribute('aria-pressed', visible ? 'true' : 'false');
            toggle.setAttribute('aria-label', visible ? 'Hide password' : 'Show password');
        });
    }

    var form = document.getElementById('adminLoginForm');
    var submit = document.getElementById('submitBtn');
    if (form && submit) {
        form.addEventListener('submit', function () {
            submit.disabled = true;
            var buttonText = document.getElementById('btnText');
            if (buttonText) buttonText.textContent = 'Signing in...';
        });
    }
})();
</script>