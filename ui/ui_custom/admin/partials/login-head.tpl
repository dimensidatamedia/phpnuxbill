{* Dimensi Template: partial/header.php + partial/style.php *}
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Panel administrasi {$_c['CompanyName']}">
    <meta name="author" content="{$_c['CompanyName']}">
    <meta name="theme-color" content="#ffffff">
    <link rel="icon" href="{$_favicon}" type="image/x-icon">
    <link rel="shortcut icon" href="{$_favicon}" type="image/x-icon">
    <title>{$_c['CompanyName']} | Admin Panel</title>
    <link href="https://fonts.googleapis.com/css?family=Rubik:400,400i,500,500i,700,700i&amp;display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,300i,400,400i,500,500i,700,700i,900&amp;display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/font-awesome.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/icofont.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/themify.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/flag-icon.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/feather-icon.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/slick.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/slick-theme.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/scrollbar.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/animate.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/vendors/bootstrap.css">
    <link id="color" rel="stylesheet" href="{$app_url}/ui/ui_custom/admin/assets/css/color-1.css" media="screen">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/style.css">
    <link rel="stylesheet" type="text/css" href="{$app_url}/ui/ui_custom/admin/assets/css/responsive.css">
    {include file="theme-color.tpl"}
    {include file="sw-register.tpl"}
</head>
<body>