@extends('frontend.layouts.app')
@section('content')
    <main>
        <section id="faq-main-sec" style="background-image: url(images/details-bg.png);">
            <div class="bg-wrapper-row">
                <div class="section-frame">
                    <div class="row align-items-center">
                        <div class="col-sm-12">
                            <div class="heading-paragraph-line-design">
                                <h2>Reset Password</h2>
                            </div>
                            <div class="form-sec pt-5">
                                <div class="accordians-box-desing">
                                    <div id="accordion">

                                        <input type="hidden" id="reset_token" name="reset_token"
                                            value="{{ $token }}" />
                                        {{-- <div class="form-group">
                                            <label>Email</label>
                                            <input type="email" name="user_email" id="user_email" placeholder="Email" required />
                                            <span class="email_error validation_error"></span>
                                        </div> --}}
                                    </div>
                                    <div class="form-sec pt-5">
                                        <div class="form-group">
                                            <div class="col-md-12">
                                                <label>Password</label>
                                                <input id="reset_password" class="form-control" type="password"
                                                    name="password" value="" placeholder="Password" />
                                                <span class="reset_password_error validation_error"></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-sec">
                                        <div class="form-group">
                                            <div class="col-md-12">
                                                <label>Confirm Password</label>
                                                <input id="pass_confirmation" class="form-control" type="password"
                                                    name="password_confirmation" value="" placeholder="Password" />
                                                <span class="password_confirmation_error validation_error"></span>
                                            </div>
                                        </div>
                                    </div>

                                    <button class="connect-wallet mx-auto" type="button"
                                        onclick="submitResetForm()">Reset</button>

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>
@endsection

@section('script')
@endsection
