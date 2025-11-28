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
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/timepicker.js/latest/timepicker.min.css" rel="stylesheet"/>
     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.css"
        integrity="sha512-MQXduO8IQnJVq1qmySpN87QQkiR1bZHtorbJBD0tzy7/0U9+YIC93QWHeGTEoojMVHWWNkoCp8V6OzVSYrX0oQ=="
        crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style type="text/css">
        .error {
            color: red;
            display: block;
        }

        .select2-container .select2-selection--multiple {
            width: 100%;
        }
        ._jw-tpk-container{
            height:180px;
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
                <div class="statbox widget box box-shadow">

                    <div class="widget-content widget-content-area">

                        <form method="post" class="ad-form" enctype="multipart/form-data"  data-parsley-validate="parsley">
                            @csrf
                            <input type="hidden" name="id" id="id" value="{{ $contest->id }}">

                            <div class="row">
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Company</label>
                                    <select name="company_id" class="form-control"   @if($contest!=null) readOnly @endif>
                                        <option value="">Select</option>
                                        @foreach($companies as $each)
                                        <option value="{{$each->id}}" @if( $contest->company_id ==$each->id) {{'selected'}} @endif>{{$each->company_name}}</option>
                                        @endforeach
                                    </select>

                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Name</label>
                                    <input type="text"   name="name" id="name" value="{{ $contest->name }}"
                                        class="form-control" placeholder="Enter Contest name " >
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Live Stream Link</label>
                                    <input type="url" name="live_link" id="live_link" value="{{ $contest->live_link }}"
                                        class="form-control"placeholder="Enter Live Stream Link " >
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Banner Image</label> <?php  ?>
                                    <input type="file" name="banner_image" id="banner_image" value="{{ $contest->banner_image }}"
                                        class="form-control image_upload" placeholder="Enter Banner Image " data-preview="image-preview-banner">
                                        Upload Image Size - 512 x 512
                                    @if ($contest->banner_image)
                                        <img id="image-preview-banner" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{$contest->banner_image }}" src="{{$contest->banner_image }}">
                                    @endif

                                </div>

                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Start Date</label>
                                    <input type="text" name="start_date"  id="start_date" value="@if(isset($contest->start_date)){{ date('d-m-Y',strtotime($contest->start_date)) }}@endif"
                                        class="form-control basicdate"  placeholder="Enter Start Date" >
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Start Time</label>
                                    <input type="text" name="start_time" id="start_time" value="{{ date('H:i',strtotime($contest->start_time)) }}"
                                        class="form-control"  placeholder="Enter Start Time" >
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">First Price</label>
                                    <input type="number" min="0" name="first_prize" id="first_prize" value="{{ ($contest->first_prize) }}"
                                        class="form-control" placeholder="Enter First price" >
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Second Price</label>
                                    <input type="number" min="0" name="second_prize" id="second_prize" value="{{ ($contest->second_prize) }}"
                                        class="form-control" placeholder="Enter Second price" >
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Third Price</label>
                                    <input type="number" min="0" name="third_prize" id="third_prize" value="{{ ($contest->third_prize) }}"
                                        class="form-control" placeholder="Enter Third price" >
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Did Company ask users to attend the event </label>
                                    <select name="contest_type" class="form-control" data-parsley-required="true">
                                        <option value="">Select</option>
                                        <option value="1" @if(isset($contest)&& $contest!=null && $contest->contest_type ==1) selected @endif>Yes</option>
                                        <option value="0" @if(isset($contest) && $contest!=null && $contest->contest_type ==0) selected @endif>No</option>
                                    </select>

                                </div>
                                <div class="col-md-6 form-group">
                                <label>Country</label>
                                 <select class="custom-select " name="country_id" id="country_id" data-parsley-required="true">
                                        <option value="">Choose a Country</option>
                                        @foreach ($country as $row)
                                            <option value="{{ $row->country_id }}"
                                                {{ $contest->country_id == $row->country_id ? 'selected' : '' }}>
                                                {{ $row->country_name }}</option>
                                        @endforeach
                                    </select>

                            </div>
                            <div class="col-md-6 form-group">
                            <label>Status</label>
                             <select class="custom-select " name="status" id="status" data-parsley-required="true">
                                    <option value="1" @if((isset($contest)&& $contest!=null && $contest->status ==1) || ($contest->id==null) ) selected @endif>Active</option>
                                    <option value="0" @if(isset($contest)&& $contest->id!=null && $contest->status ==0) selected @endif>Inactive</option>
                                </select>

                        </div>
                            <div class="col-md-12 form-group">
                                <label>Description</label>
                                <textarea name="description" class="form-control">@if($contest!=null){{$contest->description}}@endif</textarea>
                            </div>
                             <div class=" col-md-6 form-group">
                                    <label for="t-text">Instagram</label>
                                    <input type="url" name="instagram_link"  id="instagram_link" value="{{ $contest->instagram_link }}"
                                        class="form-control" placeholder="Enter Instagram Link">
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Instagram Icon</label>
                                    <input type="file" name="instagram_icon"  id="instagram_icon"
                                        class="form-control image_upload" data-preview="image-preview-instagram">


                                <img id="image-preview-instagram" style="width:100px; height:90px;" class="img-responsive mb-2 @if($contest->instagram_icon =='')  {{'d-none'}} @endif"  data-image="{{$contest->instagram_icon }}" src="{{$contest->instagram_icon }}"
                                         >

                                </div>
                                 <div class=" col-md-6 form-group">
                                    <label for="t-text">Twitter</label>
                                    <input type="url" name="twitter_link"  id="twitter_link" value="{{ $contest->twitter_link }}"
                                        class="form-control" placeholder="Enter Twitter">
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Twitter Icon</label>
                                    <input type="file" name="twitter_icon"  id="twitter_icon"
                                        class="form-control image_upload" data-preview="image-preview-twitter">
                                <img id="image-preview-twitter" style="width:100px; height:90px;" class="img-responsive mb-2 @if($contest->twitter_icon =='')  {{'d-none'}} @endif"  data-image="{{$contest->twitter_icon }}" src="{{$contest->twitter_icon }}"
                                         >



                                </div>
                                 <div class=" col-md-6 form-group">
                                    <label for="t-text">Facebook</label>
                                    <input type="url" name="facebook_link"  id="facebook_link" value="{{ $contest->facebook_link }}"
                                        class="form-control" placeholder="Enter Facebook Link">
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Facebook Icon</label>
                                    <input type="file" name="facebook_icon"  id="facebook_icon"
                                        class="form-control image_upload" data-preview="image-preview-facebook">

                                        <img id="image-preview-facebook" style="width:100px; height:90px;" class="img-responsive mb-2 @if($contest->facebook_icon =='')  {{'d-none'}} @endif"  data-image="{{$contest->facebook_icon }}" src="{{$contest->facebook_icon }}" @if($contest->facebook_icon=="") {{'style="display:none"'}} @endif>

                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Youtube</label>
                                    <input type="url" name="youtube_link"  id="youtube_link" value="{{ $contest->youtube_link }}"
                                        class="form-control" placeholder="Enter Youtube Link">

                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Youtube Icon</label>
                                    <input type="file" name="youtube_icon"  id="youtube_icon"
                                        class="form-control image_upload" data-preview="image-preview-youtube">

                                        <img id="image-preview-youtube" style="width:100px; height:90px;" class="img-responsive mb-2 @if($contest->youtube_icon =='')  {{'d-none'}} @endif"  data-image="{{$contest->youtube_icon }}" src="{{$contest->youtube_icon }}"
                                         >

                                </div>
                                 <div class=" col-md-6 form-group">
                                    <label for="t-text">Website</label>
                                    <input type="url" name="website_link"  id="website_link" value="{{ $contest->website_link }}"
                                        class="form-control" placeholder="Enter Website Link">
                                </div>
                                <div class=" col-md-6 form-group">
                                    <label for="t-text">Website Icon</label>
                                    <input type="file" name="website_icon"  id="website_icon"
                                        class="form-control image_upload" data-preview="image-preview-website">

                                <img id="image-preview-website" style="width:100px; height:90px;" class="img-responsive mb-2 @if($contest->website_icon =='')  {{'d-none'}} @endif"  data-image="{{$contest->website_icon }}" src="{{$contest->website_icon }}"
                                         >


                                </div>

                            <div class="col-md-12 form-group">
                                <label>address</label>

                              <input type="text" data-parsley-required="true" class="form-control" name="txt_location"  id="txt_location"  placeholder="Address of your business" value="@if($contest!=null){{$contest->location}}@endif"/>
                                <div id="locationMap" class="drag-map" style="height: 300px;"></div>
                                <input type="hidden" id="latitude" name="latitude" value="@if($contest!=null){{$contest->latitude}}@endif">
                                <input type="hidden" id="longitude" name="longitude" value="@if($contest!=null){{$contest->longitude}}@endif">
                          </div>



                            <div class="col-sm-12">
                                <input type="hidden" name="total_rounds" id="total_rounds" value="@if(isset($contest->id)){{$contest_rounds->count()}}@else{{'1'}}@endif">
                                <div class="d-flex align-itens-center mb-4" style="gap:10px">
                                    <button type="button" class="btn btn-danger add-row">Add Contest Rounds <span class="rounds"></span></button>
                                    <button type="button" class="btn btn-warning delete-row">Delete Rounds</button>
                                </div>
            <table class="table table-responso table-bordered" width="100%" id="rounds-tbl">
        <thead>
            <tr>
                <th>Select</th>
                <th>Ads</th>
            </tr>
        </thead>
        <tbody>
            @if(!empty($contest_rounds))

            @foreach($contest_rounds as $key =>$row)
            <tr>
                <td><input type="hidden" name="crounds[]" value="1">@if($key==0)-@else<input type="checkbox" name="record"> @endif</td>
                <td><select name="cfile_type[]" class="form-control cfile_type">
                    <option value="">Select</option>
                    <option value="image" @if($row->file_type=='image') selected @endif>Image</option>
                    <option value="link" @if($row->file_type=='link') selected @endif>Link</option>
                    <option value="video" @if($row->file_type=='video') selected @endif>Video</option>
                    </select></td>

                <td>
                    <input type="file" name="file_name[]" class="file_name @if($row->file_type=='link') {{'d-none'}} @endif" data-parsley-filemaxsize="Upload|5">

                    @if($row->file_type=='image' || $row->file_type=='video' ) <a href="{{get_uploaded_image_url($row->file_name,'contest_image_upload_dir','placeholder.png')}}" target="_blank">View</a> @endif
                    <input type="url" name="ads[]" id="ads" value="{{$row->ads}}" class="form-control ads_link @if($row->file_type!='link' ) {{'d-none'}} @endif @if($row->file_type !='link') d-none @endif" placeholder="Enter Ads Link" >
                    <input type="hidden" name="ids[]" value="{{$row->id}}">
                </td>
            </tr>
            @endforeach
            @else
             <tr>
                <td>-<input type="hidden" name="crounds[]" value="1"></td>
                <td>
                    <select name="cfile_type[]" class="form-control cfile_type">
                    <option value="">Select</option>
                    <option value="image">Image</option>
                    <option value="link">Link</option>
                    <option value="video">Video</option>
                    </select>
                </td>
                <td>
                    <input type="file" name="file_name[]" class="file_name" data-parsley-filemaxsize="Upload|5">
                    <input type="url" name="ads[]" id="ads" value="" class="form-control ads_link d-none" placeholder="Enter Ads Link" >
                    <input type="hidden" name="ids[]" value="0">
                </td>

            </tr>
            @endif
        </tbody>
    </table>
    </div>
                            </div>
                            <div class="form-group row">
                                <img src="{{asset('admin-assets/assets/img/loading_1.gif')}}" id="loading_img" style="display:none">
                                <div class="col-md-12 col-sm-12">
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
    <script src="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.js') }}"></script>
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <script src="https://cdn.jsdelivr.net/timepicker.js/latest/timepicker.min.js"></script>
    <script
        src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAyW33QtbRMkT_-tjb5Ff3_Y2-B-aq98u8&libraries=places">
    </script>

    <script src="{{ asset('') }}front_end/parsley/parsley.min.js"></script>
     <script src="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.js"
        integrity="sha512-K/oyQtMXpxI4+K0W7H25UopjM8pzq0yrVdFdG21Fh5dBe91I40pDd9A4lzNlHPHBIP2cwZuoxaUSX0GJSObvGA=="
        crossorigin="anonymous" referrerpolicy="no-referrer"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/parsley.js/2.3.4/parsley.min.js"></script>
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

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });





          $(".ad-form").submit(function(e) {
            $('.invalid-feedback').remove();
            $('#loading_img').show();
            $('.err').remove();
            e.preventDefault();

                     //var FormAttr = $('.form-validate').serializeArray();
                     var form = $('.ad-form')[0];
                     var FormAttr = new FormData(form);
                     $.ajax({
                    type: 'POST',
                    enctype: 'multipart/form-data',
                    processData: false,
                    contentType: false,
                    cache: false,
                    url: "{{route('admin.contest.save')}}",
                    data:FormAttr,
                    success: function(response) {
                         $('#loading_img').hide();
                        if (response.success) {
                            toastr["success"](response.message);
                            setTimeout(function() {
                                window.location.href = "{{ route('admin.contest') }}";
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


    });


      @if(!empty($contest_rounds))
        var round={{$contest_rounds->count()}}
         $('.rounds').html('('+round+')');
        @else
         var round=1;
        @endif
        $(".add-row").click(function(){
            round++;
            var total_rounds = $('#total_rounds').val();

            if(total_rounds < 10) {
                total_rounds++;
            $('#total_rounds').val(total_rounds);
            var markup = '<tr><td><input type="checkbox" name="record"></td><td><input type="hidden" name="crounds[]" value="1">'+
                    '<select name="cfile_type[]" class="form-control cfile_type">'+
                    '<option value="">Select</option>'+
                    '<option value="image">Image</option>'+
                    '<option value="link">Link</option>'+
                    '<option value="video">Video</option>'+
                    '</select>'+
                '</td>'+
                '<td>'+
                    '<input type="file" name="file_name[]" class="file_name" data-parsley-filemaxsize="Upload|5">'+
                    '<input type="url" name="ads[]" id="ads" value="" class="form-control ads_link d-none" placeholder="Enter Ads Link"> <input type="hidden" name="ids[]" value="0">'+
                '</td></tr>';
            $("#rounds-tbl").append(markup);
             $('.rounds').html('('+total_rounds+')');
         } else {
            toastr["error"]('Maximum 10 rounds allowed');
         }
        });
        $(".delete-row").click(function(){

            $("table tbody").find('input[name="record"]').each(function(){


                if($(this).is(":checked")){
                    var total_rounds = $('#total_rounds').val();
                    total_rounds--;
                    $('#total_rounds').val(total_rounds);
                    $('.rounds').html('('+total_rounds+')');
                     round--;
                    $(this).parents("tr").remove();
                }
            });

        });
     var timepicker = new TimePicker('start_time', {
  lang: 'en',
  theme: 'dark'
});
timepicker.on('change', function(evt) {

  var value = (evt.hour || '00') + ':' + (evt.minute || '00');
  evt.element.value = value;

});

 var currentLat = {{ $contest->latitude ? $contest->latitude : 25.204819}};
var currentLong = {{ $contest->longitude ? $contest->longitude : 55.270931 }};
$("#location").val(currentLat+","+currentLong);

currentlocation = {
    "lat": currentLat,
    "lng": currentLong,
};

 initMap();
initAutocomplete();
function initMap() {
map2 = new google.maps.Map(document.getElementById('locationMap'), {
    center: {
        lat: currentlocation.lat,
        lng: currentlocation.lng
    },
    zoom: 14,
    gestureHandling: 'greedy',
    mapTypeControl: false,
    mapTypeControlOptions: {
        style: google.maps.MapTypeControlStyle.DROPDOWN_MENU
    },
    streetViewControlOptions: {
        position: google.maps.ControlPosition.LEFT_BOTTOM
    },
});

geocoder = new google.maps.Geocoder();

// geocoder2 = new google.maps.Geocoder;
usermarker = new google.maps.Marker({
    position: {
        lat: currentlocation.lat,
        lng: currentlocation.lng
    },
    map: map2,
    draggable: true,

    animation: google.maps.Animation.BOUNCE
});


//map click
google.maps.event.addListener(map2, 'click', function(event) {
    updatepostition(event.latLng, "movemarker");
    //drag end event
    usermarker.addListener('dragend', function(event) {
        // alert();
        updatepostition(event.latLng, "movemarker");

    });
});

//drag end event
usermarker.addListener('dragend', function(event) {
    // alert();
    updatepostition(event.latLng);

});
}
function initAutocomplete() {
// Create the search box and link it to the UI element.

var input = document.getElementById('txt_location');

var autocomplete = new google.maps.places.Autocomplete(input);

autocomplete.setComponentRestrictions({'country': ['ae']});

autocomplete.addListener('place_changed', function() {
    var place = autocomplete.getPlace();
    document.getElementById('txt_location').innerHTML = place.formatted_address;
    document.getElementById('latitude').innerHTML = place.geometry.location.lat();
    document.getElementById('longitude').innerHTML = place.geometry.location.lng();
    updatepostition(place.geometry.location);
});

var input2 = document.getElementById('txt_location');
// var searchBox2 = new google.maps.places.SearchBox(input2);
//
// map2.addListener('bounds_changed', function() {
//     searchBox2.setBounds(map2.getBounds());
// });
//
// searchBox2.addListener('places_changed', function() {
//     var places2 = searchBox2.getPlaces();
//
//     if (places2.length == 0) {
//         return;
//     }
//     $('#txt_location').val(input2.value)
//
//     var bounds2 = new google.maps.LatLngBounds();
//     places2.forEach(function(place) {
//         if (!place.geometry) {
//             console.log("Returned place contains no geometry");
//             return;
//         }
//
//         updatepostition(place.geometry.location);
//
//         if (place.geometry.viewport) {
//             // Only geocodes have viewport.
//             bounds2.union(place.geometry.viewport);
//         } else {
//             bounds2.extend(place.geometry.location);
//         }
//     });
//     map2.fitBounds(bounds2);
// });
}
updatepostition = function(position, movemarker) {
console.log(position);
geocodePosition(position);
usermarker.setPosition(position);
map2.panTo(position);
map2.setZoom(15);
let createLatLong = position.lat()+","+position.lng();
$('#latitude').val(position.lat());
$('#longitude').val(position.lng());
// console.log("Address Lat/long="+createLatLong);
$("#txt_location").val(createLatLong);
}
function geocodePosition(pos) {
geocoder.geocode({
    latLng: pos
}, function(responses) {
    if (responses && responses.length > 0) {
        usermarker.formatted_address = responses[0].formatted_address;
    } else {
        usermarker.formatted_address = 'Cannot determine address at this location.';
    }
    $('#txt_location').val(usermarker.formatted_address);
});
}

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


    $(document).on('change','.cfile_type',function(){
        var vl = $(this).val();
        if(vl == 'link') {
            $(this).parents('tr').find('.file_name').addClass('d-none');
            $(this).parents('tr').find('.ads_link ').removeClass('d-none');
        } else {
            $(this).parents('tr').find('.file_name').removeClass('d-none');
            $(this).parents('tr').find('.ads_link ').addClass('d-none');
        }
    });

    $(document).on('change','.file_name',function(){
        var $input = $(this);
        $('.err').remove();
        var tp = $(this).parents('tr').find('.cfile_type').val();
            /* collect list of files choosen */
            var files = $input[0].files;

            var filename = files[0].name;

            /* getting file extenstion eg- .jpg,.png, etc */
            var extension = filename.substr(filename.lastIndexOf("."));

            if(tp == 'video') {
                var allowedExtensionsRegx = /(\.mp4|\.mp3|\.mov|\.html)$/i;
            } else if(tp == 'image') {
                var allowedExtensionsRegx = /(\.jpg|\.jpeg|\.png|\.gif)$/i;
            }
            /* define allowed file types */

            /* testing extension with regular expression */
            var isAllowed = allowedExtensionsRegx.test(extension);

            if(isAllowed){


            }else{

                $(this).parents('td').append('<span class="err" style="color:red">Invalid File Type</span>');
                return false;
            }
    })
    $(".basicdate").flatpickr({
        enableTime: false,
        dateFormat: "d-m-Y",
        minDate: "today",
    });

    $('.file_name').on('change', function() {

            const size =
               (this.files[0].size / 1024 / 1024).toFixed(2);

            if (size > 4 || size < 2) {
               // alert("File must be between the size of 2-4 MB");
            } else {

            }
        });
    </script>
@endsection
