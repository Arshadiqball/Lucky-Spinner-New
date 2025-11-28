@extends('frontend.layouts.app') 
@section('content')

 <!-- START SECTION DASHBOARD -->
        <section class="user-page section-padding">
            <div class="container-fluid">
                <div class="row">
                    
                    @include('frontend.partials.user_side_bar')
                    <div class="col-lg-9 col-md-12 col-xs-12 pl-0 user-dash2">
                       @include('frontend.partials.user_mobile_side_bar')
                         
                          <div class="my-properties">
                            <div class="widget-boxed-header">
                                <h4>My Bookings</h4>
                            </div>
                            @if($booking_count > 0)
                            <table class="table-responsive">
                                <thead>
                                    <tr>
                                        <th class="pl-2">My Bookings</th>
                                        <th class="p-0"></th>
                                        <th>Date Added</th>
                                        <th>Amount</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach($bookings as $key => $booking)

                                    <tr>
                                        <td class="image myelist">
                                            @if($booking->property && $booking->property->images && $booking->property->images->where('file_tye','!=','mp4')->count() > 0 && $booking->property->images->where('file_tye','!=','mp4')->first()->property_image_name )
                                            <a href="{{route('my_bookings')}}"><img alt="my-properties-3" src="{{public_url()}}{{$booking->property->images->where('file_tye','!=','mp4')->first()->property_image_name}}" class="img-fluid"></a>
                                            @endif
                                        </td>
                                        <td>
                                            <div class="inner">
                                                <a href="{{route('my_bookings')}}"><h2>{{$booking->property ? $booking->property->property_name : ''}}</h2></a>
                                                <figure><i class="lni-map-marker"></i> {{$booking->property ? $booking->property->property_location : ''}}</figure>
                                                <div class="booked-date">
                                                    <h4 class="date">
                                                        {{ date('d',strtotime($booking->booking_start_date)) }} {{ date('M',strtotime($booking->booking_start_date)) }} -
                                                         {{ date('d',strtotime($booking->booking_end_date)) }}
                                                        {{ date('M',strtotime($booking->booking_end_date)) }} {{ date('Y',strtotime($booking->booking_end_date)) }}
                                         <span class="day">({{$booking->booking_days > 0 ? $booking->booking_days : 0 }}/{{$booking->booking_days > 1 ? 'Days' : 'Day'}})</span> </h4>
                                                </div>
                                            </div>
                                        </td>
                                        

                                        <td>{{ date('d-m-Y ',strtotime($booking->created_at)) }}</td>
                                        <td><b>AED {{ $booking->booking_price > 0 ? $booking->booking_price : 0.00}}</b></td>
                                        <td class="actions ui-elements">
                                            <div class="view-booking-btn ui-buttons">
                                                <a href="{{route('my_booking_view',$booking->id)}}" class="btn btn-primary">View</a>
                                                <!-- <a href="#"><i class="far fa-trash-alt"></i></a> -->
                                            </div>
                                        </td>
                                    </tr>
                                    @endforeach
                                    
                                </tbody>
                            </table>
                            @else
                            No record Found
                            @endif
                            <div class="pagination-container">
                                <nav>
                                    {!! $bookings->links('frontend.partials.user_pagination') !!}
                                </nav>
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