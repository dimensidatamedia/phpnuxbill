{include file="admin/partials/header.tpl"}
<body>
<div class="container-fluid p-0">
    <div class="row m-0">
        <div class="col-12 p-0">
            <div class="login-card" style="background-image: url('{$app_url}/ui/ui_custom/admin/assets/images/login_bg.jpg'); background-position: center center; background-size: cover; background-repeat: no-repeat;">
                <div>
                    <div>
                        <a class="logo" href="{Text::url('login')}">
                            <img class="img-fluid for-light" src="{$app_url}/ui/ui_custom/admin/assets/images/logo.png" alt="{$_c['CompanyName']}">
                        </a>
                    </div>
                    <div class="login-main">
                        <form class="theme-form" action="{Text::url('admin/post')}" method="post">
                            <h4>Sign in to account</h4>
                            <p>Enter your username and password to login</p>

                            {if isset($notify)}
                                <div class="alert alert-danger" role="alert">{$notify}</div>
                            {/if}

                            <input type="hidden" name="csrf_token" value="{$csrf_token}">

                            <div class="form-group">
                                <label class="col-form-label" for="username">{Lang::T('Username')}</label>
                                <input class="form-control" type="text" id="username" name="username" required placeholder="{Lang::T('Enter your username')}" autocomplete="username">
                            </div>

                            <div class="form-group">
                                <label class="col-form-label" for="password">{Lang::T('Password')}</label>
                                <div class="form-input position-relative">
                                    <input class="form-control" type="password" id="password" name="password" required placeholder="*********" autocomplete="current-password">
                                    <div class="show-hide"><span class="show"></span></div>
                                </div>
                            </div>

                            {if !empty($captcha_widget)}
                                <div class="form-group">{$captcha_widget}</div>
                            {/if}

                            <div class="form-group mb-0">
                                <div class="text-end mt-3">
                                    <button class="btn btn-primary btn-block w-100" style="background-color:#7366FF !important; border-color:#7366FF !important; color:#FFFFFF !important;" type="submit">Sign in</button>
                                </div>
                            </div>

                            <p class="mt-4 mb-0 text-center">
                                <a class="ms-2" href="{Text::url('login')}">{Lang::T('Go to Member Portal')}</a>
                            </p>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
{include file="admin/partials/scripts.tpl"}
{include file="admin/partials/footer-end.tpl"}