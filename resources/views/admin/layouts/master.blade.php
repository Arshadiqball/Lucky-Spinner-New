<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, shrink-to-fit=no">
    <title>{{ config('app.name', 'App') }} Admin Panel </title>
    <link rel="icon" type="image/x-icon" href="{{ asset('frontend/images/fav.png')}}" type="image/png" />
    <!-- BEGIN GLOBAL MANDATORY STYLES --> 
    <link href='https://fonts.googleapis.com/css?family=Open+Sans:400,600,700' rel='stylesheet' type='text/css'>
    <link href="{{ asset('admin-assets/bootstrap/css/bootstrap.min.css') }}" rel="stylesheet" type="text/css" />
    <link href="{{ asset('admin-assets/assets/css/plugins.css') }}" rel="stylesheet" type="text/css" />
    <link href="{{ asset('admin-assets/assets/css/all.css') }}" rel="stylesheet" type="text/css" />  
    <!-- END GLOBAL MANDATORY STYLES -->

    <!-- BEGIN PAGE LEVEL PLUGINS/CUSTOM STYLES -->
    <link href="{{ asset('admin-assets/assets/css/support-chat.css') }}" rel="stylesheet" type="text/css" />
    <link href="{{ asset('admin-assets/plugins/maps/vector/jvector/jquery-jvectormap-2.0.3.css') }}" rel="stylesheet" type="text/css" />
    {{-- <link href="{{ asset('admin-assets/plugins/charts/chartist/chartist.css') }}" rel="stylesheet" type="text/css"> --}}
    <link href="{{ asset('admin-assets/assets/css/default-dashboard/style.css') }}" rel="stylesheet" type="text/css" />    
    <link href="{{ asset('') }}admin-assets/assets/css/boxicons.min.css" rel='stylesheet'>
    <link href="{{ asset('') }}admin-assets/assets/css/sidebar.css" rel="stylesheet" type="text/css" />
    <!-- END PAGE LEVEL PLUGINS/CUSTOM STYLES -->  
    <link href="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.css') }}" rel="stylesheet" type="text/css" />
    <link href="{{ asset('') }}admin-assets/assets/css/parsley.css" rel="stylesheet" type="text/css" />
    <link href="{{ asset('') }}admin-assets/assets/css/custom.css" rel="stylesheet" type="text/css" />
    <link href="{{ asset('') }}admin-assets/assets/css/newsidebar.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" type="text/css" href="{{asset('')}}admin-assets/plugins/table/datatable/datatables.css">
    @yield('headerFiles', ' ')

