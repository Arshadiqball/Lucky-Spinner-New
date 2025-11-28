<footer class="footer">
    <div class="section-frame">
        <div class="bar"></div>
        <div class="row">
            <div class="col-lg-3 col-md-12 col-12">
                <div class="widget widget-logo">
                    <div class="logo-footer" id="logo-footer">
                        <a href="#">
                            <img src="{{ asset('frontend')}}/images/foot-logo.png" alt="">
                        </a>
                    </div>

                </div>
            </div>
            <div class="col-lg-2 col-md-4 col-sm-12 col-12 pad-t">
                <div class="widget widget-menu style-1">
                    <ul>
                        <li><a href="{{ route('aboutus') }}">About Us</a></li>
                        <li><a href="#">Download App</a></li>
						{{--	<li><a href="#" data-toggle="modal" data-target="#login-modal">Log In</a></li>
							<li><a href="#" data-toggle="modal" data-target="#register-modal">Register</a></li> --}}
                    </ul>
                </div>
            </div>
            <div class="col-lg-2 col-md-4 col-sm-12 col-12 pad-t">
                <div class="widget widget-menu style-2">
                    <ul>
                        <li><a href="{{ route('realestate') }}">Real Estate</a></li>
                        <li><a href="{{ route('cars') }}">Cars</a></li>
                        <li><a href="{{ route('yachts') }}">Yatchs</a></li>
                        <li><a href="{{ route('watches') }}">Watches</a></li>
                    </ul>
                </div>
            </div>
            <div class="col-lg-2 col-md-4 col-sm-12 col-12 pad-t">
                <div class="widget widget-menu fl-st-3">
                    <ul>
                        <li><a href="{{ route('faq') }}">FAQ</a></li>
                        <li><a href="{{ route('privacy_policy') }}">Privacy Policy</a></li>
                        <li><a href="{{ route('terms_conditions') }}">Terms & Conditions</a></li>
                        <li><a href="{{ route('user_agreement') }}">User Agreement</a></li>

                    </ul>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 col-sm-12 col-12">
                <div class="widget widget-subcribe">

                    <div class="widget-social style-1 mg-t32">

                        <ul class="address">
                <li><span class="spa-2">Dealz Chain</span></li>
                            <li><img src="{{ asset('frontend')}}/images/group_2.png"><span>Address Line 1</span><br>
                                <span class="spa-2">Address Line 2</span>
                            </li>
                            <li><img src="{{ asset('frontend')}}/images/group.png"><span><a="" href="tel:+971 123 4567"> +971 123 4567</a></span></li>
                            <li><img src="{{ asset('frontend')}}/images/group_3.png"><span><a href="#mailto:team@dealzchaincoin.io">team@dealzchaincoin.io</a></span></li>
                            <!-- <li><a href="#">Home Services </a></li>
          <li><a href="#">eCommerce </a></li>
          <li><a href="#">Teleconsultation </a></li> -->
                        </ul>
                    </div>
                </div>
            </div>
        </div>

    </div>
    <div class="row">
    <div class="section-frame pt-5 mt-3 col-lg-8 text-center">
            <div class="section-title">
                <p>​The information provided on this website does not constitute investment advice, financial advice, trading advice, or any other sort of advice and you should not treat any of the website's content as such. Dealzchain COIN does not recommend that any cryptocurrency should be bought, sold, or held by you.</p>
                <p class="mt-3">Do conduct your own due diligence and consult your financial advisor before making any investment decisions.
                    The DVBEP-20 compatible token and exchange distribution is not available to U.S citizens, residents or entities and no information regarding the ongoing exchange distribution will be provides or discussed.</p>
            </div>
            <div class="bg-img"></div>
        </div>
    </div>
