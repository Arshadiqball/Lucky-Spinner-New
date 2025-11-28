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
                    <form method="post" action="{{route('admin.rates.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="{{ $rate->id }}">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Service</label>                                            
                                <select class="custom-select" name="service_id" id="service_id" required>
                                    <option value="">Selct Service</option>
                                    @foreach ($services as $type)
                                    <option value="{{ $type->id }}" {{ $rate->service_id == $type->id ? "selected" : ""}} >{{ $type->name_en }}</option>    
                                    @endforeach                                
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Hour</label>
                                <select class="form-control" name="service_time">
                                     <option value="1" {{$rate->service_time == 1 ? 'selected' : ''}} >1 Hour</option>
                                     <option value="2" {{$rate->service_time == 2 ? 'selected' : ''}} >2 Hours</option>
                                     <option value="3" {{$rate->service_time == 3 ? 'selected' : ''}} >3 Hours</option>
                                     <option value="4" {{$rate->service_time == 4 ? 'selected' : ''}} >4 Hours</option>
                                     <option value="5" {{$rate->service_time == 5 ? 'selected' : ''}} >5 Hours</option>
                                     <option value="6" {{$rate->service_time == 6 ? 'selected' : ''}} >6 Hours</option>
                                     <option value="7" {{$rate->service_time == 7 ? 'selected' : ''}} >7 Hours</option>
                                     <option value="8" {{$rate->service_time == 8 ? 'selected' : ''}} >8 Hours</option>
                                     <option value="9" {{$rate->service_time == 9 ? 'selected' : ''}} >9 Hours</option>
                                     <option value="10" {{$rate->service_time == 10 ? 'selected' : ''}} >10 Hours</option>
                                     <option value="11" {{$rate->service_time == 11 ? 'selected' : ''}} >11 Hours</option>
                                     <option value="12" {{$rate->service_time == 12 ? 'selected' : ''}} >12 Hours</option>
                                     <option value="13" {{$rate->service_time == 13 ? 'selected' : ''}} >13 Hours</option>
                                     <option value="14" {{$rate->service_time == 14 ? 'selected' : ''}} >14 Hours</option>
                                     <option value="15" {{$rate->service_time == 15 ? 'selected' : ''}} >15 Hours</option>
                                     <option value="16" {{$rate->service_time == 16 ? 'selected' : ''}} >16 Hours</option>
                                     <option value="17" {{$rate->service_time == 17 ? 'selected' : ''}} >17 Hours</option>
                                     <option value="18" {{$rate->service_time == 18 ? 'selected' : ''}} >18 Hours</option>
                                     <option value="19" {{$rate->service_time == 19 ? 'selected' : ''}} >19 Hours</option>
                                     <option value="20" {{$rate->service_time == 20 ? 'selected' : ''}} >20 Hours</option>
                                     <option value="21" {{$rate->service_time == 21 ? 'selected' : ''}} >21 Hours</option>
                                     <option value="22" {{$rate->service_time == 22 ? 'selected' : ''}} >22 Hours</option>
                                     <option value="23" {{$rate->service_time == 23 ? 'selected' : ''}} >23 Hours</option>
                                     <option value="24" {{$rate->service_time == 24 ? 'selected' : ''}} >24 Hours</option>
                               </select>
                           </div>

                            <div class="col-md-6 form-group">
                                <label>Price</label>
                                <input type="number" name="price" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$rate->price ?  $rate->price : 1}}" min="1">
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Status</label>
                                <select name="status" class="form-control">
                                    <option <?= $rate->status == 1 ? 'selected' : '' ?> value="1">Active</option>
                                    <option <?= $rate->status == 0 ? 'selected' : '' ?> value="0">In Active</option>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Remarks En</label>
                                <input type="text" name="desc_en" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$rate->desc_en}}" placeholder="Remarks En">
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Remarks Ar</label>
                                <input type="text" name="desc_ar" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$rate->desc_ar}}" placeholder="Remarks Ar">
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