<div class="col-12 col-md-4 col-lg-3 sidebar">
    <div class="navbar-subtoggle">
        <!--<a id="offcanvas-subtoggle" data-toggle="offcanvas" data-target="#submenu" aria-expanded="false"-->
        <!--    class="navbar-toggle collapsed offcanvas-toggle">-->
        <!--    {{-- <i class="fa fa-bars pull-right"></i> --}}-->
            <div class="d-flex align-items-center pb-2 border-bottom pro-content-sidebar">
                <div class="pro-img">
                    @if (Auth::user()->image)
                        <img src="{{ public_url() }}{{ Auth::user()->image }}" alt="avatar"
                            class="img-fluid profile-img">
                    @else
                        <img class="img-fluid" src="{{ asset('frontend/images/avatar.png') }}" alt="">
                    @endif
                </div>
                <h4 cLASS="USER-NAME">{{ Auth::user()->name }}</h4>
                </div>
                <div class="profile-info-divs">
                        <ul class="pro-info">
                            <li class="d-flex">
                                <span class="icn"><i class="fas fa-envelope"></i></span>
                                <a href="mailto:{{ Auth::user()->user_email }}" class="user-details-span">{{ Auth::user()->user_email }}</a>
                            </li>
                            @if( Auth::user()->wallet_address)
                            <li class="d-flex">
                                <span class="icn"><i class="fas fa-wallet"></i></span>
                                <span class="user-details-span">{{ Auth::user()->wallet_address }}</span>
                            </li>
                            @endif
                            <li class="d-flex">
                                <span class="icn"><i class="fas fa-phone-alt"></i></span>
                                <a href="tel:{{ Auth::user()->phone_number }}" class="user-details-span">{{( Auth::user()->dial_code)?Auth::user()->dial_code:''}} {{ Auth::user()->phone_number }}</a>
                            </li>
                        </ul>
                </div>
        <!--</a>-->
    </div>
    <nav id="submenu"
        class="navbar-offcanvas-left navbar-offcanvas navbar-offcanvas-filter offcanvas-transform js-offcanvas-done navbar-main-collapse navbar-offcanvas-touch"
        style="">

        <ul class="sub-menu">
            <li @if ($active == 'profile') class="active" @endif><a href="{{ route('dashboard') }}">My Profile</a></li>
            <li @if ($active == 'purchase' || $active=="purchase_details") class="active" @endif><a href="{{ route('my_purchase') }}">My Purchase</a></li>
            <li @if ($active == 'wishlist') class="active" @endif><a href="{{ route('wishlist') }}">My Wishlist</a></li>
            <li @if ($active == 'transaction') class="active" @endif><a href="{{ route('transaction') }}">My Transaction</a></li>
            <li><a onclick="$('#logout').submit()" href="#">Logout</a></li>
        </ul>
    </nav>
</div>