</footer>
</div>
<!-- Modal windows -->
<div class="modal connect" id="connect">
    <div class="modal_close absolute" onclick="close_modal('#connect');">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-header">
        Connect Wallet
    </div>
    <div class="modal-body">
        <p class="connect-wallet-description">By connecting a wallet, you agree to DealzchainCoin <span class="text_gold">Terms of Service</span> and acknowledge that you have read and understand the <span class="text_gold">DealzchainCoin protocol
                disclaimer.</span></p>

        <p class="wallets-title">Available</p>
        <ul class="unstyled wallets-list margin">
            <li>
                <span>Metamask</span>
                <img src="{{ asset('frontend')}}/img/metamask.svg" alt="" />
            </li>
        </ul>

        <ul style="margin-top: 20px; margin-bottom: 20px;" class="unstyled wallets-list margin2">
            <li>
                <span>WalletConnect</span>
                <img src="{{ asset('frontend')}}/img/walletConnect.svg" alt="" />
            </li>
        </ul>

        <ul style="margin-top: 20px; margin-bottom: 20px;" class="unstyled wallets-list margin1">
            <li>
                <span>Buy DVwith QR code</span>
                <img src="{{ asset('frontend')}}/img/scan_qr.svg" alt="" />
            </li>
        </ul>

        <p class="wallets-title">Coming soon</p>
        <ul class="unstyled wallets-list unawailable">
            <li>
                <span>WalletConnect</span>
                <img src="{{ asset('frontend')}}/img/walletConnect.svg" alt="" />
            </li>
            <li>
                <span>Coinbase Wallet</span>
                <img src="{{ asset('frontend')}}/img/coinbase.svg" alt="" />
            </li>
            <li>
                <span>Formatic</span>
                <img src="{{ asset('frontend')}}/img/formatic.svg" alt="" />
            </li>
            <li>
                <span>Portis</span>
                <img src="{{ asset('frontend')}}/img/portis.svg" alt="" />
            </li>
        </ul>
    </div>
</div>
<div class="modal account" id="account">
    <div class="modal_close absolute" onclick="close_modal('#account');">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-header">
        Account
    </div>
    <div class="modal-body">
        <div class="account-details">
            <div class="account-details-title">
                <span>Connected with Metamask</span>
                <a href="#" class="button button_gold">Change</a>
            </div>
            <div class="account-details-address">
                <img src="{{ asset('frontend')}}/img/wallet.png" alt="">
                <span id="wallet-addr">0x567...12c04</span>
            </div>
            <div class="account-details-links">
                <div>Copy Address</div>
                <div><a id="view-ex-addr" style="text-decoration: none;color: #ffffff;" href="#">View on Explorer</a></div>
            </div>
        </div>
        <p class="account-transactions-title">Recent Transactions</p>
        <p class="account-transaction-info text_gold">
            <a href="#" style="text-decoration: none;color: #C1A96D;" id="a-text-last-swap"><span id="text-last-swap">Swap 1000 USDT for 11550 SLV</span>
                <svg width="8" height="9" viewBox="0 0 8 9" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path
                        d="M6.98312 0.962085C6.96204 0.686748 6.72176 0.480626 6.44642 0.501698L1.95954 0.845095C1.6842 0.866167 1.47808 1.10645 1.49915 1.38179C1.52023 1.65713 1.76051 1.86325 2.03585 1.84218L6.02419 1.53694L6.32943 5.52527C6.3505 5.80061 6.59079 6.00673 6.86613 5.98566C7.14146 5.96459 7.34759 5.7243 7.32651 5.44896L6.98312 0.962085ZM0.827744 8.36265L6.86408 1.32578L6.10507 0.674698L0.06874 7.71157L0.827744 8.36265Z"
                        fill="#C1A96D" />
                </svg>
            </a>
        </p>
    </div>
</div>
<div class="modal confirm" id="confirm">
    <div class="modal_close absolute" onclick="close_modal('#confirm');">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-header">
        Confirm Order
    </div>
    <div class="modal-body">
        <div class="coins">
            <div class="coin-wrapper">
                <div class="coin-select-wrapper">
                    <div class="coin-select">
                        <div id="confirm-current-coin" class="current-coin">
                            <img src="{{ asset('frontend')}}/img/tether.svg" alt="USDT" class="coin-icon">
                            <span class="stable-coin">USDT</span>
                        </div>
                    </div>
                    <span id="confirm-buy-stable" class="input_transparent">10,000</span>
                </div>
                <div class="coin-count">Balance: <span id="confirm-stable-balance">21,254</span> <span id="confirm-first-stable" class="first-stable">USDT</span> <span class="coin-max">(Max)</span></div>
            </div>
            <div class="coin-wrapper">
                <div class="coin-select-wrapper">
                    <div class="coin-select">
                        <img src="{{ asset('frontend')}}/img/dc.svg" alt="DC" class="coin-icon">
                        <span>DC</span>
                    </div>
                    <span id="confirm-buy-slv" class="input_transparent">50,000</span>
                </div>
                <div class="coin-count">
                    <span id="confirm-balance-slv" class="float-left amount">Amount: 0</span>
                    <span class="float-right exchange-rates">1 <span class="stable-price">USDT</span> = 5 DC</span>
                </div>
            </div>
        </div>
        <a href="#" class="button button_gold confirm-button">Confirm Buy DC</a>
    </div>
