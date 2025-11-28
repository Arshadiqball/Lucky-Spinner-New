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
                    <form method="post" action="{{route('admin.get_points.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="@if($points !=null){{ $points->id }}@endif">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Title *</label>
                                <input type="text" name="name" class="form-control jqv-input" data-jqv-required="true"
                                    value="@if($points !=null){{ $points->name }}@endif" placeholder="Name" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Earn Point</label>
                                <input type="text" name="point" class="form-control jqv-input" data-jqv-required="true" value="@if($points !=null){{ $points->point }}@endif" required
                                     >
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Video Type</label>
                                <select name="video_type"  id="video_type" class="form-control" required>

                                    <option <?= ($points!=null && $points->video_type == 1) ? 'selected' : '' ?> value="1">Link</option>
                                    <option <?= ($points!=null && $points->video_type == 0) ? 'selected' : '' ?> value="0">Upload</option>
                                </select>
                            </div>
                            <div class="col-md-6 form-group video_link" style="@if( ($points !=null && $points->video_type ==0)  )  {{'display:none'}} @endif">
                                <label>Url</label>
                                <input type="url" name="video_url" class="form-control jqv-input" data-jqv-required="true"
                                    value="@if($points !=null){{ $points->video_url }}@endif" placeholder="Video url">

                            </div>

                            <div class="col-md-6 form-group video_file" style="@if( ($points !=null && $points->video_type ==1) || ($points ==null) ) {{'display:none'}} @endif">
                                <label>Video File</label>
                                <input type="file" name="video_file" class="form-control jqv-input"
                                     >
                                     <p>Maximum 10 seconds allowed</p>
                                @if($points !=null && $points->video_file !=null )
                                <a href="{{$points->video_file}}" target="_blank">View</a>
                                    @endif
                            </div>
                            <div class="col-md-6 form-group">
                                    <label>Status</label>
                                    <select name="status" class="form-control" required>
                                        <option <?= ($points!=null && $points->status == 1) ? 'selected' : '' ?> value="1">Active</option>
                                        <option <?= ($points!=null && $points->status == 0) ? 'selected' : '' ?> value="0">In Active</option>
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

<script type="text/javascript">
       $("#admin-form").submit(function(e) {
            $('.invalid-feedback').remove();
            e.preventDefault();
        }).validate({
            rules: {
                name: "required",

            },
            messages: {
                name: "Please enter title",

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
                    url: "{{route('admin.get_points.save')}}",
                    data:FormAttr,
                    success: function(response) {
                        if (response.success) {
                            toastr["success"](response.message);
                            setTimeout(function() {
                                window.location.href = "{{ route('admin.get_points') }}";
                            }, 100);
                        } else {
                            if (typeof response['errors'] !== 'undefined') {
                                    var error_def = $.Deferred();
                                    var error_index = 0;
                                    jQuery.each(response['errors'], function(e_field, e_message) {
                                        if (e_message != '') {
                                            $('[name="' + e_field + '"]').eq(0).addClass('is-invalid');
                                            $('<div class="invalid-feedback">' + e_message + '</div>')
                                                .insertAfter($('[name="' + e_field + '"]').eq(0));
                                            if (error_index == 0) {
                                                error_def.resolve();
                                            }
                                            error_index++;
                                        }
                                    });
                                    error_def.done(function() {

                                    });
                                }
                            toastr["error"](response.message);
                        }
                    }
                });

        }
    });

        $('#video_type').on('change',function(){
            if($(this).val() == 1) {
                $('.video_link').show();
                $('.video_file').hide();
            } else {
                $('.video_link').hide();
                $('.video_file').show();
            }
        })
</script>
@endsection
