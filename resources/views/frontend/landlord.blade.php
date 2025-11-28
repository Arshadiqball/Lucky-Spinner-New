@extends('frontend.layouts.app')
@section('content')
   <style>
      .filter-tags {
    display: -webkit-box;
    display: -ms-flexbox;
    display: flex;
    float: none;
}
.custom-form label {
    float: left;
    font-size: 14px;
    position: relative;
    width: 100%;
    text-align: left;
    font-weight: 500;
    color: #666;
}
      .heroSec {
  background-color: #020204;
  /* background: #051c2c;
  background: -moz-linear-gradient(135deg, #051c2c 60%, #03339c 100%);
  background: -webkit-linear-gradient(135deg, #051c2c 60%, #03339c 100%);
  background: linear-gradient(135deg, #051c2c 60%, #03339c 100%);
  filter: progid:DXImageTransform.Microsoft.gradient( startColorstr='#051c2c', endColorstr='#03339c',GradientType=1 ); */
  z-index: 1;

  height: 100vh;
  width: 100%;
  position: relative;
  overflow: hidden;
}
/* Fintech styles */
.heroSec.innerHero {
    height: 500px;
    overflow: unset;
    margin-top: 6.5%;
}
.heroSec::before {
  background-position: center bottom;
}
.heroForm {
  max-width: 560px;
  background: #ffffffb8;
  border-radius: 8px;
  padding: 30px 40px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}
.heroContent h2 {
  color: #fff;
}
/* .heroContent p {
  font-size: 14px;
} */
.heroForm {
  margin-top: 100px;
}
.heroForm input {
  height: 50px;
  border: 1px solid #ebebeb;
  font-weight: normal;
  font-size: 14px;
}
.heroSec.innerHero.industryBg .industryBgImg {
  position: absolute;
  top: 0;
  height: 100%;
  width: 100%;
  object-fit:unset !important;
}
.heroContent {
  /* margin-top: 200px; */
  position: relative;
}
.heroContent h1 {
    font-size: 48px;
    font-weight: 400;
    color: #fff;
    font-family: Bower,Georgia,Times New Roman,serif !important;
    margin-top: 7rem !important;
    line-height: 60px;
    position: relative;
    padding-bottom: 0;
    text-transform: inherit;
}