</head>
<body style="background-color: #fff">
<!-- New Sidebar Starts Here -->
<aside class="sidebar-nav-wrapper">
    <div class="navbar-logo">
        <a href="#!">
            <img src="{{ asset('') }}admin-assets/assets/img/lucky_spinner.png" width="160" class="img-fluid" alt="logo" />
        </a>
    </div>
    <nav class="sidebar-nav">
        <ul>
            <?php

            $CurrentUrl = url()->current();
            $uri_arr = explode("/",$_SERVER['REQUEST_URI']);
            ?>
            <?php $patterns = array('admin\/dashboard');
                        $patterns_flattened = implode('|', $patterns);?>
            <li class="nav-item {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">
                <a href="{{ route('admin.dashboard') }}">
                    <span class="icon">
                        <i class="bx bx-grid-alt"></i>
                    </span>
                    <span class="text">Dashboard</span>
                </a>
            </li>
            
            <?php $patterns = array('admin\/customers');
                        $patterns_flattened = implode('|', $patterns);?>
            <li class="nav-item nav-item-has-children {{ (preg_match('/'.$patterns_flattened.'/', $CurrentUrl)  && !in_array('customers_report',$uri_arr)) ? 'active' : null}}">
                <a href="#0" class="{{ (preg_match('/'.$patterns_flattened.'/', $CurrentUrl) && !in_array('customers_report',$uri_arr) ) ? '' : 'collapsed'}}" data-toggle="collapse" data-auto-close="outside" data-target="#ddmenu_1" aria-controls="ddmenu_1" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="icon">
                        <i class="bx bx-user"></i>
                    </span>
                    <span class="text"> Users </span>
                </a>
                <ul id="ddmenu_1" class="collapse dropdown-nav  {{ (preg_match('/'.$patterns_flattened.'/', $CurrentUrl) && !in_array('customers_report',$uri_arr)) ? 'show' : null}}">
                    <li class="{{ is_active('admin.customers') }}">
                        <a href="{{ route('admin.customers') }}"><span class="text"> Customers</span> </a>
                    </li>
                    
                </ul>
            </li>

            <?php $patterns = array('admin\/contest\/','admin\/company','admin\/get_points');
                        $patterns_flattened = implode('|', $patterns);?>

            <li class="nav-item nav-item-has-children {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">

                <a href="#0" class="{{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? '' : 'collapsed'}}" data-toggle="collapse" data-auto-close="outside" data-target="#ddmenu_2" aria-controls="ddmenu_2" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="icon">
                        <i class="flaticon-redo-1"></i>
                    </span>
                    <span class="text"> Contests </span>
                </a>
                <ul id="ddmenu_2" class="collapse dropdown-nav {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'show' : null}}">
                    <li class="{{ is_active('admin.contest') }}">
                        <a href="{{ route('admin.contest') }}"><span class="text">Contest List</span>  </a>
                    </li>
                    <li class="{{ is_active('admin.company') }}">
                        <a href="{{ route('admin.company') }}"><span class="text">Company List</span>  </a>
                    </li>
                    <li class="{{ is_active('admin.get_points') }}">
                        <a href="{{ route('admin.get_points') }}"><span class="text">Get Points</span>  </a>
                    </li>
                </ul>
            </li>
             <?php $patterns = array('admin\/country','admin\/cities','admin\/payment_methods');
                        $patterns_flattened = implode('|', $patterns);?>
            <li class="nav-item nav-item-has-children {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">
                <a href="#0" class="{{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? '' : 'collapsed'}}" data-toggle="collapse" data-auto-close="outside" data-target="#ddmenu_3" aria-controls="ddmenu_3" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="icon">
                        <i class="bx bx-cube"></i>
                    </span>
                    <span class="text"> Master </span>
                </a>
                <ul id="ddmenu_3" class="collapse dropdown-nav {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'show' : null}}">
                    <li class="{{ is_active('admin.country') }}">
                        <a href="{{ route('admin.country') }}"><span class="text">Country</span>  </a>
                    </li>
                    <!-- <li class="{{ is_active('admin.cities') }}">
                        <a href="{{ route('admin.cities') }}"><span class="text">Cities</span>  </a>
                    </li> -->
                     <li class="{{ is_active('admin.payment_methods') }}">
                        <a href="{{ route('admin.payment_methods') }}"><span class="text">Payment Methods</span>  </a>
                    </li>
                </ul>
            </li>
            <?php $patterns = array('admin\/customers_report','admin\/payments_report','admin\/contest_report','admin\/report\/winners');
                        $patterns_flattened = implode('|', $patterns);?>
            <li class="nav-item nav-item-has-children {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">
                <a href="#0" class="{{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? '' : 'collapsed'}}" data-toggle="collapse" data-auto-close="outside" data-target="#ddmenu_4" aria-controls="ddmenu_4" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="icon">
                        <i class='bx bxs-report'></i>
                    </span>
                    <span class="text"> Reports </span>
                </a>
                <ul id="ddmenu_4" class="collapse dropdown-nav {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'show' : null}}">
                    <li class="{{ is_active('admin.customers_report') }}">
                        <a href="{{ route('admin.customers_report') }}"><span class="text">Customer Registrations</span>  </a>
                    </li>
                    
                    <li class="{{ is_active('admin.payments_report') }}">
                        <a href="{{ route('admin.payments_report') }}"><span class="text">Payments Reports</span>  </a>
                    </li>
                    <li class="{{ is_active('admin.contest_report') }}">
                        <a href="{{ route('admin.contest_report') }}">Contest Reports</a>
                    </li>
                    <li class="{{ is_active('admin.report.winners') }}">
                        <a href="{{ route('admin.report.winners') }}">Winners Reports</a>
                    </li>
                </ul>
            </li>

             <?php $patterns = array('admin\/inquiries');
                        $patterns_flattened = implode('|', $patterns);?>
            {{--<li class="nav-item {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">
                <a href="{{ route('admin.contact_quries') }}">
                    <span class="icon">
                        <i class="bx bx-grid-alt"></i>
                    </span>
                    <span class="text">Touch with Us</span>
                </a>
            </li>--}}
            <?php $patterns = array('admin\/notifications');
                        $patterns_flattened = implode('|', $patterns);?>
            <li class="nav-item {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">
                <a href="{{ route('admin.notifications') }}">
                    <span class="icon">
                        <i class="bx bx-bell"></i>
                    </span>
                    <span class="text">Notifications</span>
                </a>
            </li>

             <?php $patterns = array('admin\/banner','admin\/contact_details','admin\/cms_pages','admin\/policies','admin\/faq');
                        $patterns_flattened = implode('|', $patterns);?>
            <li class="nav-item nav-item-has-children {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'active' : null}}">
                <a href="#0" class="{{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? '' : 'collapsed'}}" data-toggle="collapse" data-auto-close="outside" data-target="#ddmenu_5" aria-controls="ddmenu_5" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="icon">
                        <i class='bx bxs-report'></i>
                    </span>
                    <span class="text"> All Pages </span>
                </a>
                <ul id="ddmenu_5" class="collapse dropdown-nav {{preg_match('/'.$patterns_flattened.'/', $CurrentUrl) ? 'show' : null}}">
                   <!--  <li class="{{ is_active('admin.banner') }}">
                        <a href="{{ route('admin.banner') }}"><span class="text">App Banner</span> </a>
                    </li> -->
                     
                    <li class="{{ is_active('admin.contact_details') }}">
                        <a href="{{ route('admin.contact_details') }}"><span class="text">Contact Details</span> </a>
                    </li>
                    <li class="{{ is_active('admin.cms_pages') }}">
                        <a href="{{ route('admin.cms_pages') }}"><span class="text">CMS Pages</span> </a>
                    </li>
                   <!--  <li class="{{ is_active('admin.policies') }}">
                        <a href="{{ route('admin.policies') }}"><span class="text">Cancellation Policies</span> </a>
                    </li> -->
                     <li class="{{ is_active('admin.faq.index') }}">
                        <a href="{{ route('admin.faq.index') }}"><span class="text">FAQ’s</span> </a>
                    </li>
                </ul>
            </li>

        </ul>
    </nav>
