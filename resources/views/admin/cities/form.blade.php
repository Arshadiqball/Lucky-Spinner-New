@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/jqvalidation/custom-jqBootstrapValidation.css') }}">
    <link href="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.css') }}" rel="stylesheet" type="text/css" />
    <!-- END GLOBAL MANDATORY STYLES -->    
    <style type="text/css">
        .error{
            color: red;
            display: block;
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
        @if ( session('error'))
            <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                <strong> {{ session('error') }} </strong>
            </div>
        @endif

        <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                
                <div class="widget-content widget-content-area">
                    <form method="post" action="{{route('admin.cities.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="{{ $city->id }}">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>City Name En *</label>
                                <input type="text" name="city_name_en" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$city->city_name_en}}" placeholder="City Name En" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>City Name Ar *</label>
                                <input type="text" name="city_name_ar" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$city->city_name_ar}}" placeholder="City Name Ar" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Country *</label>                                            
                                <select class="custom-select" name="country_id" id="country_id" required>
                                    <option value="">Selct Country</option>
                                    @foreach ($countries as $type)
                                    <option value="{{ $type->country_id }}" {{ $city->country_id == $type->country_id ? "selected" : ""}} >{{ $type->country_name }}</option>    
                                    @endforeach                                
                                </select>
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label>Status *</label>
                                <select name="status" class="form-control">
                                    <option <?= $city->status == 1 ? 'selected' : '' ?> value="1">Active</option>
                                    <option <?= $city->status == 0 ? 'selected' : '' ?> value="0">In Active</option>
                                </select>
                            </div>
                            
                            <div class="col-md-12 text-center mt-3">
                                <button type="submit" class="mt-4 btn btn-button-7">Submit</button>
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
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.3/jquery.validate.js"></script>


@endsection