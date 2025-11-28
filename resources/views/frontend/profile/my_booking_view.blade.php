@extends('frontend.layouts.app') 
@section('content')

<!-- <style>


</style> -->

 <!-- START SECTION DASHBOARD -->
        <section class="user-page section-padding">
            <div class="container-fluid">
                <div class="row">
                    
                    @include('frontend.partials.user_side_bar')
                    <div class="col-lg-9 col-md-12 col-xs-12 pl-0 user-dash2">
                       @include('frontend.partials.user_mobile_side_bar')
                          <div class="my-properties">
                            <div class="widget-boxed-header">
                                <h4> My Bookings </h4>
                            </div>

                            <div class="row">
                                <div class="col-lg-12 col-md-12 blog-pots">
                                <div class="booking-id-date">
                                <div class="row">
                                            <div class="col-lg-6 col-md-6">
                                                <h4> Booking Status </h4> 
                                                <h3 class="booking-confirm mb-4"> {{ ucfirst($booking->status)}} </h3>
                                            </div>
                                        </div>
                                    <div class="row">
                                            <div class="col-lg-6 col-md-6">
                                                <h2> Booking Id </h2> 
                                                <h3> {{ $booking->booking_code}} </h3>
                                            </div>
                                            <div class="col-lg-6 col-md-6">
                                                <!-- <h2> Booking Id </h2>  -->
                                                <h3 class="booking-date"> 
                                                    {{ date('d',strtotime($booking->booking_start_date)) }} {{ date('M',strtotime($booking->booking_start_date)) }} - 
                                                    {{ date('d',strtotime($booking->booking_end_date)) }}
                                                    {{ date('M',strtotime($booking->booking_end_date)) }} 
                                                    {{ date('Y',strtotime($booking->booking_end_date)) }}

                                                    ({{$booking->booking_days > 0 ? $booking->booking_days : 0 }}/{{$booking->booking_days > 1 ? 'Days' : 'Day'}})
                                                </h3>
                                              
                                            </div>
                                        </div>
                                       
                                       
                                    </div>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <section class="my-booking ">
                                                <div class="listing-details pro-wrapper">
                                                    <div class="detail-wrapper-body">
                                                        <div class="listing-title-bar">
                                                            <h5>{{$booking->property ? $booking->property->property_name : ''}}</h5>
                                                            <div class="mt-0">
                                                                <a href="#listing-location" class="listing-address">
                                                                    <i class="fa fa-map-marker pr-2 ti-location-pin mrg-r-5"></i>{{$booking->property ? $booking->property->property_location : ''}}
                                                                </a>
                                                                <br>

                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                 <!-- Star Description -->
                                                    <div class="blog-info details mb-30">
                                                        <h5>Description</h5>
                                                        <p>{!!  $booking->property->property_desc !!}</p>
                                                    </div>
                                            </section>
                                           
                                        </div>
                                    </div>
                                    <!-- Star Property Details -->
                                    <div class="my-bookin-property-details single homes-content details mb-30">
                                        <!-- title -->
                                        <h5 class="mb-4">Gust Details</h5>

                                        <div class="row">
                                            <div class="col-md-4 col-lg-4">
                                                <ul class="gust-details property-details-my-booking clearfix">
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Booking Days</span>
                                                        <span class="det">{{$booking->booking_days}}</span>
                                                    </li>
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Check In</span>
                                                        <span class="det">{{ date('d-m-Y ',strtotime($booking->booking_start_date)) }}</span>
                                                    </li>
                                                    <li>
                                                        <span class="font-weight-bold mr-1"> Check Out </span>
                                                        <span class="det"> {{ date('d-m-Y ',strtotime($booking->booking_end_date)) }} </span>
                                                    </li>
                                                    
                                                </ul>
                                            </div>

                                            <div class="col-md-4 col-lg-4">
                                                <ul class="gust-details property-details-my-booking clearfix">
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Guest/s</span>
                                                        <span class="det">{{$booking->guest_number}}</span>
                                                    </li>
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Phone Number</span>
                                                        <span class="det">{{$booking->user->phone_number}}</span>
                                                    </li>
                                                </ul>
                                            </div>

                                            <div class="col-md-4 col-lg-4">
                                                <ul class="gust-details property-details-my-booking clearfix">
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Room/s</span>
                                                        <span class="det">{{$booking->rooms}}</span>
                                                    </li>
                                                    
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Email Address</span>
                                                        <span class="det">{{$booking->user->email}}</span>
                                                    </li>
                                                </ul>
                                            </div>

                                        </div>
                                    </div>
                                      


                                    <!-- Star Property Details -->
                                    <div class="my-bookin-property-details single homes-content details mb-30">
                                        <!-- title -->
                                        
                                        @if($booking->property->property_amenities)
                                        <!-- title -->
                                        <h5 class="mt-5">Amenities</h5>
                                        <!-- cars List -->
                                        <ul class="property-details-my-booking clearfix">
                                            @php
                                            $amenity_arr=explode(',',$booking->property->property_amenities);

                                            $amenity_arr = array_filter($amenity_arr, function($v){
                                                  return trim($v);
                                                });

                                            $amenities = \App\Models\Amenity::whereIn('amenities_id',$amenity_arr)->where('status',1)->get();
                                            @endphp
                                            @foreach ($amenities as $row)
                                                <li>
                                                    <i class="fa fa-check-square" aria-hidden="true"></i>
                                                    <span>{{ $row->amenities_name }}</span>
                                                </li>
                                            @endforeach
                                        </ul>
                                        @endif
                                    </div>
                                      
                                     <!-- Star Property Details -->
                                     <div class="my-bookin-property-details single homes-content details mb-30">
                                        <!-- title -->
                                        <h5 class="mb-4">Payment Details</h5>
                                        <ul class="payment-details property-details-my-booking clearfix">
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Room charges for ({{$booking->guest_number}} X
                                                {{$booking->rooms}})</span>
                                                <span class="pay-amount det">{{ $booking->booking_price}} AED</span>
                                            </li>
                                            <!-- <li>
                                                <span class="pay-title font-weight-bold mr-1">Discounts</span>
                                                <span class="pay-amount det">- 1353 AED </span>
                                            </li> -->
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Total booking amount</span>
                                                <span class="pay-amount det">{{ $booking->booking_price}} AED</span>
                                            </li>
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Paid Amount</span>
                                                <span class="pay-amount det">{{ $booking->booking_price}} AED</span>
                                            </li>
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Payment Method</span>
                                                <span class="pay-amount det">Cash</span>
                                            </li>
                                        </ul>
                                       
                                    </div>
                                    
                                    <!-- <div class="property-location map">
                                        <h5>Location</h5>
                                        <div class="divider-fade"></div>
                                        <div id="map-contact" class="contact-map"></div>
                                    </div> -->
                                </div>
                            </div>
                        </div>
                        @include('frontend.partials.user_footer')
                    </div>
                </div>
            </div>
        </section>
        <!-- END SECTION DASHBOARD -->

@endsection 

@section('script')
<!-- <script
src="https://maps.googleapis.com/maps/api/js?key=AIzaSyB8QkOt74HuPCD8N6m1OfwSzyb0NWnjorg&callback=initMap&libraries=&v=weekly"
async></script>
<script>
    function initMap() {
        map = new google.maps.Map(document.getElementById('map-contact'), {
            center: {
                lat: {{ $booking->property->latitude }},
                lng: {{ $booking->property->longitude }}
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
                lat: {{ $booking->property->latitude }},
                lng: {{ $booking->property->longitude }}
            },
            map: map,
            draggable: true,

            animation: google.maps.Animation.BOUNCE
        });

    }
       
</script> -->
@endsection