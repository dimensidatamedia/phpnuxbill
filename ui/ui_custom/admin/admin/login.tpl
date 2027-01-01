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
    <style>
        :root {
            color-scheme: light;
            --page: #f3f6fb;
            --surface: #ffffff;
            --ink: #17233b;
            --muted: #78859b;
            --line: #e5eaf2;
            --accent: #536dfe;
            --accent-dark: #4058e8;
            --soft: #edf1ff;
            --shadow: 0 24px 70px rgba(28, 43, 75, .12);
        }
        * { box-sizing: border-box; }
        html, body { min-height: 100%; }
        body {
            margin: 0;
            font-family: 'DM Sans', sans-serif;
            color: var(--ink);
            background:
                radial-gradient(circle at 12% 12%, rgba(83,109,254,.11), transparent 28rem),
                radial-gradient(circle at 90% 88%, rgba(39,190,170,.10), transparent 25rem),
                var(--page);
        }
        .login-shell {
            min-height: 100vh;
            display: grid;
            grid-template-columns: minmax(0, 1.05fr) minmax(420px, .95fr);
            max-width: 1440px;
            margin: 0 auto;
            padding: 34px;
            gap: 34px;
            align-items: stretch;
        }
        .brand-panel {
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 690px;
            padding: clamp(34px, 5vw, 72px);
            border-radius: 30px;
            color: #fff;
            background: linear-gradient(145deg, #17264b 0%, #263f82 54%, #536dfe 100%);
            box-shadow: 0 28px 70px rgba(34, 54, 112, .22);
        }
        .brand-panel:before, .brand-panel:after {
            content: "";
            position: absolute;
            border: 1px solid rgba(255,255,255,.13);
            border-radius: 50%;
            pointer-events: none;
        }
        .brand-panel:before { width: 560px; height: 560px; right: -210px; top: -190px; }
        .brand-panel:after { width: 390px; height: 390px; right: -120px; top: -105px; }
        .brand-content, .brand-bottom { position: relative; z-index: 1; }
        .brand-mark {
            display: inline-flex;
            align-items: center;
            gap: 12px;
            font: 800 18px 'Manrope', sans-serif;
            letter-spacing: -.4px;
        }
        .brand-icon {
            width: 44px; height: 44px; display: grid; place-items: center;
            border: 1px solid rgba(255,255,255,.24);
            border-radius: 14px; background: rgba(255,255,255,.13);
            font-size: 19px;
        }
        .eyebrow {
            display: inline-flex; align-items: center; gap: 9px;
            margin-top: clamp(76px, 12vh, 140px);
            color: #cbd5ff; font-size: 11px; font-weight: 700;
            letter-spacing: 2px; text-transform: uppercase;
        }
        .eyebrow:before { content: ""; width: 25px; height: 2px; background: #8fa1ff; }
        .brand-panel h1 {
            max-width: 580px; margin: 22px 0 18px;
            font: 800 clamp(38px, 4.5vw, 62px)/1.08 'Manrope', sans-serif;
            letter-spacing: -2.6px;
        }
        .brand-panel .lead {
            max-width: 470px; margin: 0;
            color: rgba(255,255,255,.73); font-size: 16px; line-height: 1.8;
        }
        .security-note {
            display: flex; align-items: center; gap: 14px;
            padding-top: 24px; border-top: 1px solid rgba(255,255,255,.18);
            color: rgba(255,255,255,.78); font-size: 12px; line-height: 1.6;
        }
        .security-note i { color: #aab8ff; font-size: 19px; }
        .login-side { display: flex; align-items: center; justify-content: center; padding: 28px 3vw; }
        .login-card { width: 100%; max-width: 440px; }
        .mobile-brand { display: none; }
        .login-heading { margin-bottom: 34px; }
        .admin-pill {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 8px 12px; border-radius: 999px;
            background: var(--soft); color: var(--accent);
            font-size: 11px; font-weight: 700; letter-spacing: .7px; text-transform: uppercase;
        }
        .login-heading h2 {
            margin: 22px 0 9px; font: 800 32px/1.2 'Manrope', sans-serif;
            letter-spacing: -1.2px;
        }
        .login-heading p { margin: 0; color: var(--muted); font-size: 14px; line-height: 1.7; }
        .alert-message {
            display: flex; gap: 11px; align-items: flex-start;
            padding: 13px 15px; margin: 0 0 22px;
            border-radius: 12px; font-size: 13px; line-height: 1.55;
        }
        .alert-danger { color: #a93245; background: #fff0f2; border: 1px solid #ffd9df; }
        .alert-success { color: #18794e; background: #eaf8f0; border: 1px solid #c9eed9; }
        .form-group { margin-bottom: 21px; }
        .input-label { display: block; margin-bottom: 9px; color: #34415a; font-size: 12px; font-weight: 700; }
        .input-wrap { position: relative; }
        .input-wrap > i {
            position: absolute; left: 16px; top: 50%; transform: translateY(-50%);
            color: #98a4b8; font-size: 15px; pointer-events: none;
        }
        .custom-input {
            width: 100%; height: 54px; padding: 0 48px;
            border: 1px solid var(--line); border-radius: 13px;
            outline: none; background: var(--surface); color: var(--ink);
            font: 500 14px 'DM Sans', sans-serif; transition: .2s ease;
        }
        .custom-input::placeholder { color: #a6afbf; }
        .custom-input:focus { border-color: var(--accent); box-shadow: 0 0 0 4px rgba(83,109,254,.11); }
        .password-toggle {
            position: absolute; right: 10px; top: 50%; transform: translateY(-50%);
            width: 34px; height: 34px; border: 0; border-radius: 9px;
            color: #8b97aa; background: transparent; cursor: pointer;
        }
        .password-toggle:hover { color: var(--accent); background: var(--soft); }
        .captcha-wrapper { margin: 5px 0 20px; overflow-x: auto; }
        .submit-btn {
            display: flex; align-items: center; justify-content: center; gap: 12px;
            width: 100%; height: 55px; border: 0; border-radius: 13px;
            color: #fff; background: linear-gradient(105deg, var(--accent), #7185ff);
            box-shadow: 0 10px 22px rgba(83,109,254,.24);
            font: 700 14px 'DM Sans', sans-serif; cursor: pointer;
            transition: transform .2s, box-shadow .2s, opacity .2s;
        }
        .submit-btn:hover { transform: translateY(-2px); box-shadow: 0 14px 26px rgba(83,109,254,.3); }
        .submit-btn:disabled { opacity: .75; cursor: wait; transform: none; }
        .btn-spinner {
            display: none; width: 16px; height: 16px;
            border: 2px solid rgba(255,255,255,.4); border-top-color: #fff;
            border-radius: 50%; animation: spin .7s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }
        .back-link-wrap { margin-top: 26px; text-align: center; }
        .back-link { color: var(--muted); text-decoration: none; font-size: 12px; font-weight: 600; }
        .back-link:hover { color: var(--accent); }
        .back-link i { margin-right: 7px; }
        .login-footer { margin-top: 54px; color: #a0aabc; text-align: center; font-size: 11px; }
        @media (prefers-color-scheme: dark) {
            body { --page:#101827; --surface:#172235; --ink:#e8edf7; --muted:#9aa8bd; --line:#2a3850; --soft:#202d4c; background:radial-gradient(circle at 12% 12%,rgba(83,109,254,.14),transparent 28rem),#101827; }
            .input-label { color:#c4cee0; }
            .alert-danger { color:#ffb6c0; background:#351f2a; border-color:#58303c; }
            .alert-success { color:#a7e8c3; background:#183329; border-color:#285541; }
        }
        @media (max-width: 900px) {
            .login-shell { grid-template-columns: 1fr; max-width: 560px; padding: 20px; gap: 0; }
            .brand-panel { display: none; }
            .login-side { min-height: calc(100vh - 40px); padding: 28px 12px; }
            .mobile-brand { display: flex; align-items: center; gap: 10px; margin-bottom: 42px; font: 800 16px 'Manrope',sans-serif; }
            .mobile-brand .brand-icon { color: var(--accent); background: var(--soft); border-color: transparent; }
            .login-heading h2 { font-size: 29px; }
            .login-footer { margin-top: 42px; }
        }
        @media (max-width: 420px) {
            .login-shell { padding: 12px; }
            .login-side { padding: 20px 8px; }
        }
    </style>
</head>
<body>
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