</div>
<div class="modal waiting-confirmation" id="waiting-confirmation">
    <div class="modal_close absolute" onclick="close_modal('#waiting-confirmation');">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-body center">
        <img src="{{ asset('frontend')}}/img/swap.svg" alt="" class="swap-image" />
        <div class="swap-title">Waiting confirmation</div>
        <div class="swap-description">Swap 10,000 USDT for 50,000 DC</div>
        <div class="swap-confirm">Confirm this transaction in your wallet</div>
    </div>
</div>
<div class="modal transaction-sent" id="transaction-sent">
    <div class="modal_close absolute">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-body center">
        <img src="{{ asset('frontend')}}/img/transaction-sent.svg" alt="" class="swap-image" />
        <div class="swap-title transaction-sent-title">Transaction sent</div>
        <div id="num_ob"> </div>
        <div class="transaction-explorer text_gold"><a id="view-exp" href="#">View in explorer</a></div>
        <a href="#" class="button white_border">Add DVto Metamask</a>
        <a href="#" class="button button_gold">Close</a>
    </div>
</div>
<div class="modal transaction-rejected" id="transaction-rejected">
    <div class="modal_close absolute">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-body center">
        <img src="{{ asset('frontend')}}/img/transaction-rejected.svg" alt="" class="swap-image" />
        <div class="swap-title transaction-rejected-title">Transaction rejected.</div>
        <a href="#" class="button button_gold">Close</a>
    </div>
</div>
<div class="modal dapp" id="dapp">
    <div class="modal_close absolute">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-body center">
        <img src="{{ asset('frontend')}}/img/phone-app.png" alt="" />
        <div class="dapp-title">DealzchainDApp is coming...</div>
        <div class="dapp-description">Comprehensive with versatile functionality, the first version of DealzchainDApp is coming soon. Stay tunes <span class="text_gold">in Newslatter.</span></div>
        <input id="emDapp" class="dapp-input" placeholder="Email" />
        <p id="error_dap_em" class="promo-code-error">Please enter a valid email. We were unable to validate your email domain</p>
        <a href="#" id="sendForm" class="button button_gold">Subscribe</a>
    </div>
</div>
<div class="modal wrong-network" id="wrong-network">
    <div class="modal_close absolute">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-body">
        <div class="modal-header">Wrong Network</div>
        <p>Please connect to the appropriate Binance Smart Chain Network.</p>
        <p>If you haven’t the Binance Smart Chain Network in your Metamask, click to <span class="text_gold">Add Binance Smart Chain</span></p>
        <button class="button button_gold">Close</button>
    </div>
