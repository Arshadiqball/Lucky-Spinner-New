@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css"
        href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">
    <link rel="stylesheet" type="text/css"
        href="{{ asset('admin-assets/plugins/jqvalidation/custom-jqBootstrapValidation.css') }}">
    <link href="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.css') }}" rel="stylesheet"
        type="text/css" />
    <!-- END GLOBAL MANDATORY STYLES -->
    <style type="text/css">
        .error {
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
            @if (session('error'))
                <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                    <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                    <strong> {{ session('error') }} </strong>
                </div>
            @endif

            <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12  layout-spacing">
                <div class="statbox widget box box-shadow">

                    <div class="widget-content widget-content-area">
                        <form method="post" id="admin-form"
                            action="{{ route('admin.banner.save')}}"
                            enctype="multipart/form-data">
                            @csrf()
                            <input type="hidden" name="id" value="{{ $banner->id }}">
                            <div class="row">
                                <div class="col-md-6 form-group">
                                    <label>Name</label>
                                    <input type="text" name="name"
                                        class="form-control @error('name') is-invalid @enderror jqv-input"
                                        data-jqv-required="true" value="{{ $banner->name }}"
                                        placeholder=" Name">

                                </div>
                                
                                <div class="col-md-6 form-group">
                                    <label>Image (Suggested dimension for image is 1024 x 542)</label>
                                    <input type="file" name="image"
                                        class="form-control @error('image') is-invalid @enderror jqv-input"
                                        data-jqv-required="true" value="{{ $banner->image }}" placeholder="Image">
                                </div>
                                
                                <div class="col-md-6 form-group">
                                    <label>Status</label>
                                    <select name="status" class="form-control" required>
                                        <option <?= $banner->status == 1 ? 'selected' : '' ?> value="1">Active</option>
                                        <option <?= $banner->status == 0 ? 'selected' : '' ?> value="0">In Active</option>
                                    </select>
                                </div>
                                <div  class="col-md-6 form-group" >
                                    @if ($banner->image)
                                        <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{ public_url().$banner->image }}" src="{{ public_url().$banner->image }}">
                                    @endif
                                </div>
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




@endsection
