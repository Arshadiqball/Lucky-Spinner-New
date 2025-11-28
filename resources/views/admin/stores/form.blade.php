
@extends('admin.layouts.master')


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
                <div class="widget-content widget-content-area" style="height: inherit">
                    <form method="post" action="{{route('admin.stores.save')}}" id="admin-form" enctype="multipart/form-data">
                        @csrf
                        <input type="hidden" name="id" id="id" value="{{ $store->id }}" >
                        <div class="form-group row">
                            <div class="col-md-6 col-sm-6">
                                <label for="t-text">Title En</label>                                            
                                <input type="text" name="title_en" id="title_en" value="{{ $store->title_en }}" class="form-control" placeholder="Enter title en" required>
                            </div>
                            <div class="col-md-6 col-sm-6">
                                <label for="t-text">Title Ar</label>                                            
                                <input type="text" name="title_ar" id="title_ar" value="{{ $store->title_ar }}" class="form-control" placeholder="Enter title en">
                            </div>
                            <div class="col-md-6 col-sm-6">
                                <label for="t-text">Email</label>                                            
                                <input type="email" name="email" id="email" value="{{ $store->email }}" class="form-control" placeholder="Enter email" required>
                            </div>
                            <div class="col-md-6 col-sm-6">
                                <label for="t-text">Mobile</label>                                            
                                <input type="text" name="phone" id="phone" value="{{ $store->phone }}" class="form-control" placeholder="12345678" required>
                            </div>
                        </div>
                        <div class="form-group row">
                            <div class="col-md-6">
                                <label class="t-text">Upload Banner Image @if ($store->banner_image != '') <a target="blank" href="{{ $store->banner_image }}"><i class="flaticon-eye"></i></a> @endif</label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input jqv-input" name="banner_image"
                                        data-role="file-image" data-width="320" data-height="200" data-preview="image-preview" 
                                        <?= $store->id == '' ? 'data-jqv-required="true"' : '' ?> name="image" id="product-image" accept=".jpg, .jpeg, .png">
                                    <label class="custom-file-label" for="customFile">Choose file</label>
                                </div>
                            </div>
                            <div  class="col-md-6" >
                                @if ($store->banner_image)
                                    <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $store->banner_image }}" src="{{public_url()}}{{ $store->banner_image }}">
                                @endif
                            </div>

                            <div class="col-md-6 form-group">
                                <label class="t-text">Upload Icon Image @if ($store->image_icon != '') <a target="blank" href="{{ $store->image_icon }}"><i class="flaticon-eye"></i></a> @endif</label>
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input jqv-input" name="image_icon"
                                        data-role="file-image" data-width="320" data-height="200" data-preview="image-preview" 
                                        <?= $store->id == '' ? 'data-jqv-required="true"' : '' ?> name="image" id="product-image" accept=".jpg, .jpeg, .png">
                                    <label class="custom-file-label" for="customFile">Choose file</label>
                                </div>
                            </div>
                            <div  class="col-md-6" >
                                @if ($store->image_icon)
                                    <img id="image-preview" style="width:100px; height:90px;" class="img-responsive mb-2"  data-image="{{public_url()}}{{ $store->image_icon }}" src="{{public_url()}}{{ $store->image_icon }}">
                                @endif
                            </div>
                        </div>
                        <div class="form-group row">
                            <div class="col-md-6 col-sm-12">
                                <label class="control-label t-text">Enter the location</label>
                                <input type="text" name="address" id="" value="{{  $store->address }}" class="form-control autocomplete" placeholder="Store Address">
                                <input type="hidden" id="location" name="location">
                            </div>
                            <div class="col-md-6 col-sm-12"> 
                                <label for="t-text">Status</label>                                            
                                <select class="custom-select mb-4" name="status" id="status" required>
                                    <option value="1" {{ $store->status == 1 ? "selected" : ""}} >Active</option>
                                    <option value="0" {{ $store->status == 0 ? "selected" : ""}} >In Active</option>
                                </select>                            
                            </div>
                        </div>
                        <div class="form-group row">
                            <div class="col-md-6 col-sm-12">                                
                                <div id="map_canvas_branch" style="height: 200px;width:100%;"></div>
                            </div>
                            <div class="col-md-6 col-sm-12 row"> 
                                
                            </div>

                        </div>
                        <div class="form-group row">
                            <div class="col-md-6 col-sm-6">
                                <label for="t-text">About Store En</label>
                                <textarea id="about_store_en" name="about_store_en" class="form-control description">{{ $store->about_store_en  }}</textarea>
                            </div> 
                             <div class="col-md-6 col-sm-6">
                                <label for="t-text">About Store Ar</label>
                                <textarea id="about_store_ar" name="about_store_ar" class="form-control description">{{ $store->about_store_ar  }}</textarea>
                            </div>                            
                        </div>

                        <div class="form-group row">
                            <div class="col-md-12 col-sm-12">
                                <input type="submit"  class="mt-4 btn btn-button-7">
                                <!-- <a href="{{ route('admin.stores')}}" class="mt-4 btn btn-button-7">Back</a> -->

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
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
<script type="text/javascript" src="https://maps.googleapis.com/maps/api/js?key=AIzaSyB8QkOt74HuPCD8N6m1OfwSzyb0NWnjorg&v=weekly&libraries=places"></script>
<script>

    var map;
    var usermarker;
    var geocoder;
    var currentLat = <?php echo $store->latitude != null ? $store->latitude : 25.204819 ?>;
    var currentLong = <?php echo $store->longitude != null ? $store->longitude : 55.270931 ?>;
    $("#location").val(currentLat+","+currentLong);

    currentlocation = {
        "lat": currentLat,
        "lng": currentLong,
    };
    console.log(currentlocation)

    function initMap2() {
        console.log("init map 2")
        map2 = new google.maps.Map(document.getElementById('map_canvas_branch'), {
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
            updatepostition2(event.latLng, "movemarker");
            //drag end event
            usermarker.addListener('dragend', function(event) {
                // alert();
                updatepostition2(event.latLng, "movemarker");

            });
        });

        //drag end event
        usermarker.addListener('dragend', function(event) {
            // alert();
            updatepostition2(event.latLng);

        });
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
            console.log(usermarker.formatted_address);
            $('#branch_address').text(usermarker.formatted_address);
        });
    }


    updatepostition2 = function(position, movemarker) {
        console.log(position);
        geocodePosition(position);
        usermarker.setPosition(position);
        map2.panTo(position);
        map2.setZoom(15);
        let createLatLong = position.lat()+","+position.lng();
        console.log("Address Lat/long="+createLatLong);
        $("#location").val(createLatLong);
    }

    function initAutocomplete2() {
        // Create the search box and link it to the UI element.
        var input2 = document.getElementById('location');
        var searchBox2 = new google.maps.places.SearchBox(input2);

        map2.addListener('bounds_changed', function() {
            searchBox2.setBounds(map2.getBounds());
        });

        searchBox2.addListener('places_changed', function() {
            var places2 = searchBox2.getPlaces();

            if (places2.length == 0) {
                return;
            }
            $('#location').val(input2.value)

            var bounds2 = new google.maps.LatLngBounds();
            places2.forEach(function(place) {
                if (!place.geometry) {
                    console.log("Returned place contains no geometry");
                    return;
                }

                updatepostition2(place.geometry.location);

                if (place.geometry.viewport) {
                    // Only geocodes have viewport.
                    bounds2.union(place.geometry.viewport);
                } else {
                    bounds2.extend(place.geometry.location);
                }
            });
            map2.fitBounds(bounds2);
        });
    }

    initMap2();
    initAutocomplete2();


</script>

@endsection