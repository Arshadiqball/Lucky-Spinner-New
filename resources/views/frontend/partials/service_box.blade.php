<div class="col-lg-6 col-md-12 col-sm-12">
    <div class="job-block">
        <div class="inner-box">
            <div class="content">
                <span class="company-logo">
                   @if($request->users->user_image)
                    <img src="{{asset($request->users->user_image)}}" alt="" />
                    @else
                    <img src="{{asset('frontend/images/user_avatar.png')}}" alt="">
                    @endif
                                       
                    @if($request->users->is_verified_user)
                    <span class="checkmark"> <img src="{{asset('frontend/images/verified-check.png')}}" alt="" /> </span>
                    @endif
                </span>
                <h4><a href="{{route('home')}}"> {{$request->title}}</a></h4>
                <ul class="job-info">
                    <li><span class="icon flaticon-map-locator"></span> {{$request->location}}</li>
                    <li><span class="icon flaticon-clock-3"></span> {{date('d-m-Y', strtotime($request->date_time))}}</li>
                    <li><span class="icon flaticon-money"></span> AED {{$request->my_budget}}</li>
                </ul>
                <ul class="job-other-info">
                    <li class="time">{{ucfirst($request->request_progress_status)}}</li>
                    <li class="privacy">{{ $request->reques_quotation_count}} offers</li>
                </ul>
            </div>
        </div>
        <a class="hover-link" href="
        @if(is_login() && $request->user_id == is_login()->id)
            {{route('task_view',$request->id)}}
        @else
            {{route('send_quotation',$request->id)}}
        @endif
        "></a>
        
    </div>
</div>