</aside>
<div class="overlay"></div>
<!-- ======== sidebar-nav end =========== -->

<!-- New Sidebar Ends Here -->


<!-- ======== main-wrapper start =========== -->
<main class="main-wrapper">
    <!-- <div class="container-fluid d-none">
        <div class="page-header">
            <div class="page-title">
                <h3>{{ $page_heading ?? '' }}</h3>
                <div class="crumbs">
                    <ul id="breadcrumbs" class="breadcrumb">
                        <li>
                            <a href="{{ url('admin/dashboard') }}"><i class="flaticon-home-fill"></i></a>
                        </li>
                        <li><a onclick="window.history.back()" href="#">{{ $page_heading ?? '' }}</a></li>
                        <?php if(isset($mode)) { ?>
                        <li class="active"><a href="#">{{ $mode ?? '' }}</a></li>
                        <?php } ?>
                    </ul>
                </div>
            </div>
        </div>
    </div> -->

    <!-- ======== Header start =========== -->
    <header class="header">
        <div class="container-fluid">
            <div class="row">
                <div class="col-lg-5 col-md-5 col-6">
                    <div class="header-left d-flex align-items-center">
                        <div class="menu-toggle-btn mr-20">
                            <button id="menu-toggle" class="main-btn primary-btn btn-hover"><i class="bx bx-chevron-left"></i> Menu</button>
                        </div>
                    </div>
                </div>
                <div class="col-lg-7 col-md-7 col-6">
                    <div class="header-right">
                        <!-- profile start -->
                        <div class="profile-box ml-15">
                            <button class="dropdown-toggle bg-transparent border-0" type="button" id="profile" data-toggle="dropdown" aria-expanded="false">
                                <div class="profile-info">
                                    <div class="info">
                                        <h6 class="text-white mb-0">Hi, Admin</h6>
                                        <div class="image">
                                            <img src="{{ asset('') }}admin-assets/assets/img/user-admin.svg" alt="" />
                                            <span class="status"></span>
                                        </div>
                                    </div>
                                </div>
                                <i class="bx bx-chevron-down"></i>
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profile">
                                <li>
                                    <a href="{{ url('admin/dashboard') }}"> <i class="bx bx-grid-alt"></i> Dashboard </a>
                                </li>
                                <li>
                                    <a href='{{ route("admin.change.password") }}'> <i class="bx bxs-key"></i> Change Password </a>
                                </li>
                                <li>
                                    <a href="{{ url('admin/logout') }}"> <i class="bx bx-log-out-circle"></i> Sign Out </a>
                                </li>
                            </ul>
                        </div>
                        <!-- profile end -->
                    </div>
                </div>
            </div>
        </div>
    </header>
    <!-- ========== Header end ========== -->

    <section class="section">
        <div class="container-fluid">
            <!-- ========== title-wrapper start ========== -->
            <div class="title-wrapper pt-30 pb-10 d-none">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <div class="title mb-30">
                            <h2>{{ $page_heading ?? '' }}</h2>
                        </div>
                    </div>
                    <!-- end col -->
                    <div class="col-md-6">
                        <div class="breadcrumb-wrapper mb-30">
                            <nav aria-label="breadcrumb">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item">
                                        <a href="{{ url('admin/dashboard') }}">
                                            <i class="bx bx-home-alt"></i>
                                        </a>
                                    </li>
                                    <li class="breadcrumb-item">
                                        <a onclick="window.history.back()" href="#">{{ $page_heading ?? '' }}</a>
                                    </li>
                                    <?php if(isset($mode)) { ?>
                                    <li class="breadcrumb-item active">
                                        <a href="#">{{ $mode ?? '' }}</a>
                                    </li>
                                    <?php } ?>
                                </ol>
                            </nav>
                        </div>
                    </div>
                    <!-- end col -->
                </div>
                <!-- end row -->
            </div>

            @yield('content')
        </div>
    </section>

    <footer class="footer">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12 order-last order-md-first">
                    <div class="copyright text-center text-md-start">
                        <p class="text-sm mb-0 text-black">
                            &#xA9; {{ date('Y') }}
                            <a href="#!" class="text-black" rel="nofollow" target="_blank">
                                {{ config('global.site_name') }}
                            </a>
                        </p>
                    </div>
                </div>
            </div>
            <!-- end row -->
        </div>
        <!-- end container -->
    </footer>

    <!-- </section> -->

    @yield('footer')
