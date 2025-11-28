<header id="header-container" class="header head-tr db-top-header ">
    <!-- Header -->
    <div id="header" class="">
        <div class="container container-header">
            <!-- Left Side Content -->
            <div class="left-side">
                <!-- Logo -->
                <div id="logo">
                    <a href="{{route('home')}}" class="logo-norm"><img src="{{ asset('frontend/images/logo.svg')}}" alt="" /></a>
                    <a href="{{route('home')}}" class="logo-sticky"><img src="{{ asset('frontend/images/logo.svg')}}" alt="" /></a>
                </div>
                <!-- Mobile Navigation -->
                <div class="mmenu-trigger">
                    <button class="hamburger hamburger--collapse" type="button">
                        <span class="hamburger-box">
                            <span class="hamburger-inner"></span>
                        </span>
                    </button>
                </div>
                <!-- Main Navigation -->
                <nav id="navigation" class="style-1">
                    <ul id="responsive">
                        <li><a href="{{route('aboutus')}}">About Us</a></li>
                        <li><a href="{{url('listing')}}?offers=1">Deals/Offers</a></li>
                        <li><a href="{{route('services')}}">Services</a></li>
                         <li><a href="{{route('landlord')}}">Land Lord</a></li>
                        @if(Auth::user())
                        <li class="d-none d-xl-none d-block d-lg-block "><a href="{{route('dashboard')}}">DashBoard</a></li>
                        @else
                        <!--<li class="d-none d-xl-none d-block d-lg-block show-reg-form modal-open"><a href="#">Login</a></li>
                        <li class="d-none d-xl-none d-block d-lg-block show-reg-form modal-open"><a href="#">Register</a></li>-->
                        @endif
                    </ul>
                </nav>
                <!-- Main Navigation / End -->
            </div>
            <!-- Left Side Content / End -->

            <!-- Right Side Content / End -->
            <!-- <div class="right-side d-none d-none d-lg-none d-xl-flex">
            <div class="header-widget">
                <a href="#" class="button border">Login & Register
                </a>
            </div>
        </div> -->
            <!-- Right Side Content / End -->

                   <!-- Right Side Content / End -->
                   <div class="header-NavBar">
                        <div class="select-lang header-user-menu user-menu add d-none d-lg-none d-xl-flex">
                            <div class="lang-wrap">
                                <div class="show-lang">
                                    <span><i class="fas fa-globe-americas"></i><strong> {{ Config::get('languages')[App::getLocale()] }}</strong></span><i class="fa fa-caret-down arrlan"></i>
                                </div>
                                <ul class="lang-tooltip lang-action no-list-style">
                                    @foreach (Config::get('languages') as $lang => $language)
                                        <li><a href="{{ route('lang.switch', $lang) }}"  @if ($lang != App::getLocale()) class="current-lan"  @endif data-lantext="{{ $lang }}">{{$language}}</a></li>
                                    @endforeach
                                </ul>
                            </div>
                        </div>
                                <!-- Header Widget -->
                                <div class="login-register-btn">
                                    <!-- header-widget -->
                                    @if(Auth::user())
                                    <div class="header-user-menu user-menu add">
                                        <div class="header-user-name">
                                            <span>
                                                @if(Auth::user()->image)
                                                    <img src="{{public_url()}}{{ Auth::user()->image }}" alt="avatar" class="img-fluid profile-img">
                                                @else
                                                    <img src="{{ asset('frontend/images/testimonials/ts-1.jpg')}}" alt="avatar" class="img-fluid profile-img">
                                                @endif
                                            </span>{{Auth::user()->name}}
                                        </div>
                                        <ul>
                                            <li><a href="{{route('dashboard')}}">Dash Board</a></li>
                                            @if(Auth::user()->user_type != 'admin')
                                            <li><a href="{{route('profile')}}"> Profile</a></li>
                                            @if(Auth::user()->user_type == 'manager')
                                                <li><a href="{{route('job_requests')}}"> Job Requests</a></li>
                                                @if(Auth::user()->providers_id == null)
                                                <li><a href="{{route('provider.staff')}}"> Staff</a></li>
                                                @endif
                                            @else
                                            <li><a href="{{route('my_bookings')}}"> Bookings</a></li>
                                            <li><a href="{{route('wishlist')}}"> Favourites</a></li>
                                            @endif
                                            <li><a href="{{route('change_password')}}"> Change Password</a></li>
                                            <li><a href="#" onclick="$('#logout').submit()">Log Out</a></li>
                                            @endif
                                        </ul>
                                    </div>
                                    @else
                                    <a href="#" class="button border show-reg-form modal-open">
                                        Login & Register
                                    </a>
                                    @endif
                                </div>
                                <!-- Header Widget / End -->
                            </div>
        </div>
    </div>
    <!-- Header / End -->
</header>
<div class="clearfix"></div>