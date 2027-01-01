<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="color-scheme" content="light dark">
    <title>{Lang::T('Login')} - {$_c['CompanyName']}</title>
    <link rel="icon" href="{$_favicon}">
    <link rel="apple-touch-icon" href="{$_apple_touch_icon}">
    <link rel="manifest" href="{$_manifest_admin}">
    {include file="theme-color.tpl"}
    {include file="sw-register.tpl"}
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/fontawesome.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/styles/admin.css?v=1.0.0">
</head>
<body class="admin-login-page">
    <main class="login-shell">
        <section class="brand-panel" aria-label="Administrator portal">
            <div class="brand-content">
                <div class="brand-mark">
                    <span class="brand-icon"><i class="fas fa-layer-group"></i></span>
                    <span>{$_c['CompanyName']}</span>
                </div>
                <div class="eyebrow">Management workspace</div>
                <h1>Everything under control.</h1>
                <p class="lead">A secure workspace to manage your network, subscribers, billing, and daily operations from one place.</p>
            </div>
            <div class="brand-bottom">
                <div class="security-note">
                    <i class="fas fa-shield-alt"></i>
                    <span>Protected administrator access<br>Sign in only from a trusted device.</span>
                </div>
            </div>
        </section>

        <section class="login-side">
            <div class="login-card">
                <div class="mobile-brand">
                    <span class="brand-icon"><i class="fas fa-layer-group"></i></span>
                    <span>{$_c['CompanyName']}</span>
                </div>
                <header class="login-heading">
                    <span class="admin-pill"><i class="fas fa-shield-alt"></i> {Lang::T('Administrator')}</span>
                    <h2>{Lang::T('Welcome back')}</h2>
                    <p>{Lang::T('Sign in to continue to your administrator account.')}</p>
                </header>

                {if isset($notify)}
                    <div class="alert-message {if ($notify_t|default:'') == 's' || strpos($notify, 'alert-success') !== false}alert-success{else}alert-danger{/if}">
                        <i class="fas fa-info-circle"></i>
                        <div>{$notify|escape|replace:'&lt;br&gt;':'<br>'|replace:'&lt;b&gt;':'<b>'|replace:'&lt;/b&gt;':'</b>'}</div>
                    </div>
                {/if}

                <form action="{Text::url('admin/post')}" method="post" id="adminLoginForm">
                    <input type="hidden" name="csrf_token" value="{$csrf_token}">
                    <div class="form-group">
                        <label class="input-label" for="username">{Lang::T('Username')}</label>
                        <div class="input-wrap">
                            <i class="fas fa-user"></i>
                            <input class="custom-input" type="text" id="username" name="username"
                                placeholder="{Lang::T('Enter your username')}" required autofocus
                                autocomplete="username">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="input-label" for="password">{Lang::T('Password')}</label>
                        <div class="input-wrap">
                            <i class="fas fa-lock"></i>
                            <input class="custom-input" type="password" id="password" name="password"
                                placeholder="{Lang::T('Enter your password')}" required
                                autocomplete="current-password">
                            <button class="password-toggle" type="button" id="togglePasswordBtn"
                                aria-label="{Lang::T('Toggle Password Visibility')}">
                                <i class="fas fa-eye" id="passwordToggleIcon"></i>
                            </button>
                        </div>
                    </div>
                    {if !empty($captcha_widget)}
                        <div class="captcha-wrapper">{$captcha_widget}</div>
                    {/if}
                    <button class="submit-btn" type="submit" id="submitBtn">
                        <span class="btn-spinner" id="btnSpinner"></span>
                        <span id="btnText">{Lang::T('Login')}</span>
                        <i class="fas fa-arrow-right" id="btnArrow"></i>
                    </button>
                    <div class="back-link-wrap">
                        <a class="back-link" href="{Text::url('login')}">
                            <i class="fas fa-arrow-left"></i>{Lang::T('Go to Member Portal')}
                        </a>
                    </div>
                </form>
                <footer class="login-footer">
                    &copy; {date('Y')} {$_c['CompanyName']}. {Lang::T('All rights reserved.')}
                </footer>
            </div>
        </section>
    </main>
    <script>
        (function () {
            var toggle = document.getElementById('togglePasswordBtn');
            var password = document.getElementById('password');
            var icon = document.getElementById('passwordToggleIcon');
            if (toggle && password && icon) {
                toggle.addEventListener('click', function () {
                    var show = password.type === 'password';
                    password.type = show ? 'text' : 'password';
                    icon.className = show ? 'fas fa-eye-slash' : 'fas fa-eye';
                });
            }
            var form = document.getElementById('adminLoginForm');
            var submit = document.getElementById('submitBtn');
            if (form && submit) {
                form.addEventListener('submit', function () {
                    submit.disabled = true;
                    var spinner = document.getElementById('btnSpinner');
                    var arrow = document.getElementById('btnArrow');
                    var text = document.getElementById('btnText');
                    if (spinner) spinner.style.display = 'inline-block';
                    if (arrow) arrow.style.display = 'none';
                    if (text) text.textContent = 'Signing in...';
                });
            }
        })();
    </script>
</body>
</html>
