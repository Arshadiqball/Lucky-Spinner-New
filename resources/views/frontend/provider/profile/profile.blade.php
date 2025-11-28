@extends('frontend.layouts.app') 
@section('content')
<style type="text/css">
    .inner-pages.hp-6.full .form-group .nice-select {
        width: 100%
    }
    .provider_service{
        padding: 10px 15px;
        width: 100%;
        display: block;
        background: #0e688d;
        color: #fff;
        border-radius: 5px;
        border: 1px solid #dddddd;
        margin-top: 15px;
        text-align: center;
        cursor: pointer;
    }
    .service_pro{
        background: #eeeeee; padding: 15px 30px; padding-bottom: 30px;
    }
</style>

 <!-- START SECTION DASHBOARD -->
        <section class="user-page section-padding">
            <div class="container-fluid">
                <div class="row">
                    
                    @include('frontend.partials.user_side_bar')
                    <div class="col-lg-9 col-md-12">
                    <div class="row">
                    <div class="col-lg-8 col-md-8 col-xs-8 widget-boxed mt-33 mt-0 offset-lg-2 offset-md-3">
                        @include('frontend.partials.user_mobile_side_bar')
                        <div class="widget-boxed-header">
                            <h4>Profile Details</h4>
                        </div>
                        <div class="sidebar-widget author-widget2">
                            <div class="author-box clearfix">
                                @if($user->image)
                                <img src="{{public_url()}}{{ $user->image }}" alt="author-image" class="author__img">
                                @else
                                <img src="{{ asset('frontend/images/testimonials/ts-1.jpg')}}" alt="author-image" class="author__img">
                                @endif
                                <h4 class="author__title">{{$user->name}}</h4>
                                <p class="author__meta">{{$user->about_me}}</p>
                            </div>
                            <ul class="author__contact">
                                <li><span class="la la-map-marker"><i class="fa fa-map-marker"></i></span>{{$user->location}}</li>
                                <li><span class="la la-phone"><i class="fa fa-phone" aria-hidden="true"></i></span><a href="#">{{$user->phone_number}}</a></li>
                                <li><span class="la la-envelope-o"><i class="fa fa-envelope" aria-hidden="true"></i></span><a href="#">{{$user->email}}</a></li>
                            </ul>
                        </div>
                        
                        <div class="dashborad-box mb-0">
                            <h4 class="heading pt-0">Update Profile</h4>
                            
                            <div class="section-inforamation">
                                <form method="POST" action="{{ route('update_profile') }}"  enctype="multipart/form-data">
                                @csrf
                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <label>First Name *</label>
                                                <input type="text" class="form-control" name="first_name" placeholder="Enter your First name" value="{{$user->first_name}}" required>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <label>Last Name *</label>
                                                <input type="text" class="form-control" name="last_name" placeholder="Enter your Last name" value="{{$user->last_name}}" required>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <label>Phone Number *</label>
                                                <input type="text" class="form-control" name="phone_number" placeholder="Ex: +1-800-7700-00" value="{{$user->phone_number}}" required>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <!-- (.jpg, .jpeg, .png formats only.) -->
                                                <label>User Image </label>
                                                <input type="file" name="image"  accept=".jpg, .jpeg, .png">
                                            </div>
                                        </div>
                                        @if($user->providers_id == null)
                                        <div class="col-md-12">
                                            <div class="form-group">
                                                <label for="t-text">Company Name *</label>                                            
                                                <input type="text" name="company_name" id="company_name" value="{{ $user->company_name }}" class="form-control" placeholder="Enter Name" required>
                                            </div>
                                        </div>
                                        @endif
                                        <div class="col-md-6 ">
                                            <div class=" form-group ">
                                                <label>Country *</label>                                            
                                                <select class="custom-select" name="country_id" id="country_id" required>
                                                    <option value="">Selct Country</option>
                                                    @foreach ($countries as $country)
                                                    <option value="{{ $country->country_id }}" {{ $country->country_id == $user->country_id ? "selected" : ""}} >{{ $country->country_name }}</option>    
                                                    @endforeach                                
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-6 ">
                                            <div class="form-group ">
                                                <label>City *</label>                                            
                                                <select class="custom-select" name="city_id" id="city_id" required>
                                                    <option value="">Selct City</option>
                                                    @foreach ($cities as $city)
                                                    <option value="{{ $city->id }}" {{ $city->id  == $user->city_id ? "selected" : ""}} >{{ $city->city_name_en }}</option>    
                                                    @endforeach                                
                                                </select>
                                            </div>
                                        </div>
                                        @if($user->providers_id)
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="control-label">Passport ID *</label>
                                                <input class="form-control" type="text" placeholder="Enter Passport ID " maxlength="40" id="passport_id" name="passport_id" value="{{ $user->passport_id }}" required>
                                            </div> 
                                        </div>
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="control-label">Emirates ID *</label>
                                                <input class="form-control" type="text" placeholder="Enter Emirates ID" maxlength="20" id="emirates_id" name="emirates_id" value="{{ $user->emirates_id }}" required>
                                            </div> 
                                        </div>
                                        @endif
                                        @if($user->providers_id == null)
                                        <div class="col-md-12">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="form-group">
                                                        <label>Upload Trade license</label>
                                                        <input type="file"  id="trade_license" for="imagePreviewHomepage" placeholder="" name="trade_license" accept=".jpg, .png, .jpeg" value="" />
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="form-group">
                                                        @if ($user->trade_license)
                                                            <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $user->trade_license }}" src="{{public_url()}}{{ $user->trade_license }}">
                                                        @endif
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        @endif
                                        
                                        @if($service_types)
                                        <div class="col-md-12 mb-4 service_pro">
                                            <h4> Providing Service types</h4>
                                            <div class="row">
                                                @foreach ($service_types as $key => $type)
                                                    <div class="col-md-4 provider_service" >
                                                        <span class="selected" data-id="96">{{$type->name_en}}</span>
                                                    </div>
                                                @endforeach
                                            </div>
                                        </div>
                                        @endif
                                        @if($service_areas)
                                        <div class="col-md-12 mb-4 service_pro">
                                            <h4>Service Providing Areas</h4>
                                            <div class="row">
                                                @foreach ($service_areas as $key => $area)
                                                    <div class="col-md-4 provider_service" >
                                                        <span class="selected" data-id="96">{{$area->name_en}}</span>
                                                    </div>
                                                @endforeach
                                            </div>
                                        </div>
                                        @endif
                                        <div class="col-lg-12">
                                            <div class="form-group">
                                                <label>Address *</label>
                                                <textarea name="location" class="form-control" placeholder="Write your address here" required>{{$user->location}}</textarea>
                                            </div>
                                        </div>
                                        <div class="col-lg-12">
                                            <div class="form-group">
                                                <label>About Yourself *</label>
                                                <textarea name="about_me" class="form-control" placeholder="Write about userself" required>{{$user->about_me}}</textarea>
                                            </div>
                                        </div>
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-lg mt-2">Submit</button>
                                </form>
                            </div>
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