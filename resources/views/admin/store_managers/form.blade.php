
@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/jqvalidation/custom-jqBootstrapValidation.css') }}">
    <link href="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.css') }}" rel="stylesheet" type="text/css" />
    <link href="{{ asset('admin-assets/plugins/editors/tinymce/stylesheet.css') }}" rel="stylesheet" type="text/css" />
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <!-- END GLOBAL MANDATORY STYLES -->    
    <style type="text/css">
        .error{
            color: red;
            display: block;
        }
        .select2-container .select2-selection--multiple{
           width: 100%;
        }
    </style>
@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>{{ $page_title }}</h3>
        </div>
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12  layout-spacing">
            @if (session('error'))
                  <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                     <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                     <strong> {{ session('error') }} </strong>
                  </div>
            @endif
            <div class="statbox widget box box-shadow">                
                <div class="widget-content widget-content-area" style="height: inherit">
                    <form method="post" action="{{route('admin.store_managers.save')}}" id="admin-form" enctype="multipart/form-data">
                        @csrf
                        <input type="hidden" name="id" id="id" value="{{ $manager->id }}" >


                        <input type="hidden" name="providers_id" id="providers_id" value="{{ Request::get('provider') }}" >
                        <div class="form-group row">
                            
                            <div class="col-md-6 form-group">
                                <label for="t-text">First Name *</label>                                            
                                <input type="text" name="first_name" id="first_name" value="{{ $manager->first_name }}" class="form-control" placeholder="Enter Name" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label for="t-text">Last Name *</label>                                            
                                <input type="text" name="last_name" id="last_name" value="{{ $manager->last_name }}" class="form-control" placeholder="Enter Name" required>
                            </div>
                            @if(!Request::has('provider'))
                            <div class="col-md-12 form-group">
                                <label for="t-text">Company Name *</label>                                            
                                <input type="text" name="company_name" id="company_name" value="{{ $manager->company_name }}" class="form-control" placeholder="Enter Name" required>
                            </div>
                            @endif
                            <div class="col-md-6 form-group">
                                <label for="t-text">Phone *</label>                                            
                                <input type="text" name="phone_number" id="phone_number" value="{{ $manager->phone_number }}" class="form-control" placeholder="Enter Phone" required>
                            </div>
                            <div class="col-md-6 form-group"> 
                                <label for="t-text">Gneder</label>                                            
                                <select class="custom-select mb-4" name="gender" id="gender" required>
                                    <option value="1" {{ $manager->gender == 1 ? "selected" : ""}} >Male</option>
                                    <option value="2" {{ $manager->gender == 2 ? "selected" : ""}} >Female</option>
                                    <option value="3" {{ $manager->gender == 3 ? "selected" : ""}} >Others</option>
                                </select>                            
                            </div>
                            <div class="col-md-6 form-group">
                                <label for="t-text">Email *</label>                                            
                                <input type="email" name="email" id="email" value="{{ $manager->email }}" class="form-control" placeholder="Enter Email" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label for="t-text">Password @if($manager->id == null) * @endif</label>
                                <input type="password" name="password" id="password"  class="form-control" placeholder="Enter Password" @if($manager->id == null) required @endif>
                            </div>
                            <div class="col-md-6 form-group"> 
                                <label for="t-text">Status</label>                                            
                                <select class="custom-select mb-4" name="status" id="status" required>
                                    <option value="1" {{ $manager->status == 1 ? "selected" : ""}} >Active</option>
                                    <option value="0" {{ $manager->status == 0 ? "selected" : ""}} >In Active</option>
                                </select>                            
                            </div>
                            <div class="col-md-3 form-group">
                                <label>Country *</label>                                            
                                <select class="custom-select" name="country_id" id="country_id" required>
                                    <option value="">Selct Country</option>
                                    @foreach ($countries as $country)
                                    <option value="{{ $country->country_id }}" {{ $country->country_id == $manager->country_id ? "selected" : ""}} >{{ $country->country_name }}</option>    
                                    @endforeach                                
                                </select>
                            </div>
                            <div class="col-md-3 form-group">
                                <label>City *</label>                                            
                                <select class="custom-select" name="city_id" id="city_id" required>
                                    <option value="">Selct City</option>
                                    @foreach ($cities as $city)
                                    <option value="{{ $city->id }}" {{ $city->id  == $manager->city_id ? "selected" : ""}} >{{ $city->city_name_en }}</option>    
                                    @endforeach                                
                                </select>
                            </div>
                            @if(!Request::has('provider'))
                            <div class="col-md-12 col-sm-12 mt-3">
                                <label for="t-text">Select Service type</label>                                            
                                <select class="form-control" name="user_service_type[]" id="user_service_type" multiple>
                                    @php
                                        $user_service_type = explode(',', $manager->user_service_type);
                                    @endphp
                                    @foreach ($service_types as $value)
                                    <option value="{{ $value->id }}" {{ (in_array($value->id, $user_service_type)) ? "selected" : ""}} >{{ $value->name_en }}</option>    
                                    @endforeach                                
                                </select>
                            </div> 

                            <div class="col-md-12 col-sm-12 mt-3">
                                <label for="t-text">Select Areas </label>                                            
                                <select class="form-control" name="user_areas[]" id="user_areas" multiple>
                                    @php
                                        $user_areas = explode(',', $manager->user_areas);
                                    @endphp
                                    @foreach ($areas as $area)
                                    <option value="{{ $area->id }}" {{ (in_array($area->id, $user_areas)) ? "selected" : ""}} >{{ $area->name_en }}</option>    
                                    @endforeach                                
                                </select>
                            </div> 
                            @else
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="control-label">Passport ID</label>
                                    <input class="form-control" type="text" placeholder="Enter passport id" maxlength="40" id="passport_id" name="passport_id" value="{{ $manager->passport_id }}">
                                </div> 
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="control-label">Emirates ID</label>
                                    <input class="form-control" type="text" placeholder="Enter password" maxlength="20" id="emirates_id" name="emirates_id" value="{{ $manager->emirates_id }}">
                                </div> 
                            </div>
                            @endif

                        </div>
                        
                        <div class="col-md-12 form-group mt-5">
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="form-group">
                                       Upload User Image 
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <input type="file" class="form-control boxed formImage" id="image" for="imagePreviewHomepage" placeholder="" name="image" accept=".jpg, .png, .jpeg" value="" />
                                        <p>Accepts .jpg, .jpeg, .png formats only.</p>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                    <div class="form-group">
                                        @if ($manager->image)
                                            <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $manager->image }}" src="{{public_url()}}{{ $manager->image }}">
                                        @endif
                                    </div>
                                </div>
                            </div>
                        </div>
                        @if(!Request::has('provider'))
                        <div class="col-md-12 form-group mt-5">
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="form-group">
                                        Upload Trade license
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <input type="file" class="form-control boxed formImage" id="trade_license" for="imagePreviewHomepage" placeholder="" name="trade_license" accept=".jpg, .png, .jpeg" value="" />
                                        <p>Accepts .jpg, .jpeg, .png formats only.</p>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                    <div class="form-group">
                                        @if ($manager->trade_license)
                                            <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $manager->trade_license }}" src="{{public_url()}}{{ $manager->trade_license }}">
                                        @endif
                                    </div>
                                </div>
                            </div>
                        </div>
                        @endif

                        <div class="form-group row">
                            <div class="col-md-12 col-sm-12">
                                <input type="submit"  class="mt-4 btn btn-button-7">
                            </div>                            
                        </div>

                    </form>
                </div>
            </div>
        </div>
        
    </div>

</div>

@endsection

@section('footerJs')


@endsection