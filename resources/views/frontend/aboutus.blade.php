@extends('frontend.layouts.app')
@section('content')

<main>
    <section id="about-us-amin-sec" style="background-image: url({{ asset('frontend')}}/images/details-bg.png);">
        <div class="bg-wrapper-row">
            <div class="section-frame">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-sm-12">
                        <div class="heading-paragraph-line-design">
                            <h2>About Us</h2>
                            <p>{!! $data !!}</p>
                        </div>
                    </div>
                    <div class="col-lg-6 col-sm-12">
                        <div class="about-img-banner-sec">
                            <img src="{{ asset('frontend')}}/images/mobile-app-50.png">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <div class="line-divider-grdeient">&nbsp;</div>
    <section id="about-service-blocks" class="categories-sec">
        <div class="bg-wrapper-row">
            <div class="section-frame">
                <div class="gallery-wrap">
                    <div class="gallery-slider">
                        <div class="gallery-slide">
                            <div class="background-img-wrap" style="background: url({{ asset('frontend')}}/images/realestaate-img.png);">
                                <a class="link" href="{{ route('realestate') }}">
                                    <img src="{{ asset('frontend')}}/images/realestate.png" alt="">
                                    <h4 class="cate-nam">Real Estate</h4>
                                </a>
                            </div>
                        </div>
                        <div class="gallery-slide">
                            <div class="background-img-wrap" style="background: url({{ asset('frontend')}}/images/cqr-img.png);">
                                <a class="link" href="{{ route('cars') }}">
                                    <img src="{{ asset('frontend')}}/images/car.png" alt="">
                                    <h4 class="cate-nam">Cars</h4>
                                </a>
                            </div>
                        </div>
                        <div class="gallery-slide">
                            <div class="background-img-wrap" style="background: url({{ asset('frontend')}}/images/yatch-img.png);">
                                <a class="link" href="{{ route('yachts') }}">
                                    <img src="{{ asset('frontend')}}/images/yatchs.png" alt="">
                                    <h4 class="cate-nam">Yachts</h4>
                                </a>
                            </div>
                        </div>
                        <div class="gallery-slide">
                            <div class="background-img-wrap" style="background: url({{ asset('frontend')}}/images/watchs-img.png);">
                                <a class="link" href="{{ route('watches') }}">
                                    <img src="{{ asset('frontend')}}/images/watches.png" alt="">
                                    <h4 class="cate-nam">Watches</h4>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <div class="line-divider-grdeient">&nbsp;</div>
    <section id="about-store-sec">
    <div class="era pt-5">
        <div class="section-frame">
            <div class="era-content">
                <img src="{{ asset('frontend')}}/images/era.png" class="era-photo" alt="">
                <div class="era-info">
                    <div class="era-title">
                    <h2>Be Part of <span>The Crypto Era</span></h2>
                    <p>Buy DZC and 1000+ cryptocurrencies in cross-chain space.
                        Access, manage, and spend your funds anytime with the Dealzchain App</p>
                    </div>
                    <div class="app-link">
                        <a href="#">
                            <img src="{{ asset('frontend')}}/images/app-store.png" alt="">
                        </a>
                        <a href="#">
                            <img src="{{ asset('frontend')}}/images/google-play.png" alt="">
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </section>
</main>
@endsection

@section('script')
@endsection
