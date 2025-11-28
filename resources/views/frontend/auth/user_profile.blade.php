@extends('frontend.layouts.app')
@section('content')

    <section class="page-title">
        <div class="auto-container">
            <div class="row">
                <div class="col-md-6 col-lg-6">
                    <div class="title-outer">
                        <h1>Profile</h1>
                        <ul class="page-breadcrumb">
                            <li><a href="{{ route('home') }}">Home</a></li>
                            <li>Profile</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="description-offer-page">
        <div class="auto-container">
            @if (session('message'))
                <div class="alert alert-success alert-dismissable custom-success-box" style="margin: 15px;">
                    <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                    <strong> {{ session('message') }} </strong>
                </div>
            @endif
            @if (session('error'))
                <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                    <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                    <strong> {{ session('error') }} </strong>
                </div>
            @endif
            <div class="row">
                <div class="col-lg-5 col-md-12 col-sm-12">
                    <div class="box-heading">
                        <h4>Profile</h4>
                    </div>
                    <div class="offer-box job-block">
                        <div class="offer-status inner-box">
                            <div class="content">
                                <div class="row">

                                    <div class="col-lg-12 col-md-12">
                                        <div class="user-profile-form">
                                            <form id="user_form" method="post" action="{{ route('user_profile_update') }}"
                                                enctype="multipart/form-data">
                                                <input type="hidden" name="_token" value="{{ csrf_token() }}">

                                                <div class="user-profile">
                                                    <!-- <input type="file" name="profile_image"> -->
                                                    @if ($user->user_image != null)
                                                        <img src="{{ asset($user->user_image) }}" width="100" height="100"
                                                            alt="" class="user_image" />
                                                    @else
                                                        <img src="{{ asset('frontend/images/user_avatar.png') }}"
                                                            width="100" height="100" alt="" class="user_image" />
                                                    @endif
                                                    <div class="file-upload-custome form-group form-control">
                                                        <div class="input-group">
                                                            <span class="input-group-btn">
                                                                <div class="btn btn-default ">
                                                                    <input type="file" name="user_image" accept="image/*"
                                                                        id="user_image" onchange="readURL(this);" />
                                                                    <span class="file_error validation_error"></span>
                                                                    <img
                                                                        src="{{ asset('frontend/images/camera-4471832.svg') }}" />
                                                                </div>
                                                            </span>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label for="work-details">Fullname</label>
                                                    <input type="text" class="form-control" id="first_name"
                                                        name="username" placeholder="Jane Doe"
                                                        value="{{ $user->username }}" />
                                                    <span class="first_name_error validation_error"></span>
                                                </div>

                                                <div class="form-group">
                                                    <label for="work-details">Email Address</label>
                                                    <input type="text" class="form-control" id="email" name="email"
                                                        value="{{ $user->email }}" placeholder="user@example.com"
                                                        disabled />
                                                </div>

                                                <div class="form-group">
                                                    <label for="work-details">Mobile Number</label>
                                                    <!-- <span style="float: right; color:dodgerblue;" onclick="EditMobile()">Change</span> -->

                                                       <!--  <button type="button" style="float: right; " class=" btn btn-primary change_mobile" onclick="EditMobile()">Change</button> &nbsp; -->
                                                        @if( $user->mobile_verified == 0)
                                                        <button type="button" style="float: right; " class=" btn btn-primary  vrify_mobile" onclick="verify()">Verify</button>
                                                        @endif
                                                    <input type="text" class="form-control"
                                                        value="{{ $user->dial_code }} {{ $user->mobile }}"
                                                        placeholder="Enter your mobile number." disabled />


                                                   <!--  <input type="text" class="form-control d-none" id="edit_mobile"
                                                        name="mobile" value="" placeholder="Enter your mobile number." /> -->
                                                    <input type="hidden" class="form-control" id="is_mobile_edit" name="is_mobile_edit" value="0" />
                                                </div>
                                                <div class="form-group d-none" id="edit_mobile">
                                                    <label>New Mobile Number</label>
                                                    <div class="mobile_input">
                                                        <div>
                                                            <select name="dial_code" id="dial_code" class="dial_code">
                                                                @foreach ($country as $key => $country)
                                                                    <option value="+{{ $country['dial_code'] }}"
                                                                        {{ $country['dial_code'] == $user->dial_code ? 'selected' : '' }}>
                                                                        +{{ $country['dial_code'] }} </option>
                                                                @endforeach
                                                            </select>
                                                        </div>
                                                        <div>
                                                            <input type="text" class="form-control" id="mobile" name="mobile" value="{{ $user->mobile }}" placeholder="Enter your new mobile number." />

                                                        </div>
                                                    </div>
                                                </div>
                                                <span class="mobile_error validation_error">{{ session('errors') && session('errors')->has('mobile') ? session('errors')->get('mobile')[0] : ''}}</span>


                                                <div class="form-group">
                                                    <label for="work-details">Gender</label>
                                                    <select name="gender" id="gender" style="width:100%">
                                                        <option value=""> Select Gender </option>
                                                        @foreach ($gender as $key => $gen)
                                                            <option value="{{ $gen->id }}"
                                                                {{ $user->gender == $gen->id ? 'selected' : '' }}>
                                                                {{ $gen->gender_name_en }}
                                                            </option>
                                                        @endforeach
                                                    </select>
                                                    <span class="gender_error validation_error"></span>

                                                </div>
                                                <div class="form-group">
                                                    <label for="work-details">Nationality</label>
                                                    <select name="user_nationality" id="user_nationality"
                                                        style="width:100%">
                                                        <option value=""> Select Nationality </option>
                                                        @foreach ($nationality as $key => $nationa)
                                                            <option value="{{ $nationa->id }}"
                                                                {{ $user->user_nationality == $nationa->id ? 'selected' : '' }}>
                                                                {{ $nationa->nationality_name_en }}</option>
                                                        @endforeach
                                                    </select>
                                                    <span class="user_nationality_error validation_error"></span>

                                                </div>
                                                <div class="form-group">
                                                    <label for="work-details">Bank Name</label>
                                                    <input type="text" class="form-control" id="bank_name"
                                                        name="bank_name" placeholder="Bank Name"
                                                        value="{{ $user->bank_name }}" />
                                                    <span class="account_number_error validation_error"></span>
                                                </div>
                                                <div class="form-group">
                                                    <label for="work-details">Account Number</label>
                                                    <input type="text" class="form-control" id="account_number"
                                                        name="account_number" placeholder="Account Number"
                                                        value="{{ $user->account_number }}" />
                                                    <span class="account_number_error validation_error"></span>
                                                </div>
                                                <div class="form-group">
                                                    <label for="work-details">Account Title</label>
                                                    <input type="text" class="form-control" id="account_title"
                                                        name="account_title" placeholder="Account Title"
                                                        value="{{ $user->account_title }}" />
                                                    <span class="account_title_error validation_error"></span>
                                                </div>
                                               <div class="form-group">
                                                    <label for="work-details">Swift Number</label>
                                                    <input type="text" class="form-control" id="swift_number"
                                                        name="swift_number" placeholder="Swift Number"
                                                        value="{{ $user->swift_number }}" />
                                                    <span class="swift_number_error validation_error"></span>
                                                </div>
                                                <div class="form-group">
                                                    <label for="work-details">IBAN Number</label>
                                                    <input type="text" class="form-control" id="iban_number"
                                                        name="iban_number" placeholder="IBAN Number"
                                                        value="{{ $user->iban_number }}" />
                                                    <span class="iban_number_error validation_error"></span>
                                                </div>
                                                <!-- onclick="submit() -->
                                        </div>
                                    </div>
                                    </form>
                                    <button type="button" class="work-submit-btn btn btn-primary col-md-12 col-lg-12"
                                        onclick="submit()">Update Profile</button>

                                    <form id="verification_form" method="post" action="{{ route('verify_profile') }}"
                                        enctype="multipart/form-data">
                                        <input type="hidden" name="_token" value="{{ csrf_token() }}">
                                        <div class="col-lg-12 col-md-12 mt-3">
                                            <div class="user-profile-form">
                                                <label for="file" class="">Verify your profile</label>
                                                <div class="file-upload-custome form-group form-control">
                                                    <div class="input-group">
                                                        <input type="file" name="verification_image"
                                                            onchange="verifyImage(this);" accept="image/*"
                                                            class="form-control" placeholder="Verify your profile"
                                                            readonly />
                                                        <span class="input-group-btn">
                                                            <div class="btn btn-default custom-file-uploader">
                                                                <!-- <input type="file" name="is_verified_user" onchange="this.form.filename.value = this.files.length ? this.files[0].name : ''" /> -->
                                                                <span class="file_error validation_error"></span>

                                                                <img src="{{ asset('frontend/images/upload-file.svg') }}"
                                                                    onclick="submitImage()" />
                                                            </div>
                                                        </span>
                                                    </div>

                                                </div>
                                            </div>
                                    </form>

                                    <div class="user-profile-form verify">
                                        <img src="" alt="" class="verify_image" />
                                    </div>
                                    <!-- <video id="video" width="250" height="200" autoplay></video>
                                            <button id="snap">Taks Photo</button>
                                            <canvas id="canvas" width="250" height="200"></canvas> -->

                                </div>
                                <script type="text/javascript">
                                    function verifyImage(input) {
                                        if (input.files && input.files[0]) {
                                            var reader = new FileReader();

                                            reader.onload = function(e) {
                                                $('.verify_image').attr('src', e.target.result).width(150).height(150);
                                                //
                                            };

                                            reader.readAsDataURL(input.files[0]);
                                        }
                                    }

                                    function readURL(input) {
                                        if (input.files && input.files[0]) {
                                            var reader = new FileReader();

                                            reader.onload = function(e) {
                                                $('.user_image').attr('src', e.target.result).width(100).height(100);
                                                //
                                            };

                                            reader.readAsDataURL(input.files[0]);
                                        }
                                    }
                                </script>

                                <div class="col-lg-12 col-md-12">
                                    <div class="subscripe-package-from-proile">
                                        <div class="row">
                                            <div class="col-lg-12 col-md-12">
                                                <h5>Subscribtion packages</h5>
                                            </div>

                                            <div class="col-md-6 col-lg-6">
                                                <h4>{{$user->package ? $user->package->package_name_en :''}}</h4>
                                            </div>

                                            <div class="col-md-6 col-lg-6">
                                                <div class="btn-box pull-right">
                                                    <a href="{{ route('packages') }}"
                                                        class="offer-reject-btn theme-btn btn-style-three">Upgrade
                                                        Package</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-7 col-md-12 col-sm-12">
                <div class="box-heading">
                    <h4>About Me</h4>
                </div>

                <div class="job-block">
                    <div class="inner-box">
                        <div class="content">
                            <!-- <span class="company-logo"><img src="{{ asset('frontend/images/user_avatar.png') }}" alt=""><span class="checkmark"> <img src="{{ asset('frontend/images/verified-check.png') }}" alt=""> </span></span> -->

                            <div class="my-profile-description-header">
                                <div class="row">
                                    <div class="col-lg-6 col-md-6">
                                        <h4>Choosed Skills</h4>
                                    </div>

                                    <div class="col-lg-6 col-md-6">
                                        <div class="btn-box pull-right">
                                            @if ($skills->count() > 0)
                                                <a href="#" data-toggle="modal" data-target="#EditSkills"
                                                    class="offer-reject-btn theme-btn btn-style-three">Edit Skills</a>
                                            @else
                                                <a href="#" data-toggle="modal" data-target="#EditSkills"
                                                    class="add_skill_b offer-reject-btn theme-btn btn-style-three">Add
                                                    Skills</a>
                                            @endif
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <ul class="job-other-info">
                                @foreach ($skills as $key => $skill)
                                    <li class="time">{{ $skill->skills->skill_en }}</li>
                                @endforeach
                                <!-- <li class="time">Mobile App Development</li>
                                        <li class="time">Development</li>
                                        <li class="time">Graphic Designer</li>
                                        <li class="time">Mobile App Development</li>
                                        <li class="time">Development</li> -->
                            </ul>

                            <p>
                                {{ $user->about_me }}
                                <!--  Having a logo designed isn’t too different from other custom work: Building a home, designing a wedding dress, or commissioning a family portrait. You have a vision, but ultimately whom you choose brings his
                                        or her own touch. If you can find someone who has the essence you’re looking for, that’s your sweet spot. -->
                            </p>

                            <!--  <p>
                                        Having a logo designed isn’t too different from other custom work: Building a home, designing a wedding dress, or commissioning a family portrait. You have a vision, but ultimately whom you choose brings his
                                        or her own touch. If you can find someone who has the essence you’re looking for, that’s your sweet spot.
                                    </p>

                                    <p>You have a vision, but ultimately whom you choose brings his or her own touch. If you can find someone who has the essence you’re looking for, that’s your sweet spot.</p> -->

                            <!-- <ul class="job-info">
                                        <li><span class="icon flaticon-map-locator"></span> Remote </li>
                                        <li><span class="icon flaticon-clock-3"></span> 06 May 2021</li>
                                        <li><span class="icon flaticon-money"></span> AED 110</li>
                                    </ul> -->
                        </div>
                    </div>
                </div>
                {{-- <div class="job-block">
                    <div class="inner-box">
                        <div class="content">

                            <div class="my-profile-description-header">
                                <div class="row">
                                    <div class="col-lg-12 col-md-6">
                                        <h4>Change Password</h4>

                                    </div>
                                </div>
                                <div class="row mt-2">
                                    <div class="col-lg-6 col-md-6">
                                        <div class="form-group">
                                            <label for="work-details">Password</label>
                                            <input type="password" class="form-control" id="pro_password"
                                                name="pro_password" placeholder="Jane Doe" />
                                            <span class="password_error validation_error"></span>
                                            <span class="password_show_hide" onclick="showPassword('pro_password')"> </span>
                                        </div>
                                    </div>

                                    <div class="col-lg-6 col-md-6">
                                        <div class="form-group">
                                            <label for="work-details">Confirm Password</label>
                                            <input type="password" class="form-control" id="conf_password"
                                                name="conf_password" placeholder="Jane Doe" />
                                            <span class="conf_password_error validation_error"></span>
                                            <span class="password_show_hide" onclick="showPassword('conf_password')"> </span>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-lg-12 col-md-6">

                                        <div class="form-group text-right">
                                            <button style="    height: 39px; padding-top: 12px;" class="offer-reject-btn theme-btn btn-style-three" type="button">Update Password</button>
                                        </div>

                                    </div>
                                </div>
                            </div>





                        </div>
                    </div>
                </div> --}}
            </div>
        </div>
        </div>
    </section>

    <!-- Modal -->


    <!-- Modal -->
    <div class="modal fade" id="EditProfile" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <!-- Info Section -->
                    <div class="login-section">
                        <div class="container">
                            <div class="row justify-content-center">
                                <!-- <div class="col-sm-12 col-lg-6 col-md-6">
                         <div class="login-page-bg">
                             <img src="{{ asset('frontend/images/home/mobile-user-bro.svg') }}">
                         </div>
                     </div> -->
                                <div class="col-sm-12 col-lg-12 col-md-12 p-0">
                                    <div class="outer-box">
                                        <!-- Login Form -->
                                        <div class="change-password login-form default-form">
                                            <div class="form-inner">
                                                <h3>Edit Profile</h3>
                                                <p class="pb-20">Please enter your requirement details below</p>
                                                <!--Login Form-->
                                                <form>
                                                    <div class="form-group">
                                                        <label>Choose your skills</label>
                                                        <input id="skill-field" type="text" name="skill" value=""
                                                            placeholder="Choose your skills" />
                                                        <!-- <span class="password_show_hide">  </span> -->
                                                    </div>

                                                    <div class="form-group">
                                                        <label for="work-details">Please enter your work details
                                                            below</label>
                                                        <textarea class="form-control" id="work-details"
                                                            rows="3"></textarea>
                                                        <span> (50 words) </span>
                                                    </div>

                                                    <a href="{{ route('home') }}">
                                                        <button type="button"
                                                            class="work-submit-btn btn btn-primary mb-2 col-md-12 col-lg-12">Submit</button>
                                                    </a>
                                                </form>
                                            </div>
                                        </div>
                                        <!--End Login Form -->
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Info Section -->
                </div>
            </div>
        </div>
    </div>




