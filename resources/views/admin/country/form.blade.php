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
                    <form method="post" action="{{route('admin.country.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="{{ $country->country_id }}">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Country name  *</label>
                                <input type="text" name="country_name" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$country->country_name}}" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Country name ar</label>
                                <input type="text" name="country_name_ar" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$country->country_name_ar}}">
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Timezone</label>
                                <input type="text" name="timezone" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$country->timezone}}">
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Country Dial Code  *</label>
                                <input type="number" name="country_dial_code" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$country->country_dial_code}}" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Status *</label>
                                <select name="country_status" class="form-control" required>
                                    <option <?= $country->country_status == 1 ? 'selected' : '' ?> value="1">Active</option>
                                    <option <?= $country->country_status == 0 ? 'selected' : '' ?> value="0">In Active</option>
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
<script>

    $(".form-validate").submit(function(e) {
        e.preventDefault();
    }).validate({
        rules: {
            youtube_video_link: {
                required: true,
                url: true
            }          
        },
        messages: {
            youtube_video_link: {
                required: "Please enter youtube video link",
                url: "Please enter valid url link"
            }
        },
        submitHandler: function(form) { 
            $.ajax({
                type:'POST',
                url: "{{ route("admin.video.add_edit_save")}}",
                data: $('.form-validate').serialize(),
                success: function(response) {
                    if(response.success){
                        toastr["success"](response.message);
                        setTimeout(function(){ 
                            window.location.href = "{{ route("admin.video.list")}}";
                        }, 2000);                        
                    } else {
                        toastr["error"](response.message);
                    }
                }            
            });
        }
    });

    $(document).ready(function(){
        if ($("#id").val()) {
           get_youtube_video_image();
        }
    });

    function get_youtube_video_image(){
        if ($("#id").val() != null) {
            var video_id = $("#youtube_video_id").val();
            if(video_id){
                var image_path = '<img width="300" height="170" src="https://img.youtube.com/vi/'+video_id+'/maxresdefault.jpg">';
                $("#youtube_image").html(image_path);
            }
        } else{
            var youtube_video_link = $("#youtube_video_link").val();
            var video_id = youtube_video_link.split('v=')[1];
            var ampersandPosition = video_id.indexOf('&');
            if(ampersandPosition != -1) {
                video_id = video_id.substring(0, ampersandPosition);
            }
            var image_path = '<img width="300" height="170" src="https://img.youtube.com/vi/'+video_id+'/maxresdefault.jpg">';            
            $("#youtube_video_id").val(video_id);
            $("#youtube_image").html(image_path);
        }
    }
</script>

@endsection