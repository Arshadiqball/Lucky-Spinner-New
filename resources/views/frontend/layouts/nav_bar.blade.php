<header class="header">
    <div class="section-frame header-frame">
        <div class="header-language">
            <a href="{{route('home')}}" class="logo">
                <img src="{{ asset('frontend')}}/images/logo.png" alt="">
            </a>
            <!-- <div class="language">
            <p class="language-active">EN <img src="{{ asset('frontend')}}/images/icon/language-arrow.svg" alt=""></p>
        </div> -->
            <nav class="header-nav" style="margin-left: 50px;">
                <ul>
                    <!-- <li><a href="https://nft.Dealzchaincoin.io/" class="header-nav_gradient">NFT Marketplace</a></li> -->
                    <!-- <li><a href="#">Home</a></li> -->
                    <li><a href="{{ route('aboutus') }}">About Us</a></li>
                    <li><a href="#">Download App</a></li>
                    <li>
                        <div class="language">
                            <p class="language-active">EN <img src="{{ asset('frontend')}}/images/down-sym.png" alt=""></p>
                        </div>
                    </li>
                    <!-- <li><a href="https://play.google.com/store/apps/details?id=com.defiwalletmobile" class="menu-active" >Launch Dealzchain App</a></li>
            <li><a href="#" class="header-nav_gradient">Stake DVup to 120% APY</a></li> -->
                </ul>
            </nav>
        </div>
        @if(Auth::user())
        <div style="display: flex; align-items: center;">
            <div class="img-select" id="my-Account-details">
            @if(Auth::user()->image)
              <span onchange="handleSelect(this)" class="img-option img-option--this-logo user_img"><img src="{{ public_url() }}{{ Auth::user()->image }}"></span>
              @else
              <span onchange="handleSelect(this)" class="img-option img-option--this-logo user_img"><img src="{{ asset('frontend')}}/images/avatar.png"></span>
              @endif
    
              <select class="form-select head_nav">
                <optgroup label="Activity">
                  <option value="{{ route('dashboard') }}">{{ Auth::user()->name }}</option>
                  <option value="{{ route('dashboard') }}">Profile</option>
                  <option value="{{ route('my_purchase') }}">My Purchase</option>
                  <option value="{{ route('wishlist') }}">My Wishlist</option>
                  <option value="{{ route('transaction') }}">My Transactions</option>
                  <option value="logout">Logout</option>
                </optgroup>
              </select>
    
            </div>
    
          </div>
      
        @else
        	<div style="display: flex; align-items: center;">
        	    <a style="width:200px;" class="connect-wallet btnEth" href="#" id="btnEth">Connect to Wallet</a>
				<!--<a class="connect-wallet" href="#" data-toggle="modal" data-target="#login-modal">Login</a>-->
				<!--<a href="#" class="connect-wallet b-dealer-btn" data-toggle="modal" data-target="#register-modal">Register</a>-->
			</div>

            @endif
        
        <!-- After connect wallet -->
        <div class="wallet-details" style="display: none">
            <div class="wallet-details-count">12345,67 BNB</div>
            <div id="wallet-details-address" class="wallet-details-address">
                <span>0x567...12c04</span>
                <img src="{{ asset('frontend')}}/img/wallet.png" alt="" />
            </div>

            <div class="wallet-details-notification">
                <div class="notification-header">
                    <div class="notification-header-icon-text">
                        <img src="{{ asset('frontend')}}/img/check.svg" alt="" class="notification-icon" />
                        <!-- <img src="{{ asset('frontend')}}/img/reject.svg" alt="" class="notification-icon" /> -->
                        <div class="notification-body">
                            Swap 10,000 USDT for 50,000 DC
                        </div>
                    </div>
                    <img id="close-swap" src="{{ asset('frontend')}}/img/close.svg" alt="" class="close-icon" />
                </div>
                <div class="notification-explorer text_gold"><a id="notification-explorer-link" style="color:#D9BF6B;text-decoration: none;" href="#">View in explorer</a></div>
            </div>
        </div>

        <div class="burger">
            <span></span>
            <span></span>
            <span></span>
        </div>
    </div>
</header>