</main>

<!-- ======== main-wrapper end =========== -->


    <section class="mobile-sections">
           <div class="text-center">
                <img src="{{ asset('') }}admin-assets/assets/img/lucky_spinner.png" width="220" class="img-fluid mb-4" alt="">
                <h3>Login Dashboard on Laptop or Desktop Only</h3>
           </div>
    </section>


    <!-- BEGIN GLOBAL MANDATORY SCRIPTS -->
    <script src="{{ asset('admin-assets/assets/js/libs/jquery-3.1.1.min.js') }}"></script>
    <script src="{{ asset('admin-assets/bootstrap/js/popper.min.js') }}"></script>
    <script src="{{ asset('admin-assets/bootstrap/js/bootstrap.min.js') }}"></script>
    <script src="{{ asset('admin-assets/plugins/scrollbar/jquery.mCustomScrollbar.concat.min.js') }}"></script>
    <script src="{{ asset('admin-assets/assets/js/all.js') }}"></script>
    <script src="{{ asset('admin-assets/assets/js/app.js') }}"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.5.0/chart.min.js" integrity="sha512-asxKqQghC1oBShyhiBwA+YgotaSYKxGP1rcSYTDrB0U6DxwlJjU59B67U8+5/++uFjcuVM8Hh5cokLjZlhm3Vg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
     <script
            src="https://cdnjs.cloudflare.com/ajax/libs/parsley.js/2.9.2/parsley.min.js"
            integrity="sha512-eyHL1atYNycXNXZMDndxrDhNAegH2BDWt1TmkXJPoGf1WLlNYt08CSjkqF5lnCRmdm3IrkHid8s2jOUY4NIZVQ=="
            crossorigin="anonymous"
            referrerpolicy="no-referrer"
        ></script>
    {{-- <script>
        $(document).ready(function() {
            App.init();
        });
    </script> --}}
    <script src="{{ asset('admin-assets/assets/js/custom.js') }}"></script>
    <!-- END GLOBAL MANDATORY SCRIPTS -->

    <!-- BEGIN PAGE LEVEL PLUGINS/CUSTOM SCRIPTS -->

    <script src="{{ asset('admin-assets/plugins/maps/vector/jvector/jquery-jvectormap-2.0.3.min.js') }}"></script>




    {{-- <script src="{{ asset('admin-assets/assets/js/default-dashboard/default-custom.js') }}"></script> --}}

    <!-- BEGIN PAGE LEVEL PLUGINS/CUSTOM SCRIPTS -->
