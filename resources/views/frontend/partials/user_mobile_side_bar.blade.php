<div class="col-lg-12 mobile-dashbord dashbord" style="display: none;">
    <div class="dashboard_navigationbar dashxl">
        <div class="dropdown">
            <button onclick="myFunction()" class="dropbtn"><i class="fa fa-bars pr10 mr-2"></i> Dashboard Navigation</button>
            <ul id="myDropdown" class="dropdown-content">
                <li>
                    <a href=" {{ \Route::currentRouteName() == 'dashboard' ? 'active' : '' }}" href="{{ route('dashboard') }}">
                        <i class="fa fa-map-marker mr-3"></i> Dashboard
                    </a>
                </li>
                <li>
                    <a href="{{ \Route::currentRouteName() == 'profile' ? 'active' : '' }}"href="{{ route('profile') }}">
                        <i class="fa fa-user mr-3"></i>Profile
                    </a>
                </li>
                <li>
                    <a class="active" href="{{ \Route::currentRouteName() == 'my_bookings' || \Route::currentRouteName() ==  'my_booking_view' ? 'active' : '' }}">
                        <i class="fa fa-list mr-3" aria-hidden="true"></i>My Bookings
                    </a>
                </li>
                <li>
                    <a href="{{ \Route::currentRouteName() == 'wishlist' ? 'active' : '' }}" href="{{ route('wishlist') }}">
                        <i class="fa fa-heart mr-3" aria-hidden="true"></i>Favorites
                    </a>
                </li>
                <li>
                    <a href="{{ \Route::currentRouteName() == 'change_password' ? 'active' : '' }}" href="{{ route('change_password') }}">
                        <i class="fa fa-lock mr-3"></i>Change Password
                    </a>
                </li>
                <li>
                    <a href="{{route('home')}}">
                        <i class="fas fa-sign-out-alt mr-3"></i>Log Out
                    </a>
                </li>
            </ul>
        </div>
    </div>
</div>  