@endsection

@section('script')
    <script type="text/javascript">
        // Grab elements, create settings, etc.
        //     var video = document.getElementById('video');

        //     // Get access to the camera!
        //     if(navigator.mediaDevices && navigator.mediaDevices.getUserMedia) {
        //         // Not adding `{ audio: true }` since we only want video now
        //         navigator.mediaDevices.getUserMedia({ video: true }).then(function(stream) {
        //             //video.src = window.URL.createObjectURL(stream);
        //             video.srcObject = stream;
        //             video.play();
        //         });
        //     }

        //     var canvas = document.getElementById('canvas');
        //     var context = canvas.getContext('2d');
        //     var video = document.getElementById('video');

        //     // Trigger photo take
        //     document.getElementById("snap").addEventListener("click", function() {
        //         context.drawImage(video, 0, 0, 250, 200);
        //         convertCanvasToImage(context)
        //     });
        // //     function convertCanvasToImage(canvas) {
        // //         var image = new Image();
        // //         image.src = canvas.toDataURL("image/png");
        // //         console.log(image.src);
        // //         return image;
        // // }
        $('#dial_code').select2();

        function submitImage() {
            $loading.show();
            $('#verification_form').submit()
        }
        function submit() {
            var formdata = new FormData();
            let user_image = $('#user_image').val();
            let first_name = $('#first_name').val();
            let email = $('#email').val();
            let gender = $('#gender').val();
            let user_nationality = $('#user_nationality').val();

            let is_mobile_edit = $('#is_mobile_edit').val();
            let mobile = $('#mobile').val();

            console.log(user_image)

            if (first_name == "" || first_name == undefined) {
                $('.first_name_error').html('Enter Name');
                $('#first_name').focus();
                return;
            } else if (email == "" || email == undefined) {
                // toaster('Enter Email',null,'danger');
                $('#email').focus();
                return;
            } else if (mobile == "" || mobile == undefined) {
                // toaster('Enter Mobile',null,'danger');
                $('#mobile').focus();
                return;
            } else if (gender == "" || gender == undefined) {
                $('.gender_error').html('Select Gender');
                $('#gender').focus();
                return;
            } else if (user_nationality == "" || user_nationality == undefined) {
                $('.user_nationality_error').html('Select Nationality');
                $('#user_nationality').focus();
                return;
            }
            if(is_mobile_edit == 1)
             if (mobile.toString().length != 9) {
                $('.mobile_error').html('Enter 9 mobile digits.');
                $('input[name="mobile"]').focus();
                return;
            }
            $loading.show();
            $('#user_form').submit();
            return;
            $.ajax({
                type: 'POST',
                url: "{{ route('user_profile_update') }}",
                enctype: "multipart/form-data",
                data: {
                    _token: '{{ csrf_token() }}',
                    login_type: 1,
                    user_image: user_image,
                    first_name: first_name,
                    email: email,
                    mobile: mobile,
                    gender: gender,
                    user_nationality: user_nationality,
                },
                success: function(response) {
                    if (response.status == 1) {
                        toaster(response.message);
                        window.location.reload();
                    } else {
                        toaster(response.message, null, 'danger');

                    }
                    console.log(response);
                }
            });
        }

        function EditMobile() {

            if ($('#edit_mobile').hasClass('d-none')) {
                $('#edit_mobile').removeClass('d-none');
                $('#is_mobile_edit').val(1);
            } else {
                $('#edit_mobile').addClass('d-none');
                $('#is_mobile_edit').val(0);
            }
        }
        function verify() {
            $('#mobile_otp').click();
        }
    </script>
@endsection
