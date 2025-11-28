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
                    <form method="post" action="{{route('admin.property_nearby_areas.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="{{ $area->id }}">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Property</label>                                            
                                <select class="custom-select" name="property_id" id="property_id" required>
                                    <option value="">Selct property</option>
                                    @foreach ($properties as $type)
                                    <option value="{{ $type->property_id }}" {{ $area->property_id == $type->property_id ? "selected" : ""}} >{{ $type->property_name }}</option>    
                                    @endforeach                                
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Area</label>                                            
                                <select class="custom-select" name="area_id" id="area_id" required>
                                    <option value="">Selct area</option>
                                    @foreach ($areas as $type)
                                    <option value="{{ $type->id }}" {{ $area->area_id == $type->id ? "selected" : ""}} >{{ $type->name_en }}</option>    
                                    @endforeach                                
                                </select>
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label>Status</label>
                                <select name="status" class="form-control">
                                    <option <?= $area->status == 1 ? 'selected' : '' ?> value="1">Active</option>
                                    <option <?= $area->status == 0 ? 'selected' : '' ?> value="0">In Active</option>
                                </select>
                            </div>
                            {{-- <div class="col-md-6 form-group">
                                <label>Area Name En</label>
                                <input type="text" name="nearby_area_en" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$area->nearby_area_en}}" placeholder="Area Name En" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Area Name Ar</label>
                                <input type="text" name="nearby_area_ar" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$area->nearby_area_ar}}" placeholder="Area Name Ar">
                            </div> --}}

                            <div class="col-md-6 form-group">
                                <label>Time Long</label>
                                <input type="text" name="to_time" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$area->to_time}}" placeholder="Time Long From Selected Property" required>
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