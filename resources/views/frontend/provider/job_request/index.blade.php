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
                                <h4>Job Requests</h4>
                            </div>
                            @if($booking_count > 0)
                            <table class="table-responsive">
                                <thead>
                                    <tr>
                                        <th class="pl-2">Job Requests</th>
                                        <th class="p-0"></th>
                                        <th>Date Added</th>
                                        <th>Amount</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach($bookings as $key => $booking)

                                    <tr>
                                        <td class="image myelist">
                                            @if($booking->service && $booking->service->images  )
                                            <a href="#"><img alt="my-properties-3" src="{{public_url()}}{{$booking->service->images}}" class="img-fluid"></a>
                                            @endif
                                        </td>
                                        <td>
                                            <div class="inner">
                                                <a href="#"><h2>{{$booking->service ? $booking->service->name_en : ''}}</h2></a>
                                                <figure><i class="lni-map-marker"></i> {{$booking->service ? $booking->service->property_location : ''}}</figure>
                                                <div class="booked-date">
                                                    <h4 class="date">
                                                        {{ date('d',strtotime($booking->booking_start_date)) }} {{ date('M',strtotime($booking->booking_start_date)) }} -
                                                         {{ date('d',strtotime($booking->booking_end_date)) }}
                                                        {{ date('M',strtotime($booking->booking_end_date)) }} {{ date('Y',strtotime($booking->booking_end_date)) }}
                                                </div>
                                            </div>
                                        </td>
                                        <td>{{ date('d-m-Y ',strtotime($booking->created_at)) }}</td>
                                        <td><b>AED {{ $booking->booking_price > 0 ? $booking->booking_price : 0.00}}</b></td>
                                        <td><h3 class="booking-confirm"> {{ ucfirst($booking->status)}} </h3></td>
                                        <td class="actions ui-elements">
                                            <div class="view-booking-btn ui-buttons">
                                                <a href="{{route('job_request_view',$booking->id)}}" class="btn btn-primary">View</a>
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