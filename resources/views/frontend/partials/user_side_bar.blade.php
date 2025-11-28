<div class="col-lg-3 col-md-12 col-xs-12 pl-0 pr-0 user-dash">
    <div class="user-profile-box mb-0">
        <div class="sidebar-header"><img src="{{ asset('frontend/images/logo-white-sider-bar.svg')}}" alt="header-logo2.png"> </div>
        <div class="header clearfix">
            @if(Auth::user()->image)
            <img src="{{public_url()}}{{ Auth::user()->image }}" alt="avatar" class="img-fluid profile-img">
            @else
            <img src="{{ asset('frontend/images/testimonials/ts-1.jpg')}}" alt="avatar" class="img-fluid profile-img">
            @endif
        </div>
        <div class="active-user">
            <h2>{{Auth::user()->name}}</h2>
        </div>
        <div class="detail clearfix">
            <ul class="mb-0">
                <li>
                    <a class="{{ \Route::currentRouteName() == 'dashboard' ? 'active' : '' }}" href="{{ route('dashboard') }}">
                        <i class="fa fa-map-marker"></i> Dashboard
                    </a>
                </li>
                <li>
                    <a  class="{{ \Route::currentRouteName() == 'profile' ? 'active' : '' }}"href="{{ route('profile') }}">
                        <i class="fa fa-user"></i>Profile
                    </a>
                </li>
                @if(Auth::user()->user_type == 'manager')
                <li>
                    <a class="{{ \Route::currentRouteName() == 'job_requests' || \Route::currentRouteName() ==  'job_request_view' ? 'active' : '' }}" href="{{ route('job_requests') }}">
                        <i class="fa fa-list" aria-hidden="true"></i>Job Requests
                    </a>
                </li>
                    @if(Auth::user()->providers_id == null)
                    <li>
                        <a class="{{ \Route::currentRouteName() == 'provider.staff' ? 'active' : '' }}" href="{{ route('provider.staff') }}">
                            <i class="fa fa-user-plus" aria-hidden="true"></i>Staff
                        </a>
                    </li>
                    @endif
                @else
                <li>
                    <a class="{{ \Route::currentRouteName() == 'my_bookings' || \Route::currentRouteName() ==  'my_booking_view' ? 'active' : '' }}" href="{{ route('my_bookings') }}">
                        <i class="fa fa-list" aria-hidden="true"></i>My Bookings
                    </a>
                </li>
                <li>
                    <a class="{{ \Route::currentRouteName() == 'wishlist' ? 'active' : '' }}" href="{{ route('wishlist') }}">
                        <i class="fa fa-heart" aria-hidden="true"></i>Favourites
                    </a>
                </li>
                @endif
                <!-- <li>
                    <a href="add-property.html">
                        <i class="fa fa-list" aria-hidden="true"></i>Add Property
                    </a>
                </li>
                <li>
                    <a href="payment-method.html">
                        <i class="fas fa-credit-card"></i>Payments
                    </a>
                </li>
                <li>
                    <a href="invoice.html">
                        <i class="fas fa-paste"></i>Invoices
                    </a>
                </li> -->
                <li>
                    <a class="{{ \Route::currentRouteName() == 'change_password' ? 'active' : '' }}" href="{{ route('change_password') }}">
                        <i class="fa fa-lock"></i>Change Password
                    </a>
                </li>
                <li>
                    <a href="#" onclick="$('#logout').submit()">
                        <i class="fas fa-sign-out-alt"></i>Log Out
                    </a>
                </li>
            </ul>
        </div>
    </div>
</div>