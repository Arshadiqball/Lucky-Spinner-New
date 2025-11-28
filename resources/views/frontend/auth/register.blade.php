@extends('frontend.layouts.app')
@section('content')


    <style>
        .select2-selection {
            height: 42px !important;
            margin-top: 2px !important;
            border-radius: 10px !important;
        }

        .select2-selection__rendered {
            color: black !important;
            font-size: 16px !important;
            padding: 0px 0px 0px 0px !important;
            margin: 0px 0px 0px 0px !important;
        }

    </style>


    <div class="login-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 col-md-6">
                    <div class="login-page-bg">
                        <img src="{{ asset('frontend/images/home/Singup.svg') }}" />
                    </div>
                </div>
                <div class="col-lg-6 col-md-6">
                    <div class="outer-box">
                        <div class="login-form default-form">
                            <div class="form-inner">
                                <h3>Create a Temploy Me Account</h3>
                                <!--Login Form-->
                                <!-- <form method="post" action="{{ url('api/v1/register') }}" class="register_form" > -->
                                <!-- </form> -->

                                <div class="form-group">
                                    <label>User Name</label>
                                    <input type="text" name="user_name" placeholder="User Name" value="" required />
                                    <span class="user_name_error validation_error"></span>
                                </div>
                                <div class="form-group">
                                    <label>Email Address</label>
                                    <input type="email" id="user_email" name="email" placeholder="Email" value="" required />
                                    <span class="email_error validation_error"></span>
                                </div>

                                <div class="form-group">
                                    <label>Mobile Number</label>
                                    <div class="mobile_input">
                                        <div>
                                            <select name="dial_code" id="dial_code">
                                                @foreach ($country as $key => $country)
                                                    <option value="+{{ $country['dial_code'] }}"
                                                        {{ $country['dial_code'] == '971' ? 'selected' : '' }}>
                                                        +{{ $country['dial_code'] }} </option>
                                                @endforeach

                                                <!-- <option value="+71"> +71</option> -->
                                            </select>
                                        </div>
                                        <div>
                                            <input id="mobile" type="text" name="mobile" value=""
                                                placeholder="Enter your mobile number." />
                                            <span class="mobile_error validation_error"></span>
                                        </div>
                                    </div>
                                </div>

                                <!-- <div class="form-group">
                                                        <label>Date of Birth</label>
                                                        <div class="date_of_birth_group">
                                                            <div> <input id="" type="text" name="" value="" placeholder="Day"></div>
                                                            <div> <input id="" type="text" name="" value="" placeholder="Month"></div>
                                                            <div> <input id="" type="text" name="" value="" placeholder="Year"></div>
                                                        </div>

                                                    </div> -->

                                <div class="form-group">
                                    <label>Password</label>
                                    <input id="password" class="password"
                                        type="password" name="password" value="" placeholder="Password" />
                                    <span class="password_error validation_error"></span>
                                    <i class="far fa-eye password_show_hide" toggle="#password"></i>
                                </div>
                                <div class="form-group">
                                    <label>Confirm Password</label>
                                    <input id="pass_confirmation"
                                        class="password_confirmation" type="password" name="password_confirmation" value=""
                                        placeholder="Password"  />
                                    <span class="password_confirmation_error validation_error"></span>
                                    <i class="far fa-eye password_show_hide" toggle="#pass_confirmation"></i>
                                </div>

                                <!-- <div class="form-group">
                                                        <label>Location</label>
                                                        <input id="location" type="text" name="" value="" placeholder="Location">
                                                    </div> -->

                                <div class="form-group">
                                    <button type="button" class="theme-btn btn-style-one register" onclick="submit()"
                                        name="Register">Register</button>
                                </div>

                                <div class="text">already have an account? <a
                                        href="{{ route('user_login') }}">Login</a></div>
                            </div>
                        </div>
                        <!--End Login Form -->
                    </div>
                </div>
            </div>
        </div>


    </div>




@endsection