<script src="{{ asset('admin-assets/plugins/editors/tinymce/tinymce.min.js') }}"></script>
<script src="{{ asset('admin-assets/plugins/editors/tinymce/editor_tinymce.js') }}"></script>
    <script src="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.js') }}"></script>
    <script>
        tinymce.init({
        selector: '.description'
      });
       
    // Toaster options
    toastr.options = {
        "closeButton": false,
        "debug": false,
        "newestOnTop": false,
        "progressBar": false,
        "rtl": false,
        "positionClass": "toast-top-right",
        "preventDuplicates": false,
        "onclick": null,
        "showDuration": 300,
        "hideDuration": 1000,
        "timeOut": 1000,
        "extendedTimeOut": 1000,
        "showEasing": "swing",
        "hideEasing": "linear",
        "showMethod": "fadeIn",
        "hideMethod": "fadeOut"
    }

    const $loading = $("#LoaderDiv").hide();
        $(document)
            .ajaxStart(function() {
                $loading.show();
            })
            .ajaxStop(function() {
                $loading.hide();
            });

        $('body').off('change', '[data-role="active-switch"]');
        $('body').on('change', '[data-role="active-switch"]', function(e) {
            var $this = $(this);
            var status = $this.is(':checked') == 1 ? 1 : 0;

            $.post($this.data('href'), {
                'status': status,
                '_token':$('[name="_token"]').val()

            }, function(res) {
                
                if ( res.success ) {
                     toastr["success"](res.message);                   
                   
                } else {
                    toastr["error"](res.message);
                }
            });
        });

        function readURL(input,cls) {
            var url = input.value;
            var ext = url.substring(url.lastIndexOf('.') + 1).toLowerCase();
            if (input.files && input.files[0]&& (ext == "gif" || ext == "png" || ext == "jpeg" || ext == "jpg")) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $('.'+cls).attr('src', e.target.result);
                }

                reader.readAsDataURL(input.files[0]);
            }else{
                 $('.'+cls).attr('src', '/assets/no_preview.png');
            }
        }

        $('.imgupload').on('change', function() {
        readURL(this, $(this).attr('preview'));
        });
    </script>

    <script>
        /* ========= sidebar toggle ======== */
        const sidebarNavWrapper = document.querySelector(".sidebar-nav-wrapper");
        const mainWrapper = document.querySelector(".main-wrapper");
        const menuToggleButton = document.querySelector("#menu-toggle");
        const menuToggleButtonIcon = document.querySelector("#menu-toggle i");
        const overlay = document.querySelector(".overlay");

        menuToggleButton.addEventListener("click", () => {
        sidebarNavWrapper.classList.toggle("active");
        overlay.classList.add("active");
        mainWrapper.classList.toggle("active");

        if (document.body.clientWidth > 1200) {
            if (menuToggleButtonIcon.classList.contains("bx-chevron-left")) {
            menuToggleButtonIcon.classList.remove("bx-chevron-left");
            menuToggleButtonIcon.classList.add("bx-menu");
            } else {
            menuToggleButtonIcon.classList.remove("bx-menu");
            menuToggleButtonIcon.classList.add("bx-chevron-left");
            }
        } else {
            if (menuToggleButtonIcon.classList.contains("bx-chevron-left")) {
            menuToggleButtonIcon.classList.remove("bx-chevron-left");
            menuToggleButtonIcon.classList.add("bx-menu");
            }
        }
        });
            overlay.addEventListener("click", () => {
            sidebarNavWrapper.classList.remove("active");
            overlay.classList.remove("active");
            mainWrapper.classList.remove("active");
        });
    </script>

    @yield('footerJs', ' ')
</body>
</html>