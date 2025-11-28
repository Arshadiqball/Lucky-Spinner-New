@extends('frontend.layouts.app') 
@section('content')
<div class="clearfix"></div>

<section class="headings">
            <div class="text-heading text-center">
                <div class="container">
                    <h1>Contact Us</h1>
                    <h2><a href="{{route('home')}}">Home </a> &nbsp;/&nbsp; Contact Us</h2>
                </div>
            </div>
  </section>
<!-- END SECTION HEADINGS -->


<!-- START SECTION CONTACT US -->
<section class="contact-us">
    <div class="container">
       <div class="row">
            <div class="col-md-12 col-lg-12">
                <div class="property-location mb-5">
                    <h3>Our Location</h3>
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d462562.65097985166!2d54.94755100448908!3d25.07575944798108!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3e5f43496ad9c645%3A0xbde66e5084295162!2sDubai%20-%20United%20Arab%20Emirates!5e0!3m2!1sen!2sin!4v1643364001689!5m2!1sen!2sin" width="100%" height="450" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-8 col-md-12">
                <div class="box-heading">
                        <h4>Get in Touch with us</h4>
                    </div>
                    <div class="contact-form">
                        <form method="post" id="contact_us_form" action="{{route('submit_contact')}}">
                            @csrf
                        

                        <div class="form-group">
                            <input type="text" form="contact_us_form" id="full_name" name="full_name" class="form-control"
                                placeholder="Full Name" required>
                        </div>

                        <div class="form-group">
                            <input type="email" form="contact_us_form" id="user_email" name="email" class="form-control"
                                placeholder="Email" required>
                        </div>

                        <div class="form-group">
                            <input type="number" form="contact_us_form" id="number" name="mobile" class="form-control"
                                placeholder="Contact No" required>
                        </div>

                        <div class="form-group">
                            <input type="text" class="form-control" id="subject" name="subject" form="contact_us_form"
                                placeholder="Subject" required>
                        </div>

                        <div class="form-group">
                            <label for="work-details">Please enter your work details below</label>
                            <textarea class="form-control" id="message" name="message" form="contact_us_form" id="work-details" rows="3"
                                required></textarea>
                        </div>

                        <button type="submit" form="contact_us_form"
                            class="work-submit-btn btn btn-primary mb-2 col-md-12 col-lg-12">Submit</button>
                        </a>
                        </form>

                    </div>
            </div>
            <div class="col-lg-4 col-md-12 bgc">
                <div class="call-info">
                    <h3>Contact Details</h3>
                    <p class="mb-5">Please find below contact details and contact us today!</p>
                    <ul>
                        
                        <li>
                            <div class="info">
                                <i class="fa fa-map-marker" aria-hidden="true"></i>
                                <p class="in-p">{{contact_details()->location}}</p>
                            </div>
                        </li>
                        <li>
                            <div class="info">
                                <i class="fa fa-phone" aria-hidden="true"></i>
                                <p class="in-p">{{contact_details()->mobile}}</p>
                            </div>
                        </li>
                        <li>
                            <div class="info">
                                <i class="fa fa-envelope" aria-hidden="true"></i>
                                <p class="in-p ti">{{contact_details()->email}}</p>
                            </div>
                        </li>
                        <!-- <li>
                            <div class="info cll">
                                <i class="fa fa-clock-o" aria-hidden="true"></i>
                                <p class="in-p ti">8:00 a.m - 9:00 p.m</p>
                            </div>
                        </li> -->
                    </ul>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- END SECTION CONTACT US -->

@endsection 

@section('script')
<script>
       
    </script>

@endsection