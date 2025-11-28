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

        <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12  layout-spacing">
            @if ( session('error'))
                <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                    <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                    <strong> {{ session('error') }} </strong>
                </div>
            @endif
            <div class="statbox widget box box-shadow">
                
                <div class="widget-content widget-content-area">
                    <form method="post" action="{{route('admin.cms_pages.save')}}" id="admin-form" enctype="multipart/form-data">
                        @csrf
                        <input type="hidden" name="id" id="id" value="{{ $cms_page->id }}" >

                        <div class="row">
                            <div class=" col-md-4 form-group">
                                <label for="t-text">Name en</label>
                                <input type="text" name="title_en" id="title_en" value="{{ $cms_page->title_en }}" class="form-control" placeholder="Enter title in English" required>
                            </div>

                            <div class=" col-md-4 form-group d-none">
                                <label for="t-text">Name Ar</label>
                                <input type="text" name="title_ar" id="title_ar" value="{{ $cms_page->title_ar }}" class="form-control" placeholder="Enter title in Arabic" required>
                            </div>
                            <div class=" col-md-4 form-group">
                                <label for="t-text">Page Type</label>   

                                <select class="custom-select mb-4" name="article_type_id" id="status" required>
                                    @foreach($articleType as $each)
                                    <option value="{{$each->article_type_id}}" 
                                        {{ $cms_page->article_type_id == $each->article_type_id ? "selected" : ""}} >{{$each->article_type_desc}}</option>
                                    @endforeach
                                </select>                            
                            </div>

                            <div class=" col-md-4 form-group">
                                <label for="t-text">Status</label>                                            
                                <select class="custom-select mb-4" name="status" id="status" required>
                                    <option value="1" {{ $cms_page->status == 1 ? "selected" : ""}} >Active</option>
                                    <option value="0" {{ $cms_page->status == 0 ? "selected" : ""}} >In Active</option>
                                </select>                            
                            </div>
                            <div class=" col-md-12 form-group row">
                                <div class="col-md-12 col-sm-12">
                                    <label for="t-text">Description En</label>
                                    <textarea id="desc_en" name="desc_en" class="form-control description">{{ $cms_page->desc_en  }}</textarea>
                                </div>                            
                            </div>
                            <div class=" col-md-12 form-group row d-none">
                                <div class="col-md-12 col-sm-12">
                                    <label for="t-text">Description Ar</label>
                                    <textarea id="desc_ar" name="desc_ar" class="form-control description">{{ $cms_page->desc_ar  }}</textarea>
                                </div>                            
                            </div>
                        </div>

                        <div class="form-group">
                            <input type="submit" name="txt" class="mt-4 btn btn-button-7">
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
<script src="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.js') }}"></script>
<script>
     
    // Toaster options
    toastr.options = {
        "closeButton": false,
        "debug": false,
        "newestOnTop": false,
        "progressBar": false,
        "rtl": false,
        "positionClass": "toast-top-right",
        "preventDuplicates": false,
        "onclick": null,
        "showDuration": 300,
        "hideDuration": 1000,
        "timeOut": 1000,
        "extendedTimeOut": 1000,
        "showEasing": "swing",
        "hideEasing": "linear",
        "showMethod": "fadeIn",
        "hideMethod": "fadeOut"
    }

</script>

@endsection