.heroContent p {
  font-size: 20px;
  line-height: 32px;
  font-weight: 600;
  color: #fff;
}
.filter-tags input {
    position: relative;
    border: 1px solid #ccc;
    cursor: pointer;
    padding: 0;
    color: #fa2964;
    width: 20px;
    height: 20px;
    color: #fff;
    outline: none;
    margin-right: 0.5rem;
    margin-bottom: 0px;
    background: #fff !important;
    -webkit-appearance: none;
}
input[type=checkbox].ui-checkbox__input {
    -webkit-appearance: none;
    -moz-appearance: none;
    appearance: none;
    background-color: #fff;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    height: 20px;
    margin-top: 2px;
    min-width: 20px;
    padding: 0;
    position: relative;
    width: 20px;
}
.assign-form .newsletter-opt-out .ui-checkbox__input {
    margin-top: 8px;
}
.assign-form .newsletter-opt-out {
    display: flex;
    flex-basis: 100%;
    padding: 0 0 24px;
    width: 100%;
}
.assign-form .newsletter-opt-out .ui-checkbox__label {
    display: flex;
}
input[type=checkbox].ui-checkbox__input+span {
    cursor: pointer;
    font-size: 1rem;
    line-height: 1.571rem;
    padding-left: 8px;
    position: relative;
    top: 2px;
}
.assign-form .newsletter-opt-out .ui-checkbox__text {
    display: block;
    font-size: .857rem;
    line-height: 1.429rem;
    margin-left: 8px;
}
.assign-form .form-group {
    justify-content: center;
    width: auto !important;
    display: flex;
    margin-bottom: 0;
}
.assign-form .form-group .nice-select {
    border: 1px solid #ebebeb;
    margin: 5px 10px;
}
.assign-form .btn.btn-yellow {
   position: relative;
}
.assign-form input {
    background-color: #fff;
    outline: none;
}
input[type=checkbox].ui-checkbox__input:before {
    background-color: #fff;
    background-image: url(https://cdn.theblueground.com/website/static/img/check.8ffbb5a….svg);
    background-position: 50%;
    background-repeat: no-repeat;
    background-size: 10px 10px;
    border: 1px solid #b6afaf;
    border-radius: 4px;
    bottom: 0;
    box-sizing: border-box;
    content: "";
    display: block;
    height: 20px;
    left: 0;
    position: absolute;
    right: 0;
    top: 0;
    transition: background-color .3s ease,border-color .3s ease;
    width: 20px;
}
#inputState {
  margin: 5px 15px;
}
.input-group .select {
  height: 50px;
}
.assign-form .input-group-prepend {
  margin-right: -10px;
}

          .modal1 .nice-select {
       -webkit-tap-highlight-color: transparent;
       background-color: #fff;
       border-radius: 5px;
       border: 1px solid #e8e8e8;
       box-sizing: border-box;
       clear: both;
       cursor: pointer;
       display: block;
       float: left;
       font-family: inherit;
       font-size: 14px;
       font-weight: 400;
       height: 37px;
       line-height: 34px;
       outline: 0;
       padding-left: 18px;
       padding-right: 30px;
       position: relative;
       text-align: left!important;
       -webkit-transition: all .2s ease-in-out;
       transition: all .2s ease-in-out;
       -webkit-user-select: none;
       -moz-user-select: none;
       -ms-user-select: none;
       user-select: none;
       white-space: nowrap;
       width: 100%;
   }
   .input-group .nice-select .current {

       height: 37px;
       line-height: 24px !important;

   }
   .modal1 .rows {
       margin-left: 0;
       margin-right:0;
   }
   .modal1 .filter-tags {
        margin-top: 0px;
   }
   .modal1 .nice-select.open .list {
       opacity: 1;
       pointer-events: auto;
       -webkit-transform: scale(1) translateY(0);
       -ms-transform: scale(1) translateY(0);
       transform: scale(1) translateY(0);
       width: 100%;
   }
   .modal1 .log-separator:before {
       content: '';
       position: absolute;
       top: 50%;
       left: 10px;
       right: 10px;
       height: 1px;
       background: #ddd;
       z-index: 1;
       margin: 15px 0;
   }
       </style>

  <div class="clearfix"></div>
        <div class="heroSec innerHero industryBg">
                <img src="{{ public_url()}}frontend/images/hero.jpeg" class="industryBgImg" style="opacity:0.3">
                <div class="container container-lg">
                <div class="row">
                    <div class="col-lg-7 col-md-7">
                        <div class="heroContent">
                            <h1 class="mb-3 wow fadeInUp" style="visibility: visible; animation-name: fadeInUp;">Maximize your rental <br> income and let us handle the rest</h1>
                            <!-- <h2 class="wow fadeInUp">Simplify the currency trading and transfer with decentralization</h2> -->
                            <div class="row mt-4">
                                <div class="col-md-9">
                                    <p class="wow fadeInUp" data-wow-delay="0.5s" style="visibility: visible; animation-delay: 0.5s; animation-name: fadeInUp;">
                                        From revenue sharing to standard leasing agreements, we manage the entire process end to end

                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-5">
                        <div class="heroForm wow fadeIn" style="visibility: visible; animation-name: fadeIn;">
                            <h4 class="text-left mb-4 fw-bold text-uppercase">Property Details:</h4>
                            <form method="post" name="registerform" class="assign-form">
                              <div class="form-group rows">
                                <!-- <label for="inputState">City</label> -->
                                <select id="inputState" data-live-search="true"  class="select single-select col-12 col-lg-5 col-sm-12 form-control city">
                                  <option selected>City...</option>
                                  @foreach(cities() as $city)
                                  <option value="{{ $city->id }}">{{ $city->city_name }}</option>
                                  @endforeach
                                </select>

                                <!-- <label for="inputState">Area</label> -->
                                <select id="inputState" data-live-search="true" class="select single-select col-12 col-lg-5 col-sm-12 form-control area">
                                  <option selected>Area...</option>
                                 
                                </select>
                              </div>
                              <div class="clearfix"></div>
                              <div class="form-group rows">
                                    <input type="number"  class="form-control  mr-2 number" id="bedrooms" name="bedrooms" placeholder="Rooms" min="1" >
                                   
                              </div>
                              <div class="form-group rows">
                                <a href="#" class="btn btn-yellow modal-open1">Estimate Revenue</a>
                             </div>

                            </form>




                        </div>
                    </div>
                </div>
            </div>
            <span class="dotDash"><img src="{{ public_url()}}frontend/images/dot-dash.png" alt=""></span>
        </div>

        <!-- END SECTION HEADINGS -->

        <!-- START SECTION INFO -->
        <section _ngcontent-bgi-c3="" class="featured-boxes-area  bg-white-3 mt-0 pt-5 pb-5">
            <div _ngcontent-bgi-c3="" class="container">
                <div _ngcontent-bgi-c3="" class="featured-boxes-inner">
                    <div _ngcontent-bgi-c3="" class="row m-0">
                        <div _ngcontent-bgi-c3="" class="col-lg-4 col-sm-6 col-md-6 p-0" data-aos="fade-up" data-aos-delay="250">
                            <div _ngcontent-bgi-c3="" class="single-featured-box">
                                <div _ngcontent-bgi-c3="" class="icon color-fb7756"><img src="{{ public_url()}}frontend/images/contract.png" width="85" height="85" alt=""></div>
                                <h3 _ngcontent-bgi-c3="" class="mt-2">Higher occupancy + accelerated lease-up</h3>
                                <p _ngcontent-bgi-c3=""> Rental income upside by reducing your vacancy loss and lease-up costs after we convert your unleased space into a move-in ready home. </p></div>
                        </div>
                        <div _ngcontent-bgi-c3="" class="col-lg-4 col-sm-6 col-md-6 p-0" data-aos="fade-up" data-aos-delay="350">
                            <div _ngcontent-bgi-c3="" class="single-featured-box">
                                <div _ngcontent-bgi-c3="" class="icon color-facd60"><img src="{{ public_url()}}frontend/images/premium.png" width="85" height="85" alt=""></div>
                                <h3 _ngcontent-bgi-c3="" class="mt-2">Premium, vetted-guest client network</h3>
                                <p _ngcontent-bgi-c3=""> Our reputable client database includes from Fortune 500 enterprises to private renters, all vetted through our sales team using a variety of tools & background checks. </p></div>
                        </div>
                        <div _ngcontent-bgi-c3="" class="col-lg-4 col-sm-6 col-md-6 p-0" data-aos="fade-up" data-aos-delay="450">
                            <div _ngcontent-bgi-c3="" class="single-featured-box">
                                <div _ngcontent-bgi-c3="" class="icon color-1ac0c6"><img src="{{ public_url()}}frontend/images/no-money.png" width="85" height="85" alt=""></div>
                                <h3 _ngcontent-bgi-c3="" class="mt-2">Transparency, with no commission or hidden fees</h3>
                                <p _ngcontent-bgi-c3=""> You rent directly to us and, in return, we rent to vetted guests without intermediaries. For revenue sharing: access to our online landlord portal with live updates on generated revenue. </p></div>
                        </div>

                    </div>
                </div>
            </div>
        </section>
        <!-- END SECTION INFO -->
     <section class="section section--dark-blue section--timeline section-boxed--m section-boxed--l body-text-large pt-5 pb-5">
    <div class="bg-wrapper bg-container-fluid">
        <div class="row">
            <div class="col-xs-12">
                <h2 class="section__title text-white">Our process in a few simple steps</h2>
                <p class="section__subtitle">For you to become a partner and tap into the upside of your asset</p>
            </div>
        </div>
        <div class="row mt-0">
            <div class="col-xs-12">
                <div class="timeline bg-wrapper bg-container-fluid">
                    <div class="timeline__container row">
                        <div class="timeline__block col-xs-12">
                            <div class="timeline__bullet"></div>
                            <div class="timeline__item">
                                <div class="timeline__icon">
                                    <img
                                        src="https://cdn.theblueground.com/website/static/img/icon-1.024502ab3074b7dfde1f.svg"
                                        data-src="https://cdn.theblueground.com/website/static/img/icon-1.024502ab3074b7dfde1f.svg"
                                        alt="Submit your property<br> for review"
                                        class="ls-is-cached lazyloaded"
                                    />
                                </div>
                                <div class="timeline__content">
                                    <h3 class="timeline__item-title heading-4">
                                        Submit your property<br />
                                        for review
                                    </h3>
                                    <p class="timeline__item-text">Fill the property details (photos, location, the number of bedrooms etc.) in a form.</p>
                                </div>
                            </div>
                        </div>
                        <div class="timeline__block col-xs-12">
                            <div class="timeline__bullet"></div>
                            <div class="timeline__item">
                                <div class="timeline__icon">
                                    <img
                                        src="https://cdn.theblueground.com/website/static/img/icon-2.c2a0a276b61b8533030e.svg"
                                        data-src="https://cdn.theblueground.com/website/static/img/icon-2.c2a0a276b61b8533030e.svg"
                                        alt="Connect with our team"
                                        class="ls-is-cached lazyloaded"
                                    />
                                </div>
                                <div class="timeline__content">
                                    <h3 class="timeline__item-title heading-4">Talk To Our Team</h3>
                                    <p class="timeline__item-text">Our professionals will get in touch with you for the detail information about everything.</p>
                                </div>
                            </div>
                        </div>
                        <div class="timeline__block col-xs-12">
                            <div class="timeline__bullet"></div>
                            <div class="timeline__item">
                                <div class="timeline__icon">
                                    <img
                                        src="https://cdn.theblueground.com/website/static/img/icon-3.645fe23bd6350fd9913f.svg"
                                        data-src="https://cdn.theblueground.com/website/static/img/icon-3.645fe23bd6350fd9913f.svg"
                                        alt="Lease with us"
                                        class="ls-is-cached lazyloaded"
                                    />
                                </div>
                                <div class="timeline__content">
                                    <h3 class="timeline__item-title heading-4">Lease with us</h3>
                                    <p class="timeline__item-text">
                                        We will enter a contract according to the mutually agreed Terms & Conditions.
                                    </p>
                                </div>
                            </div>
                        </div>
                        <div class="timeline__block col-xs-12">
                            <div class="timeline__bullet"></div>
                            <div class="timeline__item">
                                <div class="timeline__icon">
                                    <img
                                        src="https://cdn.theblueground.com/website/static/img/icon-4.cbd314481c176a08a55d.svg"
                                        data-src="https://cdn.theblueground.com/website/static/img/icon-4.cbd314481c176a08a55d.svg"
                                        alt="We design &amp; furnish<br> your space"
                                        class="ls-is-cached lazyloaded"
                                    />
                                </div>
                                <div class="timeline__content">
                                    <h3 class="timeline__item-title heading-4">
                                        We design &amp; furnish<br />
                                        your space
                                    </h3>
                                    <p class="timeline__item-text">Our design team equips your unit with premium furniture, bedding, kitchenware &amp; tech gadgets like smart TVs &amp; bluetooth speakers.</p>
                                </div>
                            </div>
                        </div>
                        <div class="timeline__block col-xs-12">
                            <div class="timeline__bullet"></div>
                            <div class="timeline__item">
                                <div class="timeline__icon">
                                    <img
                                        src="https://cdn.theblueground.com/website/static/img/icon-5.49f627a952a871f19691.svg"
                                        data-src="https://cdn.theblueground.com/website/static/img/icon-5.49f627a952a871f19691.svg"
                                        alt="We fill the apartments<br> with vetted guests"
                                        class="ls-is-cached lazyloaded"
                                    />
                                </div>
                                <div class="timeline__content">
                                    <h3 class="timeline__item-title heading-4">
                                        We fill the apartments<br />
                                        with vetted guests
                                    </h3>
                                    <p class="timeline__item-text">
                                        Our dedicated enterprise &amp; inbound sales teams will rent your unit, capturing untapped market demand for flexible rentals, furnished living &amp; corporate travel bookings.
                                    </p>
                                </div>
                            </div>
                        </div>
                        <div class="timeline__block col-xs-12">
                            <div class="timeline__bullet"></div>
                            <div class="timeline__item">
                                <div class="timeline__icon">
                                    <img
                                        src="https://cdn.theblueground.com/website/static/img/icon-6.88fd3e9d783a56712368.svg"
                                        data-src="https://cdn.theblueground.com/website/static/img/icon-6.88fd3e9d783a56712368.svg"
                                        alt="We service &amp; support<br> the tenants"
                                        class="ls-is-cached lazyloaded"
                                    />
                                </div>
                                <div class="timeline__content">
                                    <h3 class="timeline__item-title heading-4">
                                        We service &amp; support<br />
                                        the tenants
                                    </h3>
                                    <p class="timeline__item-text">From professional cleaning &amp; maintenance to guest support &amp; service, we handle all tenant requests while you sit back &amp; collect rent.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
      
    @endsection

    @section('script')
    
    @endsection
