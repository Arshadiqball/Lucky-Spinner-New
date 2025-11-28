<div _ngcontent-bgi-c3="" class="row m-0">
    @foreach($services as $row)
    <div _ngcontent-bgi-c3="" class="col-lg-3 col-sm-6 col-md-6 p-0" data-aos="fade-up" data-aos-delay="250">
        <div _ngcontent-bgi-c3="" class="single-featured-box">
            <div _ngcontent-bgi-c3="" class="icon color-fb7756">
                @if ($row->thumbnail != null)
                <img src="{{ public_url().$row->thumbnail }}" width="85" height="85" alt="" />
                @endif
            </div>
            <h3 _ngcontent-bgi-c3="" class="mt-5">{{ $row->name_en }}</h3>
            <p _ngcontent-bgi-c3="">{!! $row->desc_en !!}</p>
            <a _ngcontent-bgi-c3="" class="read-more-btn show-reg-form service-modal-open" href="#">Read More</a>
        </div>
    </div>
    @endforeach
</div>
    
    
    
    
    
<div class="login-and-register-form modal-service">
    <div class="main-overlay"></div>
    <div class="main-register-holder">
        <div class="main-register fl-wrap">
            <div class="close-reg close-service" data-toggle="remove-parent" data-parent=".modal-service"><i class="fa fa-times"></i>
            </div>
            <h3>Download Application</h3>
            <div id="tabs-container" style="margin-top: 0;">
                <div class="content">
                    <!-- <img src="https://armony-eu.com/wp-content/uploads/2017/06/outsourcing-hoteles.jpg" class="image-sec"> -->
                    <!-- <br> -->
                    <h5 class="text">Download Application to use the services.</h5>
                    <br>
                    <br>
                    <div class="download-btns" style="display: flex; justify-content: space-between;">
                        <!-- <h4 class="title">Download App</h4> -->
                        <a target="_blank" class="downld-btn" href="{{route('home')}}">
                            <img src="{{ asset('frontend/images/play-store-lrg.png')}}" class="downld-img">
                        </a>
                        <a target="_blank" class="downld-btn" href="{{route('home')}}">
                            <img src="{{ asset('frontend/images/app-store-lrg.png')}}" class="downld-img">
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>