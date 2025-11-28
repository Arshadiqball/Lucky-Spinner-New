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
                    <form method="post" action="{{route('admin.company.save')}}" id="admin-form" enctype="multipart/form-data" data-parsley-validate="true">
                        <input type="hidden" name="id" value="@if($company!=null){{ $company->id }}@endif">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>Company name *</label>
                                <input type="text" name="company_name" class="form-control jqv-input" data-parsley-required="true" data-parsley-required-message="Enter Company Name"
                                    value="@if($company!=null){{$company->company_name}}@endif" >
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Email *</label>
                                <input type="text" name="email" data-parsley-type="email" data-parsley-required="true" data-parsley-required-message="Enter Email" class="form-control jqv-input" data-parsley-required-message="Enter Category Name"
                                    value="@if($company!=null){{$company->email}}@endif">
                            </div>
                            <div class="col-md-2 form-group">
                                <label>Dial Code</label>
                                 <select class="custom-select" name="dialcode" data-parsley-required="true" data-parsley-required-message="Select Dial code" id="dial_code" data-parsley-required="ṭrue">
                                        <option value="">Select</option>
                                        @foreach ($country as $row)
                                            <option value="{{ $row->country_dial_code	 }}"
                                                @if($company!=null){{ $company->dialcode == $row->country_dial_code	 ? 'selected' : '' }}@endif>
                                                {{ $row->country_dial_code	 }}</option>
                                        @endforeach
                                    </select>
                                
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Mobile Number  *</label>
                                <input type="number" name="mobile" data-parsley-minlength="8" data-parsley-maxlength="12" class="form-control jqv-input" data-parsley-required="true" data-parsley-required-message="Enter Mobile Number"
                                    value="@if($company!=null){{$company->mobile}}@endif" >
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Telephone </label>
                                <input type="number" name="telephone" data-parsley-minlength="8" data-parsley-maxlength="12" class="form-control jqv-input" data-parsley-required="true" data-parsley-required-message="Enter Telephone"
                                    value="@if($company!=null){{$company->telephone}}@endif" >
                            </div>
                             <div class="col-md-6 form-group">
                                <label>Website  *</label>
                                <input type="text" data-parsley-type="url" name="website" class="form-control" data-parsley-required="true" data-parsley-required-message="Enter Website"
                                    value="@if($company!=null){{$company->website}}@endif" >
                            </div>
                             <div class="col-md-12 form-group">
                                <label>Address</label>
                                
                            
                            <input type="text" required class="form-control" name="location"  id="txt_location"  placeholder="Address of your business" value="@if($company!=null){{$company->location}}@endif"/>
                                <div id="locationMap" class="drag-map" style="height: 300px;"></div>
                                <input type="hidden" id="latitude" name="latitude" value="@if($company!=null){{$company->latitude}}@endif">
                                <input type="hidden" id="longitude" name="longitude" value="@if($company!=null){{$company->longitude}}@endif">
                            
                            </div>
                            
                            
                            <div class="col-md-6 form-group">
                                <label>Logo</label>
                                <input type="file"  name="logo" preview="image-preview"  class="form-control jqv-input imgupload"
                                 
                                     >
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Country</label>
                                 <select class="custom-select " name="country_id" id="country_id" data-parsley-required="true" data-parsley-required-message="Select Country" >
                                        <option value="">Choose a Country</option>
                                        @foreach ($country as $row)
                                            <option value="{{ $row->country_id }}"
                                                @if($company!=null){{ $company->country_id == $row->country_id ? 'selected' : '' }}@endif>
                                                {{ $row->country_name }}</option>
                                        @endforeach
                                    </select>
                                
                            </div>
                            <div class="col-md-6 form-group">
                                <img src="@if($company!=null){{$company->logo}}@endif" class="image-preview" width="100" height="100">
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
<script
        src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAyW33QtbRMkT_-tjb5Ff3_Y2-B-aq98u8&libraries=places">
    </script>
<script>
 $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });
   $('#country_id').change(function() {
            var html = [];
            var country_id = $(this).children("option:selected").val();
            var url = "{{ route('admin.cars.getCities') }}";
            if (country_id != '') {
                $.ajax({
                    type: "POST",
                    url: url,
                    data: {
                        country_id: country_id
                    },
                    dataType: "json",
                    success: function(responce) {
                        var html = '<option value="">Choose City...</option>';
                        if (responce.status == 1) {
                            var data = responce.data;
                            for (var i = 0; i < data.length; i++) {
                                html += '<option value="' + data[i]['id'] + '">' + data[i][
                                    'city_name_en'
                                ] + '</option>';
                            }
                        }
                        $('#city_id').html(html);
                    },
                    error: function(error) {
                        console.log(error);
                    }
                });
            }
        });

   $('body').off('submit', '#admin-form');
        $('body').on('submit', '#admin-form', function(e) {
            e.preventDefault();
            var $form = $(this);
            var formData = new FormData(this);

            
            $form.find('button[type="submit"]')
                .text('Saving')
                .attr('disabled', true);

            

            $.ajax({
                type: "POST",
                enctype: 'multipart/form-data',
                url: $form.attr('action'),
                data: formData,
                processData: false,
                contentType: false,
                cache: false,
                timeout: 600000,
                dataType: 'json',
                success: function(res) {
                    

                    if (res['status'] == 0) {
                        if (typeof res['errors'] !== 'undefined') {
                            var error_def = $.Deferred();
                            var error_index = 0;
                            jQuery.each(res['errors'], function(e_field, e_message) {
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
                                var error = $form.find('.is-invalid').eq(0);
                                $('html, body').animate({
                                    scrollTop: (error.offset().top - 100),
                                }, 500);
                            });
                        } else {
                            
                        }
                    } else {
                        toastr["success"](res['message']);
                        setTimeout(function(){
                            window.location.href = "{{url('/admin/company')}}";
                        },1500);
                       
                    }

                    $form.find('button[type="submit"]')
                        .text('Save')
                        .attr('disabled', false);
                },
                error: function(e) {
                    
                    $form.find('button[type="submit"]')
                        .text('Save')
                        .attr('disabled', false);
                    
                }
            });
        });
  var currentLat = {{ isset($company->latitude) ? $company->latitude : 25.204819}};
var currentLong = {{ isset($company->longitude) ? $company->longitude : 55.270931 }};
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
</script>

@endsection