</div>
<div class="modal slv-stacking" id="slv-stacking">
    <div class="modal_close absolute">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="slv-stacking-sticker"></div>
    <div class="modal-body">
        <div class="slv-stacking-logo">
            <img src="{{ asset('frontend')}}/images/logo.png" alt="" />
        </div>
        <div class="slv-stacking-title">
            <div class="modal-header">DVStaking</div>
            <div class="slv-stacking-title-description text_green"></div>
        </div>
        <div class="slv-stacking-timer">
            <div class="slv-stacking-timer-item">
                <div class="slv-stacking-timer-item-value" id="slv-stacking-timer-days">00</div>
                <div class="slv-stacking-timer-item-text">days</div>
            </div>
            <div class="slv-stacking-timer-divider"><img src="{{ asset('frontend')}}/img/colon.svg" alt="" /></div>
            <div class="slv-stacking-timer-item">
                <div class="slv-stacking-timer-item-value" id="slv-stacking-timer-hours">00</div>
                <div class="slv-stacking-timer-item-text">Hrs</div>
            </div>
            <div class="slv-stacking-timer-divider"><img src="{{ asset('frontend')}}/img/colon.svg" alt="" /></div>
            <div class="slv-stacking-timer-item">
                <div class="slv-stacking-timer-item-value" id="slv-stacking-timer-minutes">00</div>
                <div class="slv-stacking-timer-item-text">Mins</div>
            </div>
            <div class="slv-stacking-timer-divider"><img src="{{ asset('frontend')}}/img/colon.svg" alt="" /></div>
            <div class="slv-stacking-timer-item">
                <div class="slv-stacking-timer-item-value" id="slv-stacking-timer-seconds">00</div>
                <div class="slv-stacking-timer-item-text">secs</div>
            </div>
        </div>
        <div class="slv-stacking-stay-tuned">Be in the first line and get 500% APY</div>
        <div class="slv-stacking-telegram">
            <img src="{{ asset('frontend')}}/img/telegram.svg" alt="" />
            <div>Our telegram channel <a href="#" class="link_green">t.me/Dealzchaincoin_eng</a></div>
        </div>
        <div class="slv-stacking-form">
            <!--			<form class="slv-stacking-subscribe">
                        <input id="staking_em" name="staking_em" type="text" placeholder="Your Email" />
                        <button id="send_slv_staking" type="submit" class="button button_green_border">Send</button>
                    </form>
                    <div id="error_slv_staking" class="slv-stacking-subscribe-error">Please enter a valid email. We were unable to validate your email domain</div>
        -->
            <div class="slv-stacking-buy-tokens">
                <button id="stake_slv_staking" onclick="window.location='#'" class="button button_green">Stake DC</button>
            </div>
            <div class="slv-stacking-buy-tokens">
                <button id="buy_token_staking" class="button button_green">Buy tokens</button>
            </div>
        </div>
    </div>
</div>
<div class="modal slv-stacking-success" id="slv-stacking-success">
    <div class="modal_close absolute" onclick="close_modal('#slv-stacking-success');">
        <img src="{{ asset('frontend')}}/img/close.svg" alt="">
    </div>
    <div class="modal-body">
        <img src="{{ asset('frontend')}}/img/green_check.svg" alt="" />
        <div class="modal-header">Success</div>
        <p>You've succesfully subscribed to our newsletter</p>
        <p>Stay tuned in our <a href="#" class="link_gold">Telegram chat.</a></p>
        <div class="slv-stacking-success-buttons">
            <button class="button button_green" onclick="close_modal('#wrong-network');">Okay</button>
        </div>
    </div>
