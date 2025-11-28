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
            <h3>{{ $page_heading }}</h3>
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
                    <form method="post" action="{{route('admin.payment_methods.save')}}" id="admin-form" enctype="multipart/form-data" class="">
                        <input type="hidden" name="id" value="@if($payment!=null){{ $payment->id }}@endif">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Name</label>
                                <input type="text" name="name" class="form-control jqv-input" data-jqv-required="true"
                                    value="@if($payment!=null){{ $payment->name }}@endif" placeholder="" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Image</label>
                                <input type="file" name="image" class="form-control jqv-input image_upload" data-jqv-required="true" data-preview="image-preview-banner"
                                   >

                            </div>
                            
                            <div class="col-md-6 form-group">
                                <label>Status *</label>
                                <select name="status" class="form-control">
                                    <option <?= ($payment!=null && $payment->status == 1) ? 'selected' : '' ?> value="1">Active</option>
                                    <option <?= ($payment!=null && $payment->status == 0) ? 'selected' : '' ?> value="0">In Active</option>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                            <img id="image-preview-banner" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="@if($payment!=null){{$payment->image }}@endif" src="@if($payment!=null){{$payment->image }}@endif">
                            </div>
                            <div class="col-md-6 form-group">
                                <input type="checkbox"  id="android" name="android" value="1" @if($payment!=null && $payment->android==1) checked @endif><label for="android">Android</label>
                                <input type="checkbox" id="ios" name="ios" value="1" @if($payment!=null && $payment->ios==1) checked @endif><label for="ios">Ios</label>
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
     $("#admin-form").submit(function(e) {
            e.preventDefault();
        }).validate({
            rules: {
                name: "required",
                live_link: "required",
                start_date: "required",
                start_time: "required",
                first_prize: "required",
                second_prize: "required",
                third_prize: "required",
                "ads[]": "required"
            },
            messages: {
                name: "Please enter Contest name",
                live_link: "Please enter Live stream link",
                start_date: "Please enter Start Date",
                start_time: "Please enter Start time",
                first_prize: "Please enter First Price",
                second_prize: "Please enter Second Prize",
                third_prize: "Please enter Third Prize",
                "ads[]": "Please enter Ads link"
            },
            submitHandler: function(form) {
                     //var FormAttr = $('.form-validate').serializeArray();
                     var form = $('#admin-form')[0];
                     var FormAttr = new FormData(form);
                     $.ajax({
                    type: 'POST',
                    enctype: 'multipart/form-data',
                    processData: false,  
                    contentType: false,
                    cache: false,
                    url: "{{route('admin.payment_methods.save')}}",
                    data:FormAttr,
                    success: function(response) {
                        if (response.success) {
                            toastr["success"](response.message);
                            setTimeout(function() {
                                window.location.href = "{{ route('admin.payment_methods') }}";
                            }, 100);
                        } else {
                            toastr["error"](response.message);
                        }
                    }
                });
            
        }
    });

        function readURL(input,preview) {
     for(var i =0; i< input.files.length; i++){
         if (input.files[i]) {
            var reader = new FileReader();

            reader.onload = function (e) {
                $('#'+preview).attr('src',e.target.result).removeClass('d-none');
               
            }
            reader.readAsDataURL(input.files[i]);
           }
        }
    }

    $(".image_upload").change(function(){
        readURL(this,$(this).attr('data-preview'));
    });
</script>
@endsection