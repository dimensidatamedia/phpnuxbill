{include file="sections/header.tpl"}

<style>
/* Dimensi Admin — dashboard layer. Core controllers and widget data remain untouched. */
:root{--da-bg:#f5f7fb;--da-card:#fff;--da-ink:#172033;--da-muted:#718096;--da-line:#e7ebf2;--da-accent:#5b5ce2;--da-radius:16px}
body{background:var(--da-bg)}
.content-wrapper,.right-side{background:var(--da-bg)}
.content-header{padding-top:24px}
.content-header h1{font-size:25px;font-weight:750;color:var(--da-ink);letter-spacing:-.5px}
.content-header small{color:var(--da-muted)}
.content{padding:18px 24px 32px}
.da-welcome{display:flex;align-items:center;justify-content:space-between;gap:16px;padding:22px 24px;margin:0 0 22px;background:linear-gradient(120deg,#24265f,#5658d9);border-radius:var(--da-radius);color:#fff;box-shadow:0 12px 28px rgba(53,55,145,.16)}
.da-welcome h2{margin:0 0 6px;font-size:22px;font-weight:750;color:#fff}
.da-welcome p{margin:0;color:rgba(255,255,255,.76);font-size:13px}
.da-welcome .da-mark{width:46px;height:46px;border-radius:14px;background:rgba(255,255,255,.15);display:grid;place-items:center;font-size:22px}
.dash-toolbar{display:flex;justify-content:flex-end;gap:8px;margin:0 0 16px}
.dash-refresh{display:inline-flex;align-items:center;gap:8px;padding:9px 14px;border:1px solid var(--da-line);border-radius:10px;background:#fff;color:var(--da-ink);font-weight:600}
.dash-refresh:hover{border-color:var(--da-accent);color:var(--da-accent)}
.dash-slot{min-height:30px}
.dash-block{margin-bottom:20px;background:var(--da-card);border:1px solid var(--da-line);border-radius:var(--da-radius);box-shadow:0 3px 14px rgba(22,34,66,.035);overflow:hidden}
.dash-block .box,.dash-block .box-header,.dash-block .box-body,.dash-block .small-box,.dash-block .info-box{border-radius:var(--da-radius)}
.dash-block .box{border:0;box-shadow:none;margin-bottom:0}
.dash-block .box-header{padding:17px 20px;border-bottom:1px solid var(--da-line)}
.dash-block .box-title{font-weight:700;color:var(--da-ink)}
.dash-block .box-body{padding:18px 20px}
.dash-block .small-box,.dash-block .info-box{box-shadow:none;border:1px solid var(--da-line);overflow:hidden}
.dash-block .small-box h3{font-weight:750}
.dash-block table{border-collapse:separate;border-spacing:0}
.dash-block table thead th{background:#f8f9fc;color:#69758a;font-size:11px;text-transform:uppercase;letter-spacing:.5px}
@media(max-width:767px){.content{padding:14px}.da-welcome{padding:18px;align-items:flex-start}.da-welcome h2{font-size:19px}.da-welcome .da-mark{display:none}}
</style>

<section class="content-header">
    <h1>Dashboard <small>Ringkasan operasional jaringan dan billing</small></h1>
</section>

<section class="content">
    <div class="da-welcome">
        <div>
            <h2>Selamat datang di Dimensi Billing</h2>
            <p>Pantau pelanggan, layanan, transaksi, dan perangkat jaringan dari satu tempat.</p>
        </div>
        <div class="da-mark"><i class="fa fa-line-chart"></i></div>
    </div>

    <div class="dash-toolbar">
        <a href="{Text::url('dashboard')}&refresh=1" class="dash-refresh" title="{Lang::T('Refresh Data')}" onclick="this.classList.add('is-loading')">
            <i class="fa fa-refresh"></i><span>{Lang::T('Refresh')}</span>
        </a>
        {include file="admin/dash-arrange.tpl" kind="widgets" btn="dash-refresh"}
    </div>

    {function showWidget pos=0}
    <div class="dash-slot" data-slot="{$pos}">
        {foreach $widgets as $w}
            {if $w['position'] == $pos}
                <div class="dash-block" data-block="{$w['block']|escape}" data-title="{$w['title']|escape}">
                    {$w['content']}
                </div>
            {/if}
        {/foreach}
    </div>
    {/function}

    {assign dtipe value="dashboard_`$tipeUser`"}
    {assign rows explode(".", $_c[$dtipe])}
    {assign pos 1}
    {foreach $rows as $cols}
        {if $cols == 12}
            <div class="row"><div class="col-md-12">{showWidget widgets=$widgets pos=$pos}</div></div>
            {assign pos value=$pos+1}
        {else}
            {assign colss explode(",", $cols)}
            <div class="row">
                {foreach $colss as $c}
                    <div class="col-md-{$c}">{showWidget widgets=$widgets pos=$pos}</div>
                    {assign pos value=$pos+1}
                {/foreach}
            </div>
        {/if}
    {/foreach}

    {include file="admin/update-notice.tpl"}
</section>

{include file="sections/footer.tpl"}
