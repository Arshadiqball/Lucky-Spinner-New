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
                <form method="post" id="admin-form" action="{{ $faq->id == null ? route('admin.faq.store') : url('admin/faq/update',['id'=>$faq->id]) }}" enctype="multipart/form-data">
                @csrf()
                <div class="row">
                <div class="col-md-6 form-group">
                    <label>Title (eng)</label>
                    <input type="text" name="title_en" class="form-control @error('title_en') is-invalid @enderror jqv-input" data-jqv-required="true" value="{{$faq->title_en}}" placeholder=" Title (eng)">

                </div>
                <div class="col-md-6 form-group d-none">
                    <label>Title (ar) </label>
                    <input type="text" name="title_ar" class="form-control @error('title_ar') is-invalid @enderror jqv-input" data-jqv-required="true" value="{{$faq->title_ar}}" placeholder=" Title (ar)">
                </div>
                </div>

                <div class="form-group">
                    <label>Description (eng) </label>
                    <textarea class="form-control description  @error('desc_en') is-invalid @enderror " id ="desc_en" row='4' placeholder="Description (eng)" name="desc_en">{{$faq->desc_en}}</textarea>
                </div>
                <div class="form-group d-none">
                    <label>Description (ar) </label>
                    <textarea class="form-control  description @error('desc_ar') is-invalid @enderror " id="desc_ar" placeholder="Description (ar)" name="desc_ar">{{$faq->desc_ar}} </textarea>
                </div>
                <div class="form-group">
                    <button type="submit" class="mt-4 btn btn-button-7">Save </button>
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
<script>

    tinymce.init({
        selector: '#desc_en'
        selector: '#desc_ar'
      });

    // $(".form-validate").submit(function(e) {
    //     e.preventDefault();
    // }).validate({
    //     rules: {
    //         name: {
    //             required: true,
    //             url: true
    //         }          
    //     },
    //     messages: {
    //         name: {
    //             required: "Please enter name",
    //             text: "Please enter valid name"
    //         }
    //     },
    //     submitHandler: function(form) { 
    //         $.ajax({
    //             type:'POST',
    //             url: "{{ $faq->id == null ? route('admin.faq.store') : route('admin.faq.update',$faq->id) }}",
    //             data: $('.form-validate').serialize(),
    //             success: function(response) {
    //                 if(response.success){
    //                     toastr["success"](response.message);
    //                     setTimeout(function(){ 
    //                         window.location.href = "{{ route("admin.faq.index")}}";
    //                     }, 2000);                        
    //                 } else {
    //                     toastr["error"](response.message);
    //                 }
    //             }            
    //         });
    //     }
    // });
</script>



@endsection