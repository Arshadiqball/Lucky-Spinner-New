@extends('frontend.layouts.app') 
@section('content')

 <!-- START SECTION DASHBOARD -->
        <section class="user-page section-padding">
            <div class="container-fluid">
                <div class="row">
                    
                    @include('frontend.partials.user_side_bar')
                    <div class="col-lg-9 col-md-12">
                    <div class="row">
                    <div class="col-lg-8 col-md-8 col-xs-8 widget-boxed mt-33 mt-0 offset-lg-2 offset-md-3">
                        @include('frontend.partials.user_mobile_side_bar')
                       
                            @if ( session('error'))
                                <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                                    <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                                    <strong> {{ session('error') }} </strong>
                                </div>
                            @endif
                            @if ( session('message'))
                                <div class="alert alert-success alert-dismissable custom-success-box" style="margin: 15px;">
                                    <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                                    <strong> {{ session('message') }} </strong>
                                </div>
                            @endif
                        <div class="my-address mt-4 mt-4">
                            <h3 class="heading pt-0">Change Password</h3>
                            <form method="POST" action="{{ route('update_password') }}">
                                @csrf
                                <div class="row mt-4">
                                    <div class="col-lg-12 ">
                                        <div class="form-group name">
                                            <label>Current Password</label>
                                            <input type="password" name="old_password" class="form-control" placeholder="Current Password" required>
                                            @if( isset(session('error')['password'][0]) )
                                            <span class="login_password validation_error">{{ session('error')['password'][0] }} </span>
                                            @endif
                                             @if ( session('current_password'))
                                                <span class="login_password validation_error">{{ session('current_password') }} </span>
                                            @endif
                                        </div>
                                    </div>
                                    <div class="col-lg-12">
                                        <div class="form-group email">
                                            <label>New Password</label>
                                            <input type="password" name="password" class="form-control" placeholder="New Password" required>
                                            @if( isset(session('error')['new_password'][0]) )
                                            <span class="login_password validation_error">{{ session('error')['new_password'][0] }} </span>
                                            @endif
                                        </div>
                                    </div>
                                    <div class="col-lg-12 ">
                                        <div class="form-group subject">
                                            <label>Confirm New Password</label>
                                            <input type="password" name="password_confirmation" class="form-control" placeholder="Confirm New Password" required>
                                            @error('password_confirmation')
                                            <span class="login_password validation_error">{{ $message }}</span>
                                                
                                            @enderror
                                        </div>
                                    </div>
                                    <div class="col-lg-12">
                                        <div class="send-btn mt-2">
                                            <button type="submit" class="btn btn-common">Send Changes</button>
                                        </div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                    @include('frontend.partials.user_footer')
                </div>
                </div>
            </div>
        </section>
        <!-- END SECTION DASHBOARD -->

@endsection 

@section('script')
@endsection