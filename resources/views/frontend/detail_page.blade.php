@extends('frontend.layouts.app')

@section('content')
    <main class="product-details">
        <section id="detail-page-sec" style="background-image: url({{ asset('frontend') }}/images/details-bg.png);">
            <div class="bg-wrapper-row">
                <div class="section-frame">
                    <div class="row">
                        <div class="col-lg-12 col-sm-12">
                            <div class="heading-paragraph-line-design">
                                <h2> {{ $type == 'property' ? $details->property_name : $details->title_en }}</h2>
                            </div>
                            <div class="breadcrumb-wrapper">

                                <p><a href="{{ $url }}">List page</a> <span class="divider">/</span> <span
                                        class="active-link">{{ $type == 'property' ? $details->property_name : $details->title_en }}</span>
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12">
                            <div id="wrap" class="product-slider">
                                <!-- Carousel -->
                                <div id="carousel" class="carousel slide gallery" data-ride="carousel">
                                    <div class="carousel-inner">

                                        @if (!$details->images->isEmpty())
                                            @foreach ($details->images as $key => $value)
                                                <div class="carousel-item @if ($key == 0) active @endif"
                                                    data-slide-number="{{ $key }}" data-toggle="lightbox"
                                                    data-gallery="gallery"
                                                    data-remote="{{ $value->property_images_name }}">
                                                    <img src="{{ $value->property_images_name }}" class="d-block w-100"
                                                        alt="...">
                                                </div>
                                            @endforeach
                                        @endif
                                    </div>

                                </div>
                                <!-- Carousel Navigatiom -->
                                <div id="carousel-thumbs" class="carousel slide" data-ride="carousel">
                                    <div class="carousel-inner">
                                        <div class="carousel-item active" data-slide-number="0">

                                            <div class="thumb-row row mx-0">
                                                @foreach ($details->images as $key => $value)
                                                    @if ($key > 2)
                                                    @break
                                                @endif
                                                <div id="carousel-selector-{{ $key }}"
                                                    class="thumb col-3 px-1 py-2 @if ($key == 2) Fullscreen-div @endif @if ($key == 0) selected @endif"
                                                    data-target="#carousel" data-slide-to="{{ $key }}">
                                                    <img src="{{ $value->property_images_name }}"
                                                        class="img-fluid" alt="...">
                                                    @if ($key == 2 && $details->images->count() > 2)
                                                        <a class="carousel-fullscreen" href="#carousel" role="button">
                                                            <span class="line-design">&nbsp;</span>
                                                            <h5>{{ $details->images->count() - 2 }}</h5>
                                                            <p>View All</p>
                                                            <span class="line-design">&nbsp;</span>
                                                    @endif
                                                    </a>
                                                </div>
                                            @endforeach
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="product-des-row">
                    <div class="product-des-left-column">
                        <div class="product-description-design">
                            <h2 class="product-title">
                                {{ $type == 'property' ? $details->property_name : $details->title_en }}</h2>

                            <div class="product-price-buy">
                                <div class="price-container">
                                    <p>Price: <span
                                            class="price-amount">{{ ($type == 'property'? ($details->offer_price > 0? amount_double($details->offer_price): amount_double($details->property_price)): $details->offer_price > 0)? amount_double($details->offer_price): amount_double($details->price) }}
                                            ETH</span></p>
                                </div>
                                <div class="buy-container">
                                    <div class="favorite-box">

                                        <form action="{{ route('add_wishlist') }}" method="POST">
                                            @csrf
                                            <input type="hidden" name="property_id"
                                                value="{{ $type == 'property' ? $details->property_id : $details->id }}" />
                                            <input type="hidden" name="type" value="{{ $type }}" />
                                            @if ($wishlist)
                                                <button
                                                    @if (Auth::user()) type="submit"  @else type="button" data-toggle="modal" data-target="#login-modal" @endif
                                                    class="favorite-btn gredient-circle-border"><img
                                                        style="width:45px;height:45px;"
                                                        src="{{ asset('frontend') }}/images/fill-heart.svg"></button>
                                            @else
                                                <button
                                                    @if (Auth::user()) type="submit" @else type="button"  data-toggle="modal" data-target="#login-modal" @endif
                                                    class="favorite-btn gredient-circle-border"><img
                                                        src="{{ asset('frontend') }}/images/heart.svg"></button>
                                            @endif
                                        </form>
                                    </div>
                                    <div class="but-btn">
                                        <form method="GET"
                                            action="{{ route('checkout') }}" id="buy-form">
                                            @csrf
                                            <input type="hidden" name="property_id" role="property_id"
                                                value="{{ $type == 'property' ? $details->property_id : $details->id }}" />
                                            <input type="hidden" name="type" role="type" value="{{ $type }}" />
                                            <input type="hidden" name="txHash" id="txHash" value="">
                                            <input type="hidden" name="booking_price"
                                                value="{{ ($type == 'property'? ($details->offer_price > 0? $details->offer_price: $details->property_price): $details->offer_price > 0)? $details->offer_price: $details->price }}">
                                            <button class="buy-btn"
                                                @if (Auth::user()) type="button" id="btnBuy"  @else type="button" id="loginPrompt" data-toggle="modal" data-target="#login-modal" @endif>BUY
                                                NOW</button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                            @if ($type == 'property')
                                <div class="values-specification-design">
                                    <div class="values-types">
                                        @foreach ($specifications['property_details'] as $key => $value)
                                            <p><span class="icn-pro"><i class="fas fa-check"></i></span>
                                                {{ $key }}: <strong>{{ $value }}</strong></p>
                                        @endforeach
                                    </div>
                                </div>
                            @endif
                            <div class="accordians-box-desing">
                                <div id="accordion">
                                    <div class="card">
                                        <div class="card-header active">
                                            <a class="card-link" data-toggle="collapse" href="#collapseOne">
                                                {{ $type == 'property' ? 'Property Details' : 'About '.ucfirst($type) }}
                                            </a>
                                            <span class="accordian-icon"><i
                                                    class="fa-solid fa-chevron-right"></i></span>
                                        </div>
                                        <div id="collapseOne" class="collapse show" data-parent="#accordion">
                                            <div class="card-body description-tabs">
                                                <p>{!! $type == 'property' ? $details->property_desc : $details->description !!}</p>
                                            </div>
                                        </div>
                                    </div>
                                    @if ($type == 'property')
                                        <div class="card">
                                            <div class="card-header active">
                                                <a class="card-link" data-toggle="collapse" href="#collapseOne">
                                                    Location
                                                </a>
                                                <span class="accordian-icon"><i
                                                        class="fa-solid fa-chevron-right"></i></span>
                                            </div>
                                            <div id="collapseOne" class="collapse show" data-parent="#accordion">
                                                <input type="hidden" id="latitude" value="{{$details->latitude}}">
                                                <input type="hidden" id="longitude" value="{{$details->longitude}}">
                                                <div class="card-body description-tabs">
                                                    <div class="map-location" id="map_canvas_branch" style="height: 400px;width:100%;">
                                                       
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    @endif
                                    @if ($type == 'property')
                                    @if (!empty($specifications['amenities']))
                                        <div class="card">
                                            <div class="card-header active">
                                                <a class="card-link" data-toggle="collapse" href="#collapseOne">
                                                    Amenities
                                                </a>
                                                <span class="accordian-icon"><i
                                                        class="fa-solid fa-chevron-right"></i></span>
                                            </div>
                                            <div id="collapseOne" class="collapse show" data-parent="#accordion">
                                                <div class="card-body description-tabs">

                                                    <ul class="avl-features third">
                                                        @foreach ($specifications['amenities'] as $key => $value)
                                                            <li class="active"><span class="icn-amenties"><i
                                                                        class="fas fa-check"></i></span>
                                                                {{ $value }}</li>
                                                        @endforeach
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        @endif
                                    @else
                                        <div class="card">
                                            <div class="card-header active">
                                                <a class="card-link" data-toggle="collapse" href="#collapseOne">
                                                    Specification
                                                </a>
                                                <span class="accordian-icon"><i
                                                        class="fa-solid fa-chevron-right"></i></span>
                                            </div>
                                            <div id="collapseTwo" class="collapse show" data-parent="#accordion">
                                                <div class="card-body specifications-tab">
                                                    <ul class="specification-list list-unstyled">
                                                        @foreach ($specifications as $key => $value)
                                                            <li>
                                                                <span class="spec-heading">{{ $key }}</span>
                                                                <span class="spec-value">{{ $value }}</span>
                                                            </li>
                                                        @endforeach

                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                    @endif

                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="product-des-right-column">
                        <div class="right-contact-sidebar">
                            <div class="right-contact-inner-sidebar">
                                <h2>Price:</h2>
                                <p>
                                    @if ($details->offer_price > 0)
                                        <span class="price-value">{{ amount_double($details->offer_price) }} ETH</span>
                                        <span class="price-offer">
                                            {{ $type == 'property' ? amount_double($details->property_price) : amount_double($details->price) }}
                                            ETH</span>
                                    @else
                                        <span class="price-value">
                                            {{ $type == 'property' ? amount_double($details->property_price) : amount_double($details->price) }}
                                            ETH</span>
                                    @endif

                                </p>
                                <div class="contact-wrapper-side">
                                    <a class="phone" href="tel:1234567890"><span class="social-icon"><i
                                                class="fas fa-phone-alt"></i></span> {{ $details->seller_phone }}</a>
                                    <a class="email" href="mailto:{{ $details->seller_email }}"><span
                                            class="social-icon"><i class="fas fa-envelope"></i></span>
                                            {{ $details->seller_email }}</a>
                                </div> 
                                <div class="product-share-div">
                                    <span class="share-text">Share:</span>
                                    <a href="#" class="facebook"><i class="fa-brands fa-facebook-f"></i></a>
                                    <a href="#" class="facebook"><i class="fa-brands fa-twitter"></i></a>
                                    <a href="#" class="instagram"><i class="fa-brands fa-instagram"></i></a>
                                    {{-- <a href="#" class="youtube"><i class="fa-brands fa-youtube"></i></a> --}}
                                    <a href="#" class="linkedin"><i class="fa-brands fa-linkedin-in"></i></a>
                                </div>
                            </div>
                        </div>
                        @if($you_may_like->count())
                        <div class="like-slider-container">
                            <div class="works-title investment-title">
                                <h2>You may like also</h2>
                                <a href="{{ route($link) }}" class="btn link">View more</a>
                            </div>
                            <div class="like-slider">
                                @foreach ($you_may_like as $key => $row)
                                    @php
                                        $id = $type == 'property' ? $row->property_id : $row->id;
                                        $id = base64_encode($id);
                                    @endphp
                                    <div class="investment-item">
                                        <div class="investment-item__header">
                                            <p> {{ $type == 'property' ? $row->property_name : $row->title_en }}</p>
                                        </div>
                                        <div class="investment-item__content">
                                            <div class="cont-image">
                                                <div class="cont-img-wrap">
                                                    {{-- <div class="badge">
                                                <span class="badge-txt">New</span>
                                            </div> --}}
                                                    <a href="{{ route('details', [$type, $id]) }}">
                                                        <img src="{{ isset($row->images[0]->property_images_name) ? $row->images[0]->property_images_name : '' }}"
                                                            class="pro-img">
                                                    </a>


                                                    <form id="wish{{ $key }}"
                                                        action="{{ route('add_wishlist') }}" method="POST">
                                                        @csrf
                                                        <input type="hidden" name="property_id"
                                                            value="{{ $type == 'property' ? $row->property_id : $row->id }}" />
                                                        <input type="hidden" name="type" value="{{ $type }}" />
                                                        @if ($row->user_id)
                                                            <a href="javascript:void(0);"
                                                                @if (Auth::user()) onclick="javascript:$('#wish{{ $key }}').submit();"  @else  data-toggle="modal" data-target="#login-modal" @endif
                                                                class="wish-link"><i
                                                                    class="fas fa-heart text-danger"></i>
                                                            </a>
                                                        @else
                                                            <a href="javascript:void(0);"
                                                                @if (Auth::user()) onclick="javascript:$('#wish{{ $key }}').submit();"   @else  data-toggle="modal" data-target="#login-modal" @endif
                                                                class="wish-link"><i class="fas fa-heart"></i>
                                                            </a>
                                                        @endif
                                                    </form>

                                                </div>
                                            </div>
                                            <div class="investment-item__price">
                                                <div class="investment-item__price-counter">
                                                    <span>Price</span>

                                                    <b>
                                                        {{ ($type == 'property'? ($row->offer_price > 0? amount_double($row->offer_price): amount_double($row->property_price)): $row->offer_price > 0)? amount_double($row->offer_price): amount_double($row->price) }}</b>
                                                </div>

                                                <a href="{{ route('details', [$type, $id]) }}">View Details</a>
                                            </div>
                                            <div class="investment-item__info">
                                                <!--<p>Stake DVtokens and earn stable APY </p>-->

                                            </div>
                                        </div>
                                    </div>
                                @endforeach

                            </div>
                        </div>
                        @endif
                    </div>
                </div>


            </div>
        </div>
        </div>
    </section>
    <div class="line-divider-grdeient">&nbsp;</div>
</main>
<div class="mission-bg"></div>
@endsection

@section('script')
@endsection
