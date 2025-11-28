@extends('frontend.layouts.app') 
@section('content')

 <!-- START SECTION DASHBOARD -->
        <section class="user-page section-padding">
            <div class="container-fluid">
                <div class="row">
                    
                    @include('frontend.partials.user_side_bar')
                    <div class="col-lg-9 col-md-12 col-xs-12 pl-0 user-dash2">
                        @include('frontend.partials.user_mobile_side_bar')
                        <div class="dashborad-box stat bg-white">
                            <h4 class="title">Dashboard</h4>
                            <div class="section-body">
                                <div class="row">
                                    <div class="col-lg-3 col-md-6 col-xs-12 dar pro mr-1" style="background: #438eca;">
                                        <div class="item">
                                            <div class="icon">
                                                <i class="fa fa-list" aria-hidden="true"></i>
                                            </div>
                                            <div class="info">
                                                <h6 class="number">{{$pending_booking_count}}</h6>
                                                <p class="type ml-1">Pending Job Request</p>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-3 col-md-6 col-xs-12 dar pro mr-1" style="background: #e2b000">
                                        <div class="item">
                                            <div class="icon">
                                                <i class="fa fa-list" aria-hidden="true"></i>
                                            </div>
                                            <div class="info">
                                                <h6 class="number">{{$accepted_booking_count}}</h6>
                                                <p class="type ml-1">Accepted Job Request</p>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-3 col-md-6 col-xs-12 dar pro mr-1" style="background: #6f8e00">
                                        <div class="item">
                                            <div class="icon">
                                                <i class="fa fa-list" aria-hidden="true"></i>
                                            </div>
                                            <div class="info">
                                                <h6 class="number">{{$approved_booking_count}}</h6>
                                                <p class="type ml-1">On Going Jobs</p>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-3 col-md-6 col-xs-12 dar pro mr-1" style="background: green">
                                        <div class="item">
                                            <div class="icon">
                                                <i class="fa fa-list" aria-hidden="true"></i>
                                            </div>
                                            <div class="info">
                                                <h6 class="number">{{$completed_booking_count}}</h6>
                                                <p class="type ml-1">Completed Job Request</p>
                                            </div>
                                        </div>
                                    </div>
                                    @if(Auth::user()->providers_id == null)
                                    <div class="col-lg-3 col-md-6 col-xs-12 dar pro mr-1" style="background: #438eca">
                                        <div class="item">
                                            <div class="icon">
                                                <i class="fa fa-user-plus" aria-hidden="true"></i>
                                            </div>
                                            <div class="info">
                                                <h6 class="number">{{$all_staff}}</h6>
                                                <p class="type ml-1">All Staff</p>
                                            </div>
                                        </div>
                                    </div>
                                    @endif
                                   
                                </div>
                            </div>
                        </div>
                        <div class="dashborad-box">
                            <h4 class="title">Recent Job Request List</h4>
                            <div class="section-body listing-table">
                                <div class="table-responsive">
                                    @if($booking_count > 0)
                                    <table class="table table-striped">
                                        <thead>
                                            <tr>
                                                <th>Job Code</th>
                                                <th>Service Date & Time</th>
                                                <th>Status</th>
                                                <th>View</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            @foreach($bookings as $key => $booking)
                                            <tr>
                                                <td>#{{ $booking->booking_code}}</td>
                                                <td>{{ date('d-m-Y ',strtotime($booking->created_at)) }}</td>
                                                <td class="status"><span class=" active">{{ ucfirst($booking->status) }}</span></td>
                                                <td class="edit"><a href="{{route('job_request_view',$booking->id)}}">View</a></td>
                                            </tr>
                                            @endforeach

                                        </tbody>
                                    </table>
                                    @else
                                    No record Found
                                    @endif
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