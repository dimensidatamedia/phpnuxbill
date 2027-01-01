{* Dimensi Admin chrome override. Original PHPNuxBill header keeps all native navigation and session logic. *}
{include file="default:admin/header.tpl"}

<style id="dimensi-admin-chrome">
:root{
 --dm-primary:#625bf6;--dm-primary-soft:rgba(98,91,246,.11);
 --dm-page:#f5f6fb;--dm-surface:#fff;--dm-text:#20243a;--dm-muted:#858ba3;
 --dm-border:#e9ebf3;--dm-radius:14px;--dm-shadow:0 8px 28px rgba(30,35,90,.055)
}
body.hold-transition.modern-skin-dark{background:var(--dm-page);color:var(--dm-text)}
.main-header{border:0!important;box-shadow:0 2px 16px rgba(30,35,90,.045);background:var(--dm-surface)!important}
.main-header .logo{background:var(--dm-surface)!important;color:var(--dm-text)!important;border:0!important}
.main-header .logo .logo-name{font-weight:800;letter-spacing:-.35px}
.main-header .navbar{background:var(--dm-surface)!important}
.main-header .navbar .sidebar-toggle{color:var(--dm-muted)!important}
.main-header .navbar-custom-menu>.navbar-nav>li>a{color:var(--dm-muted)!important}
.topbar-search-wrap{border:1px solid var(--dm-border)!important;border-radius:11px!important;background:#f9faff!important;box-shadow:none!important}
.topbar-search-wrap:focus-within{border-color:var(--dm-primary)!important;box-shadow:0 0 0 3px var(--dm-primary-soft)!important}
.main-sidebar{background:#20213d!important;box-shadow:5px 0 24px rgba(20,22,55,.08)}
.main-sidebar .sidebar{background:transparent!important}
.sidebar-menu>li.header{background:transparent!important;color:#8588a8!important;padding:22px 18px 9px!important;font-size:10px!important;font-weight:800!important;letter-spacing:1.2px!important;text-transform:uppercase}
.sidebar-menu>li>a{margin:3px 11px!important;padding:12px 13px!important;border-radius:10px!important;color:#b9bbd1!important;border-left:0!important;transition:background .18s ease,color .18s ease}
.sidebar-menu>li>a>span{font-size:13px;font-weight:600}
.sidebar-menu>li>a>.icon{width:19px;height:19px;margin-right:12px;opacity:.9}
.sidebar-menu>li:hover>a{background:rgba(255,255,255,.07)!important;color:#fff!important}
.sidebar-menu>li.active>a,.sidebar-menu>li.menu-open>a{background:rgba(113,105,255,.2)!important;color:#fff!important;border-left:0!important}
.sidebar-menu>li.active>a:before{content:"";position:absolute;left:0;top:10px;bottom:10px;width:3px;border-radius:0 4px 4px 0;background:#8983ff}
.sidebar-menu .treeview-menu{background:rgba(9,10,30,.18)!important;margin:2px 11px 8px!important;padding:6px 0!important;border-radius:10px}
.sidebar-menu .treeview-menu>li>a{padding:9px 12px 9px 46px!important;color:#a9abc4!important;font-size:12px!important}
.sidebar-menu .treeview-menu>li.active>a,.sidebar-menu .treeview-menu>li>a:hover{color:#fff!important;background:transparent!important}
.sidebar-menu .treeview-menu>li.active>a{font-weight:700}
.content-wrapper,.right-side{background:var(--dm-page)!important}
.content-header{padding:24px 24px 8px!important}
.content-header h1{color:var(--dm-text)!important;font-weight:800!important;letter-spacing:-.6px}
.content-header h1 small{color:var(--dm-muted)!important}
.content{padding:14px 24px 30px!important}
.main-footer{background:transparent!important;border:0!important;color:var(--dm-muted)!important;padding:18px 24px!important}
.user-menu>.dropdown-menu{border:1px solid var(--dm-border)!important;border-radius:13px!important;box-shadow:var(--dm-shadow)!important;overflow:hidden}
@media(max-width:767px){
 .content-header{padding:18px 15px 6px!important}
 .content{padding:12px 15px 24px!important}
 .main-sidebar{box-shadow:none}
}
body.dark-mode{
 --dm-page:#111321;--dm-surface:#1b1e30;--dm-text:#eef0fb;--dm-muted:#9da3bc;--dm-border:#30344a
}
body.dark-mode .main-header,body.dark-mode .main-header .logo,body.dark-mode .main-header .navbar{background:var(--dm-surface)!important}
body.dark-mode .topbar-search-wrap{background:#24283d!important;border-color:var(--dm-border)!important}
body.dark-mode .content-wrapper,body.dark-mode .right-side{background:var(--dm-page)!important}
</style>
