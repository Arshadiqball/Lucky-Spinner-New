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
                    <form method="post" action="{{route('admin.services.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="{{ $service->id }}">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Name en *</label>
                                <input type="text" name="name_en" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$service->name_en}}" placeholder="Service Name En" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Name ar</label>
                                <input type="text" name="name_ar" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$service->name_ar}}" placeholder="Service Name Ar">
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Parent </label> 
                                <select class="custom-select" name="service_type_id" id="service_type_id" required readonly>
                                    <option value="">Selct Parent Service Type</option>
                                    @foreach ($service_types as $type)
                                    <option value="{{ $type->id }}" {{ $service->service_type_id == $type->id ? "selected" : ""}} >{{ $type->name_en }}</option>    
                                    @endforeach                                
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Sort Order</label>
                                <input type="number" name="sort_order" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$service->sort_order ?  $service->sort_order : 1}}" min="1">
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Status</label>
                                <select name="status" class="form-control">
                                    <option <?= $service->status == 1 ? 'selected' : '' ?> value="1">Active</option>
                                    <option <?= $service->status == 0 ? 'selected' : '' ?> value="0">In Active</option>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Price *</label>
                                <input type="number" name="price" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$service->price ?  $service->price : 1}}" placeholder="0.00" required>
                            </div>

                            <div class="col-md-6 form-group">
                                <label>Upload Product Image @if ($service->image != '') <a target="blank" href="{{ $service->image }}"><i class="flaticon-eye"></i></a> @endif</label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input jqv-input" name="image"
                                        data-role="file-image" data-width="320" data-height="200" data-preview="image-preview" 
                                        <?= $service->id == '' ? 'data-jqv-required="true"' : '' ?> name="image" id="product-image" accept=".jpg, .jpeg, .png">
                                    <label class="custom-file-label" for="customFile">Choose file</label>
                                </div>
                            </div>
                            <div  class="col-md-6 form-group" >
                                @if ($service->image)
                                    <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{ $service->image }}" src="{{ $service->image }}">
                                @endif
                            </div>
                          
                            <div class="col-md-12 row form-group">
                                <div class="col-md-4 n-chk">
                                    <label class="new-control new-radio radio-primary">
                                      <input type="radio" class="new-control-input" name="service_type" value="single" {{ $service->service_type == 'single' ? "checked" : ""}}>
                                      <span class="new-control-indicator"></span>Single Service
                                    </label>
                                </div>
                                <div class="col-md-4 n-chk">
                                    <label class="new-control new-radio radio-primary">
                                      <input type="radio" class="new-control-input" name="service_type" value="weekly" {{ $service->service_type == 'weekly' ? "checked" : ""}}>
                                      <span class="new-control-indicator"></span>Weekly Service
                                    </label>
                                </div>
                                <div class="col-md-4 n-chk">
                                    <label class="new-control new-radio radio-primary">
                                      <input type="radio" class="new-control-input" name="service_type" value="monthly" {{ $service->service_type == 'monthly' ? "checked" : ""}}>
                                      <span class="new-control-indicator"></span>Monthly Service
                                    </label>
                                </div>
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label for="t-text">Description En</label>
                                <textarea id="desc_en" name="desc_en" class="form-control description">{{ $service->desc_en  }}</textarea>
                            </div>
                            <div class="col-md-6 form-group">
                                <label for="t-text">Description Ar</label>
                                <textarea id="desc_ar" name="desc_ar" class="form-control description">{{ $service->desc_ar  }}</textarea>
                            </div>

                            <div class="col-md-12 form-group mt-5">
                                <div class="form-group">
                                    <h3 class="tile-title" >Rates list 
                                        <i class="btn btn-button-7 fa fa-plus-circle" id="add_rate" style="float: right;" aria-hidden="true"> Add More</i> 
                                    </h3>
                                </div>
                            </div>
                            <div class="col-md-12 form-group">
                                <div class="form-group">
                                    <div id="rates_list">
                                            @php
                                                $ke = 0;
                                            @endphp
                                        <div class="col-md-12 mt-3">
                                            @foreach ($service->rates as $key => $rate)
                                                <div class="row mt-5">
                                                    <div class="col-md-11 row">
                                                        <div class="col-md-6 form-group">
                                                            <label>Select Hour *</label>
                                                            <select class="form-control" name="rates[{{$key}}][service_time]" required>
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
                                                            <label>Price *</label>
                                                            <input type="number" name="rates[{{$key}}][price]" class="form-control jqv-input"  value="{{$rate->price ?  $rate->price : 1}}" placeholder="0.00" data-jqv-required="true" required>
                                                        </div>
                                                       
                                                        <div class="col-md-6 form-group">
                                                            <label>Remarks En</label>
                                                            <input type="text" name="rates[{{$key}}][desc_en]" class="form-control jqv-input" data-jqv-required="true"
                                                                 placeholder="Remarks En" value="{{$rate->desc_en}}">
                                                        </div>
                                                        <div class="col-md-6 form-group">
                                                            <label>Remarks Ar</label>
                                                            <input type="text" name="rates[{{$key}}][desc_ar]" class="form-control jqv-input" data-jqv-required="true"
                                                                 placeholder="Remarks Ar" value="{{$rate->desc_ar}}">
                                                        </div>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <button type="button" class="btn btn-danger removerate"><i class="fa fa-minus">-</i></button>
                                                    </div>
                                                </div>
                                                @php
                                                    $ke = $key +1 ;
                                                @endphp
                                            @endforeach
                                    </div>
                                </div>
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
<script type="text/javascript">
    var index = "{{$ke != null ? $ke : 0}}";
    $("#add_rate").click(function () {
        var html =`
        <div class="col-md-12 mt-5">
            <div class="row">
                <div class="col-md-11 row">
                    <div class="col-md-6 form-group">
                        <label>Select Hour *</label>
                        <select class="form-control" name="rates[`+index+`][service_time]" required>
                             <option value="1" >1 Hour</option>
                             <option value="2"  >2 Hours</option>
                             <option value="3"  >3 Hours</option>
                             <option value="4"  >4 Hours</option>
                             <option value="5"  >5 Hours</option>
                             <option value="6"  >6 Hours</option>
                             <option value="7"  >7 Hours</option>
                             <option value="8"  >8 Hours</option>
                             <option value="9"  >9 Hours</option>
                             <option value="10"  >10 Hours</option>
                             <option value="11"  >11 Hours</option>
                             <option value="12"  >12 Hours</option>
                             <option value="13"  >13 Hours</option>
                             <option value="14"  >14 Hours</option>
                             <option value="15"  >15 Hours</option>
                             <option value="16"  >16 Hours</option>
                             <option value="17"  >17 Hours</option>
                             <option value="18"  >18 Hours</option>
                             <option value="19"  >19 Hours</option>
                             <option value="20"  >20 Hours</option>
                             <option value="21"  >21 Hours</option>
                             <option value="22"  >22 Hours</option>
                             <option value="23"  >23 Hours</option>
                             <option value="24"  >24 Hours</option>
                       </select>
                   </div>

                    <div class="col-md-6 form-group">
                        <label>Price *</label>
                        <input type="number" name="rates[`+index+`][price]" placeholder="0.00" class="form-control jqv-input" data-jqv-required="true" required>
                    </div>
                   
                    <div class="col-md-6 form-group">
                        <label>Remarks En</label>
                        <input type="text" name="rates[`+index+`][desc_en]" class="form-control jqv-input" data-jqv-required="true"
                             placeholder="Remarks En">
                    </div>
                    <div class="col-md-6 form-group">
                        <label>Remarks Ar</label>
                        <input type="text" name="rates[`+index+`][desc_ar]" class="form-control jqv-input" data-jqv-required="true"
                             placeholder="Remarks Ar">
                    </div>
                </div>
                <div class="col-md-1">
                    <button type="button" class="btn btn-danger removerate"><i class="fa fa-minus">-</i></button>
                </div>
            </div>
        </div>
        `;
           index = index + 1;
        $("#rates_list").append(html);
    });
    $("body").on("click", ".removerate", function () {
        $(this).parent().parent().remove();
    });
</script>

@endsection