</div>
	  <!-- The Login Modal -->
	  <div class="modal fade modal-design" id="login-modal">
		<div class="modal-dialog modal-dialog-centered">
		  <div class="modal-content">
			  <div class="modal-inner-properties">
			<button type="button" class="close" data-dismiss="modal">&times;</button>
			<!-- Modal Header -->
			<div class="modal-header">
			  <p class="modal-title">Please connect to your Wallet</p>
			  <!--<h4 class="modal-title">Login</h4>-->
			  {{--<p>Enter username and password to log on:</p>--}}
			</div>
			<!-- Modal body -->
			{{--<div class="modal-body">
			  <div class="form-design">
				  <form method="POST" action="{{ route('login') }}">
                                @csrf
					  <div class="form-grouph input-design">
						 <input id="login_email" type="email" placeholder="Email" class="form-control " name="email" required
                                    autocomplete="email" autofocus>
                                <span class="login_email validation_error"></span>
					  </div>
					  <div class="form-grouph input-design">
						 <input id="login_password" type="password" placeholder="Password" class="form-control " name="password"
                                    required autocomplete="current-password">
                                <span class="login_password validation_error"></span>
					</div>
					<div class="form-grouph forgot-password">
						<a href="#" data-toggle="modal" data-target="#forgot-password" data-dismiss="modal">Forgot Password?</a>
					</div>
                    </form>
					<div class="submit-design">
                       <button type="submit" class="submit-btn" onclick="login()"><span>Log In</span></button>
		        	</div>
					<div class="new-user-div"> 
						<p>Not a account? <a href="" data-toggle="modal" data-target="#register-modal" data-dismiss="modal">Register</a></p>
					</div>
				  
			  </div>
			</div>--}}
			</div>
		  </div>
		</div>
	  </div>
	  	  <!-- The Regster Modal -->
			<div class="modal fade modal-design" id="register-modal">
				<div class="modal-dialog modal-dialog-centered">
				  <div class="modal-content">
					  <div class="modal-inner-properties">
					<button type="button" class="close" data-dismiss="modal">&times;</button>
					<!-- Modal Header -->
					<div class="modal-header">
					  <h4 class="modal-title">Register</h4>
					  <p>Fill in the form below to get instant access:</p>
					</div>
					<!-- Modal body -->
					<div class="modal-body">
					  <div class="form-design">
						  <form method="POST" action="{{ route('register') }}">
							  <div class="form-grouph input-design">
                              <input placeholder="First Name..." id="register_name" type="text" class="form-control " name="name" required
                                        autocomplete="name" autofocus>
                                    <span class="register_name validation_error"></span>
							  </div>
							  <div class="form-grouph input-design">
                                <input placeholder="Last Name .." id="register_last_name" type="text" class="form-control " name="last_name"
                                        required autocomplete="name" autofocus>
                                          <span class="register_last_name validation_error"></span>
							</div>
							{{-- <div class="form-group radio-design">
								<label><input type="radio" name="radio_gender" value="1" checked=""> Male</label>
								 <label><input type="radio" name="radio_gender" value="2">Female</label>  
							 </div> --}}
							<div class="form-grouph input-design">
							    <input id="register_email" type="email" placeholder="Email" class="form-control " name="email"
                                        required autocomplete="email">
                                    <span class="register_email validation_error"></span>
							</div>
							<div class="form-grouph input-design">
                                    <input id="register_phone_number" placeholder="Phone number" type="text" class="form-control "
                                        name="phone_number" required autocomplete="name" autofocus>
                                    <span class="register_phone_number validation_error"></span>

							</div>

                            
							<div class="form-grouph input-design">
							  <input id="register_password" type="password" class="form-control" placeholder="Password"
                                        name="password" required autocomplete="new-password">
                                    <span class="register_password validation_error"></span>
						  </div>
                          <div class="form-grouph input-design">
                            <input id="register_password_confirmation" type="password" class="form-control" placeholder="Confirm Password"
                                      name="password" required autocomplete="new-password">
                                  <span class="register_password_confirmation validation_error"></span>
                        </div>
						  <div class="form-grouph select-design" name="country" id="country">
							<select>
								<option value="">Country</option>
								<!--<option value="1">India</option>-->
								<option value="2">UAE</option>
							</select>
                               <span class="register_country validation_error"></span>
						  </div>
                          <div class="form-grouph select-design" name="city"  id="city">
							<select>
								<option value="">City</option>
								<option value="2">Ajman</option>
								<option value="3">Dubai</option>
							</select>
                             <span class="register_city validation_error"></span>
						  </div>
						  </form>
                          <div class="submit-design">
                                 <button type="submit" class="submit-btn"
                                    onclick="register()"><span>Signup</span></button>
							</div>
							<div class="new-user-div">
								<p>Already have account? <a href="" data-toggle="modal" data-target="#login-modal" data-dismiss="modal">Login</a></p>
							</div>
					  </div>
					</div>
					</div>
				  </div>
				</div>
			  </div>
			  	  <!-- The Forgot Modal -->
	  <div class="modal fade modal-design" id="forgot-password">
		<div class="modal-dialog modal-dialog-centered">
		  <div class="modal-content">
			  <div class="modal-inner-properties">
			<button type="button" class="close" data-dismiss="modal">&times;</button>
			<!-- Modal Header -->
			<div class="modal-header">
			  <h4 class="modal-title">FORGOT PASSWORD</h4>
			  <p>Please enter the email id of the account to retrieve your password.</p>
			</div>
			<!-- Modal body -->
			<div class="modal-body">
			  <div class="form-design">
				  <form>
					  <div class="form-grouph input-design">
						  <input type="email" placeholder="Email" id="forget_password_email" >
					  </div>
					<div class="submit-design">
						<button class="submit-btn" onclick="forgtPassword()" type="button" >Submit</button>
					</div>
				  </form>
			  </div>
			</div>
			</div>
		  </div>
		</div>
	  </div>
    <div class="loader-sec">
        <img src="{{ asset('frontend')}}/images/loader-1.gif" alt="">
    </div>
      <script>
      function clear() {
        $('.login_email').html('');
        $('.login_password').html('');
        $('.register_name').html('');
        $('.register_last_name').html('');
        $('.register_phone_number').html('');
        $('.register_email').html('');
        $('.register_password').html('');
        $('.register_password').html('');
        $('.register_city').html('');
        $('.register_country').html('');
        $('.register_password_confirmation').html('');
    }
      function login() {
        clear();
        let login_email = $('#login_email').val();
        let login_password = $('#login_password').val();

        if (login_email != undefined && login_email == 0) {
            $('.login_email').html('Please enter your email.');
            $('#login_email').focus();
            return;
        }
        if (login_password == "" || login_password == undefined) {
            $('.login_password').html('Please enter your password.');
            $('#login_password').focus();
            return;
        }


        $.ajax({
            type: 'POST',
            url: "{{ route('login') }}",
            data: {
                _token: '{{ csrf_token() }}',
                email: login_email,
                password: login_password,
            },
            success: function(response) {
                if (response.status == 1) {
                    toastr["success"](response.message);
                    window.location.assign(response.url);
                } else {
                    if (response.error != undefined) {
                        $('.login_password').html(response.error);
                        return;
                    }
                    $('.login_password').html('Unable to login.');
                    return;
                }
            }
        });
    }

    function register() {
        clear();
        let register_name = $('#register_name').val();
        let register_last_name = $('#register_last_name').val();
        let register_phone_number = $('#register_phone_number').val();
        let register_email = $('#register_email').val();
        let register_password = $('#register_password').val();
        let register_password_confirmation = $('#register_password_confirmation').val();
        let register_country = $('#country option:selected').val();
        let register_city = $('#city option:selected').val();

        if (register_name == "" || register_name == null) {
            $('.register_name').html('Please enter your first name.');
            $('#register_name').focus();
            return;
        }
        if (register_last_name == "" || register_last_name == null) {
            $('.register_last_name').html('Please enter your last name.');
            $('#register_last_name').focus();
            return;
        }
        if (register_phone_number == "" || register_phone_number == null) {
            $('.register_phone_number').html('Please enter your phone number.');
            $('#register_phone_number').focus();
            return;
        }
        if (register_email == "" || register_email == null) {
            $('.register_email').html('Please enter your email.');
            $('#register_email').focus();
            return;
        }
          if (register_country == "" || register_country == null) {
            $('.register_country').html('Please select your country.');
            $('#country').focus();
            return;
        }
        if (register_city == "" || register_city == null) {
            $('.register_city').html('Please select your city.');
            $('#city').focus();
            return;
        }

        if (register_password == "" || register_password == null) {
            $('.register_password').html('Please enter your password.');
            $('#register_password').focus();
            return;
        }
        if (register_password_confirmation == "" || register_password_confirmation == null) {
            $('.register_password_confirmation').html('Please re enter password.');
            $('#register_password_confirmation').focus();
            return;
        }


        $.ajax({
            type: 'POST',
            url: "{{ route('register') }}",
            data: {
                _token: '{{ csrf_token() }}',
                name: register_name,
                last_name: register_last_name,
                phone_number: register_phone_number,
                email: register_email,
                country: register_country,
                city: register_city,
                password: register_password,
                password_confirmation: register_password_confirmation,
            },
            success: function(response) {
                if (response.status == 1) {
                    toastr["success"](response.message);
                    window.location.reload();
                } else {

                    if (response.error.email != undefined) {
                        $('.register_email').html(response.error.email[0]);
                        $('#register_email').focus();
                        return;
                    } else if (response.error.password != undefined) {
                        $('.register_password').html(response.error.password[0]);
                        $('#register_password').focus();
                        return;
                    } else {
                        $('.register_password_confirmation').html(response.message);
                        return;
                    }


                    $('.login_password').html('Unable to login.');
                    return;
                }
            }
        });
    }
    function forgtPassword() {
        let email = $('#forget_password_email').val();
        $.ajax({
            type: 'get',
            url: "{{ route('forgot_password') }}",
            data: {
                email: email
            },
            success: function(response) {
                if (response.IsValid == true) {
                    toastr.success(response.Message, 'Success');
                    $('#forgot-password').modal('hide');
                } else {
                    toastr.error(response.Message, 'Error');
                }
               
            }
        });
        return false;
    }
    
   
      </script>