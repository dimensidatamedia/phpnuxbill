<div class="sidebar-wrapper" sidebar-layout="stroke-svg">
  <div>
    <div class="logo-wrapper">
      <a href="{Text::url('dashboard')}"><img class="img-fluid for-light" src="{$app_url}/ui/ui_custom/assets/dimensi-admin/images/logo/logo.png" alt="Dimensi Data Media"><img class="img-fluid for-dark" src="{$app_url}/ui/ui_custom/assets/dimensi-admin/images/logo/logo_dark.png" alt="Dimensi Data Media"></a>
      <div class="back-btn"><i class="fa fa-angle-left"></i></div>
      <div class="toggle-sidebar"><i class="status_toggle middle sidebar-toggle" data-feather="grid"></i></div>
    </div>
    <div class="logo-icon-wrapper"><a href="{Text::url('dashboard')}"><img class="img-fluid" src="{$app_url}/ui/ui_custom/assets/dimensi-admin/images/logo/logo-icon.png" alt="Dimensi"></a></div>
    <nav class="sidebar-main">
      <div class="left-arrow" id="left-arrow"><i data-feather="arrow-left"></i></div>
      <div id="sidebar-menu">
        <ul class="sidebar-links" id="simple-bar" data-simplebar>
          <li class="back-btn"><a href="{Text::url('dashboard')}"><img class="img-fluid" src="{$app_url}/ui/ui_custom/assets/dimensi-admin/images/logo/logo-icon.png" alt="Dimensi"></a><div class="mobile-back text-end"><span>Back</span><i class="fa fa-angle-right ps-2"></i></div></li>
          <li class="sidebar-main-title"><div><h6>General</h6></div></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title link-nav" href="{Text::url('dashboard')}"><i data-feather="home"></i><span>Dashboard</span></a></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title link-nav" href="{Text::url('customers')}"><i data-feather="users"></i><span>Customers</span></a></li>
          <li class="sidebar-main-title"><div><h6>Billing & Services</h6></div></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title" href="#"><i data-feather="package"></i><span>Customer Services</span></a>
            <ul class="sidebar-submenu">
              <li><a href="{Text::url('plan/list')}">Active Customers</a></li>
              <li><a href="{Text::url('plan/refill')}">Refill Customer</a></li>
              <li><a href="{Text::url('plan/voucher')}">Vouchers</a></li>
              <li><a href="{Text::url('plan/recharge')}">Recharge Customer</a></li>
              <li><a href="{Text::url('plan/deposit')}">Refill Balance</a></li>
              <li><a href="{Text::url('coupons')}">Coupons</a></li>
            </ul>
          </li>
          {if in_array($_admin['user_type'], ['SuperAdmin','Admin'])}
          <li class="sidebar-list"><a class="sidebar-link sidebar-title" href="#"><i data-feather="wifi"></i><span>Network</span></a>
            <ul class="sidebar-submenu">
              <li><a href="{Text::url('services/hotspot')}">Hotspot</a></li>
              <li><a href="{Text::url('services/pppoe')}">PPPoE</a></li>
              <li><a href="{Text::url('services/vpn')}">VPN</a></li>
              <li><a href="{Text::url('bandwidth/list')}">Bandwidth</a></li>
              <li><a href="{Text::url('routers')}">Routers</a></li>
              <li><a href="{Text::url('pool/list')}">IP Pools</a></li>
              <li><a href="{Text::url('pool/port')}">IP Pool Ports</a></li>
              <li><a href="{Text::url('radius/nas-list')}">RADIUS NAS</a></li>
              <li><a href="{Text::url('radius/pppoe-accounts')}">PPPoE Accounts</a></li>
              <li><a href="{Text::url('maps/customer')}">Customer Map</a></li>
              <li><a href="{Text::url('maps/routers')}">Router Map</a></li>
            </ul>
          </li>
          {/if}
          <li class="sidebar-main-title"><div><h6>Reports</h6></div></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title link-nav" href="{Text::url('reports')}"><i data-feather="bar-chart-2"></i><span>Reports</span></a></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title link-nav" href="{Text::url('invoices')}"><i data-feather="file-text"></i><span>Invoices</span></a></li>
          {if in_array($_admin['user_type'], ['SuperAdmin','Admin'])}
          <li class="sidebar-main-title"><div><h6>Administration</h6></div></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title" href="#"><i data-feather="settings"></i><span>System Settings</span></a>
            <ul class="sidebar-submenu">
              <li><a href="{Text::url('settings/app')}">Application</a></li>
              <li><a href="{Text::url('settings/users')}">Admin Users</a></li>
              <li><a href="{Text::url('settings/devices')}">Devices</a></li>
              <li><a href="{Text::url('settings/maintenance')}">Maintenance</a></li>
              <li><a href="{Text::url('paymentgateway')}">Payment Gateway</a></li>
              <li><a href="{Text::url('pluginmanager')}">Plugins</a></li>
            </ul>
          </li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title link-nav" href="{Text::url('logs/phpnuxbill')}"><i data-feather="activity"></i><span>System Logs</span></a></li>
          {/if}
          <li class="sidebar-main-title"><div><h6>Account</h6></div></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title link-nav" href="{Text::url('settings/users-view/', $_admin['id'])}"><i data-feather="user"></i><span>My Account</span></a></li>
          <li class="sidebar-list"><a class="sidebar-link sidebar-title link-nav" href="{Text::url('logout')}"><i data-feather="log-out"></i><span>Logout</span></a></li>
        </ul>
      </div>
      <div class="right-arrow" id="right-arrow"><i data-feather="arrow-right"></i></div>
    </nav>
  </div>
</div>