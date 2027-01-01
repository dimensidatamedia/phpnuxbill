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
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/font-awesome.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/icofont.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/themify.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/flag-icon.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/feather-icon.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/slick.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/slick-theme.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/scrollbar.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/animate.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/bootstrap.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/color-1.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/style.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/responsive.css">
</head>
<body class="admin-login-page">
    <div class="container-fluid p-0">
        <div class="row m-0">
            <div class="col-12 p-0">
                <div class="login-card">
                    <div>
                        <div>
                            <a class="logo" href="{Text::url('login')}" aria-label="{$_c['CompanyName']}">
                                <img class="img-fluid" src="{$app_url}/ui/ui_custom/admin/assets/images/logo.png" alt="{$_c['CompanyName']}">
                            </a>
                        </div>
                        <div class="login-main">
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
                                    <label class="col-form-label" for="username">{Lang::T('Username')}</label>
                                    <input class="form-control" type="text" id="username" name="username" placeholder="{Lang::T('Enter your username')}" required autofocus autocomplete="username">
                                </div>

                                <div class="form-group">
                                    <label class="col-form-label" for="password">{Lang::T('Password')}</label>
                                    <div class="form-input position-relative">
                                        <input class="form-control" type="password" id="password" name="password" required placeholder="*********" autocomplete="current-password">
                                        <div class="show-hide">
                                            <button type="button" id="togglePasswordBtn" aria-label="{Lang::T('Toggle Password Visibility')}" aria-pressed="false">
                                                <span class="show" id="passwordToggleText"></span>
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                {if !empty($captcha_widget)}
                                    <div class="captcha-wrapper">{$captcha_widget}</div>
                                {/if}

                                <div class="form-group mb-0">
                                    <div class="text-end mt-3">
                                        <button class="dimensi-login-submit" type="submit" id="submitBtn" style="display:block!important;width:100%!important;min-height:44px!important;padding:10px 15px!important;border:1px solid #7366ff!important;border-radius:5px!important;background:#7366ff!important;background-color:#7366ff!important;color:#ffffff!important;font-family:Rubik,sans-serif!important;font-size:14px!important;font-weight:500!important;line-height:1.5!important;opacity:1!important;visibility:visible!important;cursor:pointer!important;">
                                            <span id="btnText">{Lang::T('Sign in')}</span>
                                        </button>
                                    </div>
                                </div>

                                <a class="login-back" href="{Text::url('login')}">
                                    <i class="fas fa-arrow-left"></i> {Lang::T('Go to Member Portal')}
                                </a>
                            </form>
                            <p class="login-copyright">&copy; {date('Y')} {$_c['CompanyName']}. {Lang::T('All rights reserved.')}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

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
</body>
</html>