@section('script')
    <script type="text/javascript">
        $('#dial_code').select2();

        // $(".password_show_hide").click(function () {
        //     // console.log('jkk');
        //     $(this).toggleClass("fa-eye fa-eye-slash");
        //     var input = $($(this).attr("toggle"));
        //     if (input.attr("type") == "password") {
        //         input.attr("type", "text");
        //     } else {
        //         input.attr("type", "password");
        //     }
        // });

        function clear() {
            $('.user_name_error').html('');
            $('.email_error').html('');
            $('.mobile_error').html('');
            $('.password_error').html('');
            $('.password_confirmation_error').html('');
        }

        function isEmailValid(email) {
            const emailRegexp = new RegExp(/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{1,3})+$/)
            // const emailRegexp = new RegExp(
            //   /^[a-zA-Z0-9][\-_\.\+\!\#\$\%\&\'\*\/\=\?\^\`\{\|]{0,1}([a-zA-Z0-9][\-_\.\+\!\#\$\%\&\'\*\/\=\?\^\`\{\|]{0,1})*[a-zA-Z0-9]@[a-zA-Z0-9][-\.]{0,1}([a-zA-Z][-\.]{0,1})*[a-zA-Z0-9]\.[a-zA-Z0-9]{1,}([\.\-]{0,1}[a-zA-Z]){0,}[a-zA-Z0-9]{0,}$/i
            // )

            return emailRegexp.test(email)
        }

        function submit() {
            clear()
            let user_name = $('input[name="user_name"]').val();
            // let email = $('input[name="email"]').val();
            let email = $('#user_email').val();
            let dial_code = $('#dial_code').val();
            let mobile = $('input[name="mobile"]').val();
            let password = $('#password').val();
            let password_confirmation = $('#pass_confirmation').val();
            console.log(
                "user_name " + user_name,
                "email " + email,
                "dial_code " + dial_code,
                "mobile " + mobile,
                "password " + password,
                "password_confirmation " + password_confirmation

            );
            if (user_name == "" || user_name == undefined) {
                $('.user_name_error').html('Please enter your name.');
                // alert('Enter Name');
                $('input[name="user_name"]').focus();
                return;
            } else if (email == " " || email == undefined) {
                $('.email_error').html('Please enter your email.');
                // alert('Enter Email');
                $('input[name="email"]').focus();
                return;
            } else if (dial_code == "" || dial_code == undefined) {
                // alert('Select Code');
                $('#dial_code').focus();
                return;
            } else if (mobile == "" || mobile == undefined) {
                $('.mobile_error').html('Please enter your mobile.');
                // alert('Enter Mobile');
                $('input[name="mobile"]').focus();
                return;
            } else if (password == "" || password == undefined) {
                $('.password_error').html('Please enter your password.');
                // alert('Enter Password');
                $('#password').focus();
                return;
            } else if (password_confirmation == "" || password_confirmation == undefined) {
                $('.password_confirmation_error').html('Please re-enter password');
                // alert('Re Enter Password');
                $('#pass_confirmation').focus();
                return;
            }
            if (mobile.toString().length != 9) {
                $('.mobile_error').html('Enter 9 mobile digits.');
                $('input[name="mobile"]').focus();
                return;
            }
            if (password != password_confirmation) {
                $('.password_confirmation_error').html('Please Enter Same Password in Confirm Password.');
                // alert('Re Enter Password');
                $('#pass_confirmation').focus();
                return;
            }
            if (isEmailValid(email) == false) {
                $('.email_error').html('Please enter valid email address.');
                $('input[name="email"]').focus();
                return;
            }

            var strongRegex = new RegExp("^(?=.*[!@#\$%\^&\*])(?=.{8,})");
            if(password.length < 8  || strongRegex.test(password) == false){
                $('.password_error').html("Password must be minimum 8 characters with 1 Special character.");
                $('#password').focus();
                return;
            }

            $.ajax({
                type: 'POST',
                url: "{{ url('v1/register') }}",
                data: {
                    _token: '{{ csrf_token() }}',
                    user_type: 'N',
                    user_name: user_name,
                    email: email,
                    dial_code: dial_code,
                    mobile: mobile,
                    password: password,
                    password_confirmation: password_confirmation
                },
                success: function(response) {
                    if (response.status == 1) {
                        toaster(response.message);
                        window.location.reload();
                        // $('#otpModal').show();
                    } else {
                        if (response.errors.mobile != undefined) {
                            $('.mobile_error').html(response.errors.mobile[0]);

                        } else if (response.errors.email != undefined) {
                            $('.email_error').html(response.errors.email[0]);

                        }

                    }
                    // console.log(response);
                }
            });
            return false;
        }
    </script>
@endsection
