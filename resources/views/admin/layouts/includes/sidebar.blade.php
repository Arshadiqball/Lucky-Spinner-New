<div class="sidebar-wrapper sidebar-theme">
            
    <div id="dismiss" class="d-lg-none"><i class="flaticon-cancel-12"></i></div>
    
    <nav id="sidebar">

        <ul class="navbar-nav theme-brand flex-row  d-none d-lg-flex">
            <li class="nav-item d-flex">
                <a href="{{ route('admin.dashboard') }}" class="navbar-brand">
                    <img src="{{ asset('frontend/images/logo-licky.png')}}" class="img-fluid" alt="logo" style="height: 46px; width: 300px;">
                </a>
            </li>
        </ul>
        <?php

$CurrentUrl = url()->current();
?>

        <ul class="list-unstyled menu-categories" id="accordionExample">
            <li class="menu">
               <!--  <a href="{{ route('admin.dashboard') }}" class="dropdown-toggle">
                    <div class="">
                        <i class="flaticon-computer-6 ml-3"></i>
                        <span>Dashboard</span>
                    </div>
                </a> -->
            </li>
            <li class="menu">
                <a href="{{ route('admin.dashboard') }}"  class="dropdown-toggle">
                    <div>
                        <i class="flaticon-computer-6"></i>
                        <span>Dashboard</span>
                    </div>
                </a>
            </li>
              <?php $patterns = array('admin\/customers');
                        $patterns_flattened = implode('|', $patterns);?>
            <li class="menu {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">
                <a href="#stores" data-toggle="{{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? '' : 'collapsed'}}" aria-expanded="false" class="dropdown-toggle">
                    <div class="">
                        <i class="flaticon-copy-line"></i>
                        <span>Users</span>
                    </div>
                    <div>
                        <i class="flaticon-right-arrow"></i>
                    </div>
                </a>
                <ul class="{{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'show' : null}} submenu list-unstyled 
                    {{  
                        'admin.customers',
                       
                    ]) }}"
                     id="stores" data-parent="#accordionExample"
                    >
                    <!-- <li class="{{ is_active('admin.stores') }}">
                        <a href="{{ route('admin.stores') }}">Store List </a>
                    </li> -->
                    <li class="{{ is_active('admin.customers') }}">
                        <a href="{{ route('admin.customers') }}">Customers </a>
                    </li>
                    {{-- <li class="{{ is_active('admin.store_managers') }}">
                        <a href="{{ route('admin.store_managers') }}">Providers list </a>
                    </li> 
                    <li class="{{ is_active('admin.vendors') }}">
                        <a href="{{ route('admin.vendors') }}">Vendor list </a>
                    </li>--}}
                </ul>
            </li>

  
          
        
            <li class="menu">
                <a href="#yachts" data-toggle="collapse" aria-expanded="false" class="dropdown-toggle">
                    <div class="">
                        <i class="flaticon-redo-1"></i>
                        <span>Contests</span>
                    </div>
                    <div>
                        <i class="flaticon-right-arrow"></i>
                    </div>
                </a>
                <ul class="collapse submenu list-unstyled 
                    {{  active_routes([
                        'admin.contest','admin.company','admin.company.create','admin.company.edit'
                    ]) }}"
                     id="yachts" data-parent="#accordionExample"
                    >
                   
                    <li class="{{ is_active('admin.contest') }}">
                        <a href="{{ route('admin.contest') }}">Contest List </a>
                    </li>
                    <li class="{{ is_active('admin.company') }}">
                        <a href="{{ route('admin.company') }}">Company List </a>
                    </li>
                </ul>
            </li>
     
            <li class="menu">
                <a href="#mster" data-toggle="collapse" aria-expanded="false" class="dropdown-toggle">
                    <div class="">
                        <i class="flaticon-redo-1"></i>
                        <span>Master</span>
                    </div>
                    <div>
                        <i class="flaticon-right-arrow"></i>
                    </div>
                </a>
                <ul class="collapse submenu list-unstyled 
                    {{  active_routes([
                        'admin.country',
                        'admin.cities',
                    ]) }}"
                     id="mster" data-parent="#accordionExample"
                    >
                    <li class="{{ is_active('admin.country') }}">
                        <a href="{{ route('admin.country') }}">Country</a>
                    </li>
                    <li class="{{ is_active('admin.cities') }}">
                        <a href="{{ route('admin.cities') }}">Cities</a>
                    </li>
                   
                </ul>
            </li>
            <li class="menu">
                <a href="#reports" data-toggle="collapse" aria-expanded="false" class="dropdown-toggle">
                    <div class="">
                        <i class="flaticon-bar-chart-2"></i>
                        <span>Reports</span>
                    </div>
                    <div>
                        <i class="flaticon-right-arrow"></i>
                    </div>
                </a>
                <ul class="collapse submenu list-unstyled 
                    {{  active_routes([
                        'admin.customers_report',
                        'admin.sales_report',

                    ]) }}"
                     id="reports" data-parent="#accordionExample"
                    >
                    <li class="{{ is_active('admin.customers_report') }}">
                        <a href="{{ route('admin.customers_report') }}">Customer Registrations </a>
                    </li>
                    
                    <li class="{{ is_active('admin.payments_report') }}">
                        <a href="{{ route('admin.payments_report') }}">Payments Reports</a>
                    </li>
                    <li class="{{ is_active('admin.contest_report') }}">
                        <a href="{{ route('admin.contest_report') }}">Contest Reports</a>
                    </li>
                    
                    <!--<li class="{{ is_active('admin.sales_report') }}">-->
                    <!--    <a href="{{ route('admin.sales_report') }}">Sales Report </a>-->
                    <!--</li>-->
                    
                </ul>
            </li>


            <li class="menu">
                <a href="{{ route('admin.contact_quries') }}"  class="dropdown-toggle">
                    <div>
                        <i class="flaticon-user-group"></i>
                        <span>Touch with Us</span>
                    </div>
                </a>
            </li>
            
            <li class="menu">
                <a href="{{ route('admin.notifications') }}"  class="dropdown-toggle">
                    <div>
                        <i class="flaticon-gear"></i>
                        <span>Notification</span>
                    </div>
                </a>
            </li>
            
            <li class="menu">
                <a href="#contents" data-toggle="collapse" aria-expanded="false" class="dropdown-toggle">
                    <div class="">
                        <i class="flaticon-copy"></i>
                        <span>All Pages</span>
                    </div>
                    <div>
                        <i class="flaticon-right-arrow"></i>
                    </div>
                </a>
                <ul class="collapse submenu list-unstyled 
                    {{  active_routes([
                        'admin.contact_details',
                        'admin.partner',
                        'admin.banner',
                        'admin.cms_pages',
                        'admin.policies',
                        'admin.faq.index'
                    ]) }}"
                     id="contents" data-parent="#accordionExample"
                    >
                  
                    <li class="{{ is_active('admin.banner') }}">
                        <a href="{{ route('admin.banner') }}">App Banner </a>
                    </li>
                     
                    <li class="{{ is_active('admin.contact_details') }}">
                        <a href="{{ route('admin.contact_details') }}">Contact Details </a>
                    </li>
                    <li class="{{ is_active('admin.cms_pages') }}">
                        <a href="{{ route('admin.cms_pages') }}">CMS Pages </a>
                    </li>
                    <li class="{{ is_active('admin.policies') }}">
                        <a href="{{ route('admin.policies') }}">Cancellation Policies </a>
                    </li>
                    <li class="{{ is_active('admin.faq.index') }}">
                        <a href="{{ route('admin.faq.index') }}">FAQ’s </a>
                    </li>
                </ul>
            </li>
            
        </ul>
    </nav>

</div>