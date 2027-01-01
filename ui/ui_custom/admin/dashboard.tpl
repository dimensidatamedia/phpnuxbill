{include file="admin/dimensi/header.tpl"}
{include file="admin/dimensi/loader.tpl"}
<div class="page-wrapper compact-wrapper" id="pageWrapper">
  {include file="admin/dimensi/topbar.tpl"}
  <div class="page-body-wrapper">
    {include file="admin/dimensi/sidebar.tpl"}
    <div class="page-body">
      {include file="admin/dimensi/breadcrumb.tpl"}
      <div class="container-fluid dm-dashboard-content">
        <div class="dash-toolbar d-flex justify-content-end align-items-center mb-3">
          <a href="{Text::url('dashboard')}&refresh=1" class="btn btn-light dash-refresh" title="{Lang::T('Refresh Data')}" onclick="this.classList.add('is-loading')">
            <i class="fa fa-refresh"></i> <span>{Lang::T('Refresh')}</span>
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
            <div class="row widget-grid"><div class="col-12">
              {showWidget widgets=$widgets pos=$pos}
            </div></div>
            {assign pos value=$pos+1}
          {else}
            {assign colss explode(",", $cols)}
            <div class="row widget-grid">
              {foreach $colss as $c}
                <div class="col-md-{$c}">
                  {showWidget widgets=$widgets pos=$pos}
                </div>
                {assign pos value=$pos+1}
              {/foreach}
            </div>
          {/if}
        {/foreach}
        {include file="admin/update-notice.tpl"}
      </div>
      {include file="admin/dimensi/footer.tpl"}
    </div>
  </div>
</div>
{include file="admin/dimensi/scripts.tpl"}
{include file="admin/dimensi/footer-end.tpl"}
