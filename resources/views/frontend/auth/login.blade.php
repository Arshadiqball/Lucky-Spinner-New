@extends('frontend.layouts.app')
@section('content')


    <div class="login-section">
        <div class="container">
            <div class="row">
                <div class="col-sm-12 col-lg-6 col-md-6">
                    <div class="login-page-bg">
                        <img src="{{ asset('frontend/images/home/mobile-user-bro.svg') }}" />
                    </div>
                </div>
                <div class="col-sm-12 col-lg-6 col-md-6">
                    <div class="outer-box">
                        <!-- Login Form -->
                        <div class="login-form default-form">
                            <div class="form-inner">
                                <h3>Login to Temploy Me</h3>
                                <!--Login Form-->
                                <ul class="login_type nav nav-tabs">
                                    <li class="nav-item">
                                        <a class="nav-link active" data-toggle="tab" href="#email">Email</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" data-toggle="tab" href="#phone">Phone</a>
                                    </li>
                                </ul>

                                <div class="tab-content">
                                    <div class="tab-pane container fade in show active" id="email">
                                        <!-- <form method="post" action="">
                                        </form> -->

                                        <div class="form-group">
                                            <label>Email</label>
                                            <input type="text" id="user_email" name="email" placeholder="Email" required />
                                            <span class="email_error validation_error"></span>
                                        </div>
                                    </div>
                                    <div class="tab-pane container fade" id="phone">
                                        <!-- <form method="post" action=""> -->
                                        <div class="form-group">
                                            <label>Mobile Number</label>
                                            <div class="mobile_input">
                                                <div>
                                                    <select name="dial_code" id="dial_code" >
                                                        @foreach ($country as $key => $country)
                                                            <option value="+{{ $country['dial_code'] }}"
                                                                {{ $country['dial_code'] == '971' ? 'selected' : '' }}>
                                                                +{{ $country['dial_code'] }} </option>
                                                        @endforeach
                                                        <!-- <option> +71</option> -->
                                                    </select>
                                                </div>
                                                <div>
                                                    <input id="mobile" type="number" name="mobile" value=""
                                                        placeholder="Enter your mobile number." />
                                                    <span class="mobile_error validation_error"></span>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label>Password</label>
                                        <input id="password" class="password_field" type="password" name="password" value=""
                                            placeholder="Password" />
                                        <span class="password_error validation_error"></span>
                                         <i class="far fa-eye password_show_hide" toggle="#password"></i>
                                    </div>
                                        <span class="login_error validation_error"></span>


                                    <div class="form-group">
                                        <div class="field-outer">
                                            <div class="input-group checkboxes square">
                                                <a href="javascript:;" style="color: white;"  data-toggle="modal" data-target="#ForgetChangePassword"  >Forgot password?</a>

                                            </div>
                                        </div>
                                    </div>



                                    <div class="form-group">
                                        <button class="theme-btn btn-style-one" type="button" onclick="submit()">Log
                                            In</button>
                                    </div>
                                </div>

                                <div class="bottom-box">
                                    <div class="text">Don't have an account? <a
                                            href="{{ route('user_register') }}">Signup</a></div>
                                    <div class="divider"><span>or</span></div>
                                    <div class="btn-box row">
                                        <!-- <div class="col-lg-6 col-md-12">
                                            <a href="#" class="theme-btn social-btn-two facebook-btn"><i
                                                    class="fab fa-facebook-f"></i> Log In via Facebook</a>
                                        </div> -->
                                        <div class="col-lg-12 col-md-12">
                                            <a href="#" class="theme-btn social-btn-two google-btn"><i
                                                    class="fab fa-google"></i> Log In via Gmail</a>
                                        </div>
                                    </div>
                                </div>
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

// function ForgetPassword(){
//     $('#ForgetChangePassword').modal('show');
// }



        let login_type = 1;
        $("ul.login_type > li > a").click(function() {
            let type = $(this).attr("href").replace("#", "");
            login_type = 1;
            $('input[name="mobile"]').val('')
            $('.password_field').val('')
            clear();

            if (type == "phone") {
                $('input[name="email"]').val('')
                login_type = 2;
            }
        });

        function clear() {
            $('.email_error').html('');
            $('.mobile_error').html('');
            $('.password_error').html('');
            $('.email_error').html('');
            $('.login_error').html('');

        }

        function submit() {
            // console.log(email);
            clear();
            // let user_name              =                $('input[name="user_name"]').val();
            // let email = $('input[name="email"]').val();
            let email = $('#user_email').val();
            let dial_code = $('#dial_code').val();
            let mobile = $('input[name="mobile"]').val();
            let password = $('.password_field').val();

            if (login_type == 2) {
                if (mobile == "" || mobile == undefined) {
                    $('.mobile_error').html('Please enter Mobile.');
                    $('input[name="mobile"]').focus();
                    return;
                }
            } else {
                if (email == "" || email == undefined) {
                    $('.email_error').html('Please enter Email.');
                    $('input[name="email"]').focus();
                    return;
                }
            }
            if (password == "" || password == undefined) {
                $('.password_error').html('Please enter Password.');
                $('.password_field').focus();
                return;
            }
            $.ajax({
                type: 'POST',
                url: "{{ url('v1/login') }}",
                data: {
                    _token: '{{ csrf_token() }}',
                    user_type: 'N',
                    login_type: login_type,
                    email: email,
                    dial_code: dial_code,
                    mobile: mobile,
                    password: password,
                    // password_confirmation: password_confirmation
                },
                success: function(response) {
                    if (response.status == 1) {
                        toaster(response.message);
                        @if ($request->has('send_quotation'))
                            window.location.assign("{{ route('send_quotation', $request->send_quotation) }}");
                        @else
                            window.location.assign("{{ route('user_profile') }}");
                        @endif
                        // $('#otpModal').show();
                    } else {
                        if (response.errors.mobile != undefined) {
                            $('.mobile_error').html(response.errors.mobile[0]);
                            // alert(response.errors.mobile[0]);
                        } else if (response.errors.email != undefined) {
                            $('.email_error').html(response.errors.email[0]);
                            // alert(response.errors.email[0]);
                        } else {
                            $('.login_error').html(response.message);

                        }
                        // alert(response.message);

                    }
                    console.log(response);
                }
            });
        }
    </script>
@endsection
