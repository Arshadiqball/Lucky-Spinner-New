@extends('frontend.layouts.app')
@section('content')

<section class="headings">
    <div class="text-heading text-center">
        <div class="container">
            <h1>  Checkout</h1>
            <h2><a href="{{route('home')}}">Home </a></h2>
        </div>
    </div>
</section>
<!-- START SECTION TESTIMONIALS -->
<section class="checkout-page-sec blog">
    <div class="container">
        <div class="row">
            <div class="col-lg-8 col-md-12 blog-pots">
                <div class="row">
                    <div class="col-md-12">
                        <section class="headings-2 pt-0 pb-0">
                            <div class="listing-details pro-wrapper">
                                <div class="detail-wrapper-body">
                                    <div class="listing-left-cntnt">
                                    <div class="listing-title-bar">
                                        <h3>{{ $property->property_name }}</h3>
                                        <div class="mt-0">
                                            <a href="#listing-location" class="listing-address">
                                                <i class="fa fa-map-marker pr-2 ti-location-pin mrg-r-5"></i>{{ $property->property_location }}
                                            </a>

                                        </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="single detail-wrapper mr-2">
                                    <div class="detail-wrapper-body">
                                        <div class="listing-title-bar">

                                            <div class="mt-1">

                                                <a href="#listing-location" class="listing-address">

                                                </a>
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-12 col-md-12">
                                                    <h4>{{ amount_currency($property->property_price-$property->offer_price) }} /Day
                                                    </h4> 
                                                    @if($property->discount_percentage>0) 
                                                    <span class="seprator"></span>
                                                    <h4 class="off">{{ round($property->discount_percentage) }} % OFF</h4>
                                                    @endif
                                                </div>
                                                @if($property->discount_percentage>0) 
                                                <div class="col-lg-12 col-md-12">
                                                    <strike></strike><h5><strike>{{ amount_currency($property->property_price)}} /Day</strike></h5>                                                      
                                                </div>
                                                @endif
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>
                        <!-- Star Description -->
                        <div class="blog-info details mb-30">
                            <h5 class="mb-4">Description</h5>
                            <p><span style="color: #666666; font-family: Lato, sans-serif; font-size: 15px;"> {!! $property->property_desc !!}</span></p>

                        </div>
                        <!-- End Description -->
                    </div>
                </div>
                <!-- Star Property Details -->
                <div class="single homes-content details mb-30">
                    <!-- title -->
                    <h5 class="mb-4">Property Details</h5>
                    <ul class="homes-list clearfix">
                        <li>
                            <span class="font-weight-bold mr-1">Property ID:</span>
                            <span class="det">{{ $property->property_id }}</span>
                        </li>
                        <li>
                            <span class="font-weight-bold mr-1">Property Type:</span>
                            <span class="det">{{ $property->property_type }}</span>
                        </li>
                        <li>
                            <span class="font-weight-bold mr-1">Property status:</span>
                            <span class="det">{{ $property->property_status == 1 ? 'For Sale' : 'For Rent' }}</span>
                        </li>
                        <li>
                            <span class="font-weight-bold mr-1">Bed rooms:</span>
                            <span class="det">{{ $property->property_bedroom }}</span>
                        </li>
                        <li>
                            <span class="font-weight-bold mr-1">Bath:</span>
                            <span class="det">{{ $property->property_bathroom }}</span>
                        </li>
                        <li>
                            <span class="font-weight-bold mr-1">Listing On:</span>
                            <span class="det">{{ dateformat($property->property_created_date)  }}</span>
                        </li>
                        <li style="width:auto;">
                            <span class="font-weight-bold mr-1">Property Price:</span>
                            <span class="det">{{ amount_currency($property->property_price-$property->offer_price) }} /Day
                                
                        </li>
                       
                       
                    </ul>
                </div>
               <div class="payment-form-wrapper">
                      <div class="container">

                        <form method="POST" action="{{ route('confirm') }}">
                            @csrf
                            <input type="hidden" name="property_id" value="{{ $property->property_id }}" />
                            <input type="hidden" name="check_in" value="{{ $check_in }}" />
                            <input type="hidden" name="check_out" value="{{ $check_out }}" />
                            <input type="hidden" name="room" value="{{ $room }}" />
                            <input type="hidden" name="guest" value="{{ $guest }}" />
                            <div class="form-grouph submit-design">
                            <input type="submit" value="Confirm" class="btn">
                            </div>
                            </form>
                        
                      </div>
                </div>
            </div>
            <aside class="col-lg-4 col-md-12 car">
                <div class="single widget checkout-sidebar">
                    <!-- Start: Schedule a Tour -->
                    <div class="schedule widget-boxed mt-30">
                        <div class="widget-boxed-header">
                            <h4><i class="fa fa-calendar pr-3 padd-r-10"></i>Booking Details</h4>
                        </div>
                        
                        <div class="widget-boxed-body">
                            <div class="checkin-checkout-details">
                                <p>Check-In Date: <strong>{{ $check_in }}</strong></p>
                                <p>Check-Out Date: <strong>{{ $check_out }}</strong></p>
                                <p>No of Days: <strong>{{ $days }}</strong></p>
                                <p>Guests: <strong>{{ $guest }}</strong></p>
                                <p>Rooms: <strong>{{ $room }}</strong></p>
                                <p>Total: <strong>{{ amount_currency($days*($property->property_price-$property->offer_price)) }}</strong></p>
                            </div>
                        </div>
                    </div>
                    <div class="schedule widget-boxed mt-30">
                        <div class="widget-boxed-header">
                            <h4><i class="fas fa-home"></i> Amenities</h4>
                        </div>
                        
                        <div class="widget-boxed-body">
                            <ul class="homes-list clearfix">
                                @php
                                $amenity_arr=explode(',',$property->property_amenities);
                                $amenity_arr=array_values(array_unique($amenity_arr));
                                $amenities = App\Models\Amenity::whereIn('amenities_id',$amenity_arr)->get()->toArray();
                               
                              @endphp
                                @foreach ($amenities as $row)
                                <li>
                                    <i class="fa fa-check-square" aria-hidden="true"></i>
                                    <span>{{ $row['amenities_name'] }}</span>
                                </li>
                                
                            @endforeach
                              
                                                         
                            </ul>
                        </div>
                    </div>
                    <!-- End: Schedule a Tour -->
                </div>
            </aside>
        </div>
    </div>
</section>

@endsection 


@section('script')
<script>
    $(".dropdown-filter").on("click", function () {
        $(".explore__form-checkbox-list").toggleClass("filter-block");
    });
</script>
@endsection