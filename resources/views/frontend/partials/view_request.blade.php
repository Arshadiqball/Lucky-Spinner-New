<div class="col-lg-7 col-md-12 col-sm-12">
    <div class="box-heading">
        <h4>About Service</h4>
    </div>
    <div class="job-block">
        <div class="inner-box">
            <div class="content">
                <!-- <span class="company-logo"><img src="{{asset('frontend/images/user_avatar.png')}}" alt=""><span class="checkmark"> <img src="{{asset('frontend/images/verified-check.png')}}" alt=""> </span></span> -->
                <h4><a href="#"> {{$view_request->title}}</a></h4>
                <ul class="job-info">
                    <li><span class="icon flaticon-map-locator"></span> {{$view_request->location}}</li>
                    <li><span class="icon flaticon-clock-3"></span> {{date('d-m-Y', strtotime($view_request->date_time))}}</li>
                    <li><span class="icon flaticon-money"></span> AED {{$view_request->my_budget}}</li>
                </ul>
                <ul class="job-other-info">
                    <li class="time">{{ucfirst($view_request->request_progress_status)}}</li>
                    <li class="privacy">{{$view_request->RequesQuotation->count()}} offers</li>
                </ul>
            </div>
        </div>
    </div>
    @if($view_request->tags)
    <div class="job-block">
        <div class="inner-box">
            <div class="content">
                <h4 class="mb-4">Tags</h4>
                <ul class="job-other-info">
                    @foreach (explode(',',$view_request->tags) as $key => $tag)
                        @php
                        $db_skills = \App\Models\Skills::where('skill_en',$tag)->orWhere('skill_ar',$tag)->where('is_deleted',0)->first();
                        @endphp
                        @if($db_skills != null && $db_skills->active == 1)
                            <li class="time">{{$tag}}</li>
                        @endif
                    @endforeach
                    
                </ul>
            </div>
        </div>
    </div>
    @endif

    <div class="job-block">
        <div class="inner-box">
            <div class="content">
                <h4>Description</h4>
                <p>
                    {{ $view_request->description}}
                </p>
            </div>
        </div>
    </div>

    <div class="job-block">
        <div class="inner-box">
            <div class="content">
                <h4>End Result & Description</h4>
                <p>
                    {{ $view_request->end_result_description}}
                </p>
            </div>
        </div>
    </div>

    @if($view_request->UserRequestPhotoVideos->count() > 0)
    <div class="job-block">
        <div class="inner-box">
            <div class="content">
                <h4>Photos / Videos</h4>
                <ul class="job-media">
                 @foreach($view_request->UserRequestPhotoVideos  as $key => $image)   
                    <li>
                        @if($image->media_type == 1)
                        <a href="{{asset($image->photo_video)}}" data-fancybox="gallery" class="circle_media video-wrap" >
                            <i class="far fa-play-circle"></i>
                        <video width="320" height="240"  class="video-src">
                          <source src="{{asset($image->photo_video)}}" type="video/mp4">
                        </video>
                        </a>
                        @elseif($image->media_type == 2)
                            <a href="{{asset($image->photo_video)}}" data-fancybox="gallery1" class="circle_media" >
                                <img src="{{asset('frontend/images/pdf_icon.png')}}" class="img-src">
                            </a>
                        @else
                            <a href="{{asset($image->photo_video)}}" data-fancybox="gallery" class="circle_media" >
                                <img
                                    src="{{asset($image->photo_video)}}"
                                    alt=""
                                    class="img-src"
                                />
                            </a>
                        @endif

                    </li>
                    @endforeach
                </ul>
            </div>
        </div>
    </div>
    @endif
</div>