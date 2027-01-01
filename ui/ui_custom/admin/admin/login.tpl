<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="color-scheme" content="light">
    <title>{Lang::T('Login')} - {$_c['CompanyName']}</title>
    <link rel="icon" href="{$_favicon}">
    <link rel="apple-touch-icon" href="{$_apple_touch_icon}">
    <link rel="manifest" href="{$_manifest_admin}">
    {include file="theme-color.tpl"}
    {include file="sw-register.tpl"}
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css?family=Rubik:400,400i,500,500i,700,700i&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,300i,400,400i,500,500i,700,700i,900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/fontawesome.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/styles/admin.css?v=1.1.0">
</head>
<body class="admin-login-page">
    <main class="login-card">
        <div class="login-card-inner">
            <a class="logo" href="{Text::url('login')}" aria-label="{$_c['CompanyName']}">
                <span class="logo-mark"><i class="fas fa-layer-group"></i></span>{$_c['CompanyName']}
            </a>

            <section class="login-main">
                <form class="theme-form" action="{Text::url('admin/post')}" method="post" id="adminLoginForm">
                    <h4>{Lang::T('Sign in to account')}</h4>
                    <p>{Lang::T('Enter your username and password to login')}</p>

                    {if isset($notify)}
                        <div class="alert-message {if ($notify_t|default:'') == 's' || strpos($notify, 'alert-success') !== false}alert-success{else}alert-danger{/if}" role="alert">
                            <i class="fas fa-info-circle"></i>
                            <div>{$notify|escape|replace:'&lt;br&gt;':'<br>'|replace:'&lt;b&gt;':'<b>'|replace:'&lt;/b&gt;':'</b>'}</div>
                        </div>
                    {/if}

                    <input type="hidden" name="csrf_token" value="{$csrf_token}">

                    <div class="form-group">
                        <label for="username">{Lang::T('Username')}</label>
                        <input class="form-control" type="text" id="username" name="username"
                            placeholder="{Lang::T('Enter your username')}" required autofocus
                            autocomplete="username">
                    </div>

                    <div class="form-group">
                        <label for="password">{Lang::T('Password')}</label>
                        <div class="form-input">
                            <input class="form-control" type="password" id="password" name="password"
                                placeholder="*********" required autocomplete="current-password">
                            <div class="show-hide">
                                <button type="button" id="togglePasswordBtn" aria-label="{Lang::T('Toggle Password Visibility')}">
                                    <span id="passwordToggleText">Show</span>
                                </button>
                            </div>
                        </div>
                    </div>

                    {if !empty($captcha_widget)}
                        <div class="captcha-wrapper">{$captcha_widget}</div>
                    {/if}

                    <div class="form-group mb-0">
                        <button class="btn-primary" type="submit" id="submitBtn">
                            <span id="btnText">{Lang::T('Sign in')}</span>
                        </button>
                    </div>

                    <a class="login-back" href="{Text::url('login')}">
                        <i class="fas fa-arrow-left"></i> {Lang::T('Go to Member Portal')}
                    </a>
                </form>
                <p class="login-copyright">&copy; {date('Y')} {$_c['CompanyName']}. {Lang::T('All rights reserved.')}</p>
            </section>
        </div>
    </main>

    <script>
        (function () {
            var toggle = document.getElementById('togglePasswordBtn');
            var password = document.getElementById('password');
            var text = document.getElementById('passwordToggleText');
            if (toggle && password && text) {
                toggle.addEventListener('click', function () {
                    var show = password.type === 'password';
                    password.type = show ? 'text' : 'password';
                    text.textContent = show ? 'Hide' : 'Show';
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
</body>
</html>
