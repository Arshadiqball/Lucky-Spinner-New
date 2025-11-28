@extends('frontend.layouts.app') 
@section('content')
        <section class="user-page section-padding">
            <div class="container-fluid">
                <div class="row">
                    
                    @include('frontend.partials.user_side_bar')
                    <div class="col-lg-9 col-md-12 col-xs-12 pl-0 user-dash2">
                       @include('frontend.partials.user_mobile_side_bar')
                          <div class="my-properties">
                            <div class="widget-boxed-header">
                                <h4> Job Request Details </h4>
                            </div>

                            <div class="row">
                                <div class="col-lg-12 col-md-12 blog-pots">
                                <div class="booking-id-date">
                                    <div class="row">
                                        <div class="col-lg-6 col-md-6">
                                            <h4> Job Status </h4> 
                                            <h3 class="booking-confirm mb-4"> {{ ucfirst($booking->status)}} </h3>
                                        </div>
                                    </div>
                                    <div class="row">
                                            <div class="col-lg-6 col-md-6">
                                                <h4> Job Id </h4> 
                                                <b> {{ $booking->booking_code}} </b>
                                            </div>
                                            <div class="col-lg-6 col-md-6">
                                                <h3 class="booking-date"> 
                                                    {{ date('d',strtotime($booking->booking_start_date)) }} {{ date('M',strtotime($booking->booking_start_date)) }} - 
                                                    {{ date('d',strtotime($booking->booking_end_date)) }}
                                                    {{ date('M',strtotime($booking->booking_end_date)) }} 
                                                    {{ date('Y',strtotime($booking->booking_end_date)) }}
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
                                                            <h5>Service Name</h5>
                                                            <div class="mt-0">
                                                                <a href="#listing-location" class="listing-address">
                                                                    {{$booking->service ? $booking->service->name_en : ''}}
                                                                </a>
                                                                <br>

                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                 <!-- Star Description -->
                                                    <div class="blog-info details mb-30">
                                                        <h5>Description</h5>
                                                        <p>{!!  $booking->service->desc_en !!}</p>
                                                    </div>
                                            </section>
                                           
                                        </div>
                                    </div>
                                    <!-- Star Property Details -->
                                    <div class="my-bookin-property-details single homes-content details mb-30">
                                        <!-- title -->
                                        <h5 class="mb-4">Address Details</h5>

                                        <div class="row">
                                            <div class="col-md-4 col-lg-4">
                                                <ul class="gust-details property-details-my-booking clearfix">
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Name</span>
                                                        <span class="det">{{$booking->user->name}}</span>
                                                    </li>
                                                   
                                                    <li>
                                                        <span class="font-weight-bold mr-1">Date</span>
                                                        <span class="det">{{ date('d-m-Y ',strtotime($booking->booking_start_date)) }}</span>
                                                    </li>
                                                    
                                                </ul>
                                            </div>

                                            <div class="col-md-4 col-lg-4">
                                                <ul class="gust-details property-details-my-booking clearfix">
                                                   <li>
                                                        <span class="font-weight-bold mr-1">Phone Number</span>
                                                        <span class="det">{{$booking->user->phone_number}}</span>
                                                    </li>
                                                   <li>
                                                        <span class="font-weight-bold mr-1">Location</span>
                                                        <span class="det">{{$booking->user->location}}</span>
                                                    </li>
                                                </ul>
                                            </div>

                                            <div class="col-md-4 col-lg-4">
                                                <ul class="gust-details property-details-my-booking clearfix">
                                                    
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
                                        <h5 class="mb-4">Payment Details</h5>
                                        <ul class="payment-details property-details-my-booking clearfix">
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Price</span>
                                                <span class="pay-amount det">{{ $booking->booking_price}} AED</span>
                                            </li>
                                            <!-- <li>
                                                <span class="pay-title font-weight-bold mr-1">Discounts</span>
                                                <span class="pay-amount det">- 1353 AED </span>
                                            </li> -->
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Total Amount</span>
                                                <span class="pay-amount det">{{ $booking->booking_price}} AED</span>
                                            </li>
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Paid Amount</span>
                                                <span class="pay-amount det">{{ $booking->booking_price}} AED</span>
                                            </li>
                                            <li>
                                                <span class="pay-title font-weight-bold mr-1">Payment Method</span>
                                                <span class="pay-amount det">{{ ucfirst($booking->payment_method) ? ucfirst($booking->payment_method) : 'Cash' }}</span>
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
@endsection