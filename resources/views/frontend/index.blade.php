@extends('frontend.layouts.app')
@section('content')
    <main>
        <div class="finance">
            <div class="section-frame">
                <div class="finance-content">
                    <div class="finance-info">
                        <div class="finance-title">
                            <h1>Decentralized Multi-Chain
                                Finance Infrastructure</h1>
                            <p>The first cross-chain decentralized SuperDApp with</p>
                            <p class="colored">30+ blockchains & one-click access to luxury
                                services and NFTs</p>
                        </div>
                        <!-- <a href="#" class="finance-btn">Know More</a> -->
                        <a href="#" class="finance-link"><img src="{{ asset('frontend') }}/images/down-sym.png"
                                alt=""></a>
                    </div>
                    <div class="banner-phone-img">
                        <img src="{{ asset('frontend') }}/images/mobile-app-50.png" class="banner-mob" alt="">
                        <img src="{{ asset('frontend') }}/images/banner-shape.png" class="banner-shape" alt="">

                    </div>
                    <div class="finance-logo finance-logo_mob">
                        <div class="finance-list">
                            <div class="finance-item">
                                <img src="{{ asset('frontend') }}/images/finance/finance-1.svg" alt="">
                            </div>
                            <div class="finance-item">
                                <img src="{{ asset('frontend') }}/images/finance/finance-2.svg" alt="">
                            </div>
                            <div class="finance-item">
                                <img src="{{ asset('frontend') }}/images/finance/finance-3.svg" alt="">
                            </div>
                            <div class="finance-item">
                                <img src="{{ asset('frontend') }}/images/finance/finance-4.svg" alt="">
                            </div>
                            <div class="finance-item">
                                <img src="{{ asset('frontend') }}/images/finance/finance-5.svg" alt="">
                            </div>
                            <div class="finance-item">
                                <img src="{{ asset('frontend') }}/images/finance/finance-6.svg" alt="">
                            </div>
                            <div class="finance-item">
                                <img src="{{ asset('frontend') }}/images/finance/finance-7.svg" alt="">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="finance-logo finance-logo_pc">
                <h3 class="partners-title bult-title">
                    <div class="section-frame">
                        <span>Built on:</span>
                    </div>
                </h3>
                <div class="section-frame">
                    <div class="finance-list">
                        @foreach($partners as $row)
                        <div class="finance-item">
                            <img src="{{ asset($row->image) }}" alt="">
                        </div>
                        @endforeach
                       
                    </div>
                </div>
            </div>

        </div>
        <div class="content-page">

            <div class="gallery categories-sec">
                <div class="section-frame">
                    <div class="section-title">
                        <h1>Explore and purchase authentic, luxury goods without the hassle</h1>
                        <p>The first online luxury market place within the Middle East where you can buy and
                            sell luxury items with crypo currency. Avoid uncessecary paperwork and
                            seal the deal with true authenticity - all in one place.</p>
                    </div>
                    <div class="gallery-wrap">
                        <!-- <a href="#" class="gallery-arrow gallery-prev">
                                <i class="fa-arrow-prev"></i>
                            </a> -->
                        <div class="gallery-slider">
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend') }}/images/realestaate-img.png);">
                                    <a class="link" href="{{ route('realestate') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/realestate.png" alt="">
                                        <h4 class="cate-nam">Real Estate</h4>
                                    </a>
                                </div>
                            </div>
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend') }}/images/cqr-img.png);">
                                    <a class="link" href="{{ route('cars') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/car.png" alt="">
                                        <h4 class="cate-nam">Cars</h4>
                                    </a>
                                </div>
                            </div>
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend') }}/images/yatch-img.png);">
                                    <a class="link" href="{{ route('yachts') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/yatchs.png" alt="">
                                        <h4 class="cate-nam">Yachts</h4>
                                    </a>
                                </div>
                            </div>
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend')}}/images/watchs-img.png);">
                                    <a class="link" href="{{ route('watches') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/watches.png" alt="">
                                        <h4 class="cate-nam">Watches</h4>
                                    </a>
                                </div>
                            </div>
                        </div>
                        <!-- <a href="#" class="gallery-arrow gallery-next">
                                <i class="fa-arrow-next"></i>
                            </a> -->
                    </div>
                </div>
            </div>

        </div>
        <div class="investment">

            <div class="section-frame">
                <div class="top-icon">
                    <a href="#" class="down-arrow"><img src="{{ asset('frontend') }}/images/down-sym.png" alt=""></a>
                </div>
                <div class="section-title">
                    <h1>The latest listings</h1>
                    <p>Browse through hundreds of listings, which are updated everyday.</p>
                </div>
            </div>

            <div id="real-es">
                <div class="bg-col">
                    <div class="section-frame">
                        <div class="works-title investment-title">
                            <h2>Real Estate</h2>
                            <a href="{{ route('realestate') }}#investment" class="btn link">View more</a>
                        </div>
                        <!-- <a href="#" class="gallery-arrow gallery-prev">
                            <i class="fa-arrow-prev"></i>
                        </a> -->
                        <div class="investment-list investment-list-slick">
                            @foreach ($property as $row)
                                @php
                                    $id = base64_encode($row->property_id);
                                @endphp
                                <div class="investment-item">
                                    <div class="investment-item__header">
                                        <p>{{ $row->property_name }}</p>
                                    </div>
                                    <div class="investment-item__content">
                                        <div class="cont-image">
                                            <div class="cont-img-wrap">
                                                <!--<div class="badge">-->
                                                <!--    <span class="badge-txt">New</span>-->
                                                <!--</div>-->
                                                <a href="{{ route('details', ['property', $id]) }}">
                                                    <img src="{{ isset($row->images[0]->property_images_name) ? $row->images[0]->property_images_name : '' }}"
                                                        class="pro-img">
                                                    <a href="#" class="wish-link"><i class="fas fa-heart"></i> </a>
                                                </a>
                                            </div>
                                        </div>
                                        <div class="investment-item__price">
                                            <div class="investment-item__price-counter">
                                                <span>Price</span>
                                                
                                                <b> {{ ($row->offer_price > 0)? amount_double($row->offer_price): amount_double($row->property_price) }} ETH</b>
                                            </div>

                                            <a class="view_details" href="{{ route('details', ['property', $id]) }}">View Details</a>
                                        </div>
                                        <div class="investment-item__info">
                                            <!--<p>Stake DVtokens and earn stable APY </p>-->

                                        </div>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                        <!-- <a href="#" class="gallery-arrow gallery-next">
                            <i class="fa-arrow-next"></i>
                        </a> -->
                        <!-- <div class="works-title investment-title works-title_description">
                            <p>We offer holders to be the first to experience the benefits of owning DVtokens. Test our unique DeFi services first</p>
                        </div> -->
                    </div>
                </div>
                <div class="bar"></div>
            </div>
            <div id="yatch">
                <div class="bg-col">
                    <div class="section-frame">
                        <div class="works-title investment-title">
                            <h2>Yachts</h2>
                            <a href="{{ route('yachts') }}#investment" class="btn link">View more</a>
                        </div>
                        <div class="investment-list investment-list-slick">
                            @foreach ($yacht as $row)
                                @php
                                    $id = base64_encode($row->id);
                                @endphp
                                <div class="investment-item">
                                    <div class="investment-item__header">
                                        <p>{{ $row->title_en }}</p>
                                    </div>
                                    <div class="investment-item__content">
                                        <div class="cont-image">
                                            <div class="cont-img-wrap">
                                                <!--<div class="badge">-->
                                                <!--    <span class="badge-txt">New</span>-->
                                                <!--</div>-->
                                                <a href="{{ route('details', ['yacht', $id]) }}">
                                                    <img src="{{ isset($row->images[0]->property_images_name) ? $row->images[0]->property_images_name : '' }}"
                                                        class="pro-img">
                                                    <a href="#" class="wish-link"><i class="fas fa-heart"></i> </a>
                                                </a>
                                            </div>
                                        </div>
                                        <div class="investment-item__price">
                                            <div class="investment-item__price-counter">
                                                <span>Price</span>
                                                <b>{{ ($row->offer_price > 0)? amount_double($row->offer_price): amount_double($row->price) }}  ETH</b>
                                            </div>

                                            <a class="view_details" href="{{ route('details', ['yacht', $id]) }}">View Details</a>
                                        </div>
                                        <div class="investment-item__info">
                                            <!--<p>Stake DVtokens and earn stable APY </p>-->

                                        </div>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                        <!-- <div class="works-title investment-title works-title_description">
                            <p>We offer holders to be the first to experience the benefits of owning DVtokens. Test our unique DeFi services first</p>
                        </div> -->
                    </div>
                </div>
                <div class="bar"></div>
            </div>
            <div id="cars">
                <div class="bg-col">
                    <div class="section-frame">
                        <div class="works-title investment-title">
                            <h2>Cars</h2>
                            <a href="{{ route('cars') }}#investment" class="btn link">View more</a>
                        </div>
                        <div class="investment-list investment-list-slick">
                            @foreach ($cars as $row)
                                @php
                                    $id = base64_encode($row->id);
                                @endphp
                                <div class="investment-item">
                                    <div class="investment-item__header">
                                        <p>{{ $row->title_en }}</p>
                                    </div>
                                    <div class="investment-item__content">
                                        <div class="cont-image">
                                            <div class="cont-img-wrap">
                                                <!--<div class="badge">-->
                                                <!--    <span class="badge-txt">New</span>-->
                                                <!--</div>-->
                                                <a href="{{ route('details', ['car', $id]) }}">
                                                    <img src="{{ isset($row->images[0]->property_images_name) ? $row->images[0]->property_images_name : '' }}"
                                                        class="pro-img">
                                                    <a href="#" class="wish-link"><i class="fas fa-heart"></i> </a>
                                                </a>
                                            </div>
                                        </div>
                                        <div class="investment-item__price">
                                            <div class="investment-item__price-counter">
                                                <span>Price</span>
                                                <b> {{ ($row->offer_price > 0)? amount_double($row->offer_price): amount_double($row->price) }}  ETH</b>
                                            </div>

                                            <a class="view_details" href="{{ route('details', ['car', $id]) }}">View Details</a>
                                        </div>
                                        <div class="investment-item__info">
                                            <!--<p>Stake DVtokens and earn stable APY </p>-->

                                        </div>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                        <!-- <div class="works-title investment-title works-title_description">
                            <p>We offer holders to be the first to experience the benefits of owning DVtokens. Test our unique DeFi services first</p>
                        </div> -->
                    </div>
                </div>
                <div class="bar"></div>
            </div>
            <div id="watches">
                <div class="bg-col">
                    <div class="section-frame">
                        <div class="works-title investment-title">
                            <h2>Watches</h2>
                            <a href="{{ route('watches') }}#investment" class="btn link">View more</a>
                        </div>
                        <div class="investment-list investment-list-slick">
                            @foreach ($watches as $row)
                                @php
                                    $id = base64_encode($row->id);
                                @endphp
                                <div class="investment-item">
                                    <div class="investment-item__header">
                                        <p>{{ $row->title_en }}</p>
                                    </div>
                                    <div class="investment-item__content">
                                        <div class="cont-image">
                                            <div class="cont-img-wrap">
                                                {{-- <div class="badge">
                                                    <span class="badge-txt">New</span>
                                                </div> --}}
                                                <a href="{{ route('details', ['watch', $id]) }}">
                                                    <img src="{{ isset($row->images[0]->property_images_name) ? $row->images[0]->property_images_name : '' }}"
                                                        class="pro-img">
                                                    <a href="#" class="wish-link"><i class="fas fa-heart"></i> </a>
                                                </a>
                                            </div>
                                        </div>
                                        <div class="investment-item__price">
                                            <div class="investment-item__price-counter">
                                                <span>Price</span>
                                                <b> {{ ($row->offer_price > 0)? amount_double($row->offer_price): amount_double($row->price) }} ETH</b>
                                            </div>

                                            <a class="view_details" href="{{ route('details', ['watch', $id]) }}">View Details</a>
                                        </div>
                                        <div class="investment-item__info">
                                            <!--<p>Stake DVtokens and earn stable APY </p>-->

                                        </div>
                                    </div>
                                </div>
                            @endforeach

                        </div>
                        <!-- <div class="works-title investment-title works-title_description">
                            <p>We offer holders to be the first to experience the benefits of owning DVtokens. Test our unique DeFi services first</p>
                        </div> -->
                    </div>
                </div>
            </div>
                    <!-- Gateway Section -->

        <div class="gateway">
            <div class="section-frame">
                <div class="top-icon">
                    <a href="#" class="down-arrow"><img src="{{ asset('frontend') }}/images/down-sym.png" alt=""></a>
                </div>
                <div class="gateway-content">

                    <div class="gateway-vector">
                        <p class="gateway-vector__text">Cross-chain <br> DEX</p>
                        <p class="gateway-vector__text">NFT <br> Marketplace</p>
                        <p class="gateway-vector__text"></p>
                        <p class="gateway-vector__text"></p>
                        <p class="gateway-vector__text"></p>
                        <p class="gateway-vector__text">Dealzchain blockchain</p>
                        <img src="{{ asset('frontend') }}/images/gateway.png" class="gateway-photo-pc" alt="">
                        <img src="{{ asset('frontend') }}/images/gateway.png" class="gateway-photo-mob" alt="">
                    </div>
                    <div class="gateway-info">
                        <div class="page-title">
                            <h2>Dealzchain Gateway</h2>
                        </div>
                        <div class="gateway-list">
                            <!-- <h3>Multi-chain system</h3> -->
                            <div class="gateway-item">
                                <span><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""></span>
                                <p>Cross-chain DEX </p>
                            </div>
                            <div class="gateway-item">
                                <span><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""></span>
                                <p>NFT-Marketplace</p>
                            </div>
                            <div class="gateway-item">
                                <span><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""></span>
                                <p>Dealzchain blockchain</p>
                            </div>
                        </div>
                    </div>

                </div>

            </div>
        </div>

        <!-- End Gateway Section -->
            <div class="section-frame pt-5">
                <div class="top-icon">
                    <a href="#" class="down-arrow"><img src="{{ asset('frontend') }}/images/down-sym.png"
                            alt=""></a>
                </div>
                <div class="section-title">
                    <h1>Owning DVTokens</h1>
                    <p>We offer holders to be the first to experience the benefits of owning <br> DVTokens. Test our unique
                        DeFi Service first</p>
                </div>
                <div class="bg-img"></div>
            </div>
        </div>
        <div class="fea pb-5">
            <div class="container">

                <div class="row justify-content-center align-items-center">
                    <div class="col-lg-4 pb-5">
                        <div class="mx-auto">
                            <div class="section-title text-left">
                                <h1>Dealz Chain
                                    Main Features</h1>
                                <p>One of a kind SuperDApp with an abundance of features in one hollistic platform.</p>
                                <p class="colored">30+ blockchains &amp; one-click access to luxury
                                    services and NFTs</p>
                            </div>
                            <!-- <a href="#" class="finance-btn">Know More</a> -->
                            <div class="top-icon text-center">
                                <a href="#" class="down-arrow"><img
                                        src="{{ asset('frontend') }}/images/down-sym.png" alt=""></a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-8 pt-5">
                        <div class="section-frame features-main-section">
                            <div class="mobile-content-design">
                                <div class="feature-block-design feature-block-design-1">
                                    <div class="features-item-div f-1">
                                        <img src="{{ asset('frontend') }}/images/features/features-1.png" alt="">
                                        <div class="features-info">
                                            <b>Staking, Lending and <br> Borrowing</b>
                                            <p>Use your liquidity inside new financial system to increase your deposite</p>
                                        </div>
                                    </div>
                                    <div class="features-item-div f-2">
                                        <img src="{{ asset('frontend') }}/images/features/features-5.png" alt="">
                                        <div class="features-info">
                                            <b>Stable-coins Liquidity <br> Pools</b>
                                            <p>Generate passive income without any risks of volatility up two 18% APY</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="feature-block-design feature-block-design-2">
                                    <div class="features-item-div f3">
                                        <img src="{{ asset('frontend') }}/images/features/features-2.png" alt="">
                                        <div class="features-info">
                                            <b>Cross-chain Bridge <br> Aggregator</b>
                                            <p>all-in-one blockchain interoperability tool</p>
                                        </div>
                                    </div>
                                    <div class="features-item-div f4">
                                        <img src="{{ asset('frontend') }}/images/features/features-6.png" alt="">
                                        <div class="features-info">
                                            <b>Layer-2 solution for Dapp and NFT Marketplace</b>
                                            <p>Compatibility with most popular L2 solutions</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="feature-block-design feature-block-design-3">
                                    <div class="features-item-div f5">
                                        <img src="{{ asset('frontend') }}/images/features/features-3.png" alt="">
                                        <div class="features-info">
                                            <b>Web 3.0 <br> browser</b>
                                            <p>Built-in Web3 browser inside SuperDapp which will help to interact with any
                                                site which supports Web3 connection</p>
                                        </div>
                                    </div>
                                    <div class="features-item-div f6">
                                        <img src="{{ asset('frontend') }}/images/features/features-7.png" alt="">
                                        <div class="features-info">
                                            <b>Booking Partners Services in <br> the MENA Region</b>
                                            <p>We will offer users to send any popular crypto in the MENA region by ordering
                                                the most popular hotels and services</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="feature-block-design feature-block-design-4">
                                    <div class="features-item-div f7">
                                        <img src="{{ asset('frontend') }}/images/features/features-4.png" alt="">
                                        <div class="features-info">
                                            <b>NFT-Storage</b>
                                            <p>Users can operate with their NFT tokens outside any popular platform and use
                                                cold storage to be sure that only they have control over their tokens</p>
                                        </div>
                                    </div>
                                    <div class="features-item-div f8">
                                        <img src="{{ asset('frontend') }}/images/features/features-8.png" alt="">
                                        <div class="features-info">
                                            <b>Multi-chain Swap</b>
                                            <p>There is a problem related to assets and liquidity on different blockchains.
                                                We would like to offer users the functionality to swap any assets on any
                                                blockchains</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="feature-block-design feature-block-design-5">
                                    <div class="features-item-div f9">
                                        <img src="{{ asset('frontend') }}/images/features/features-9.png" alt="">
                                        <div class="features-info">
                                            <b>Multi-chain</b>
                                            <p>Interact with other blockchainsin a few click by cross-chain bridge</p>
                                        </div>
                                    </div>
                                    <div class="features-item-div f10">
                                        <img src="{{ asset('frontend') }}/images/features/features-11.png" alt="">
                                        <div class="features-info">
                                            <b>Dealzchainchain</b>
                                            <p>Developing own blockchain network which can interact in decentralized way
                                                with 1:1 backed assets on different blockchains</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="feature-block-design-full">
                                    <div class="features-item-div f11">
                                        <img src="{{ asset('frontend') }}/images/features/features-10.png" alt="">
                                        <div class="features-info">
                                            <b>Internal P2P Market: Fiat to Crypto / Crypto to Fiat</b>
                                            <p>The opportunity to exchange Fiat to Crypto and backward in a few clicks as
                                                easily as possible</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>

            </div>
        </div>
        </div>
        <div class="era pt-5">
            <div class="section-frame">
                <div class="era-content">
                    <img src="{{ asset('frontend') }}/images/era.png" class="era-photo" alt="">
                    <div class="era-info">
                        <div class="era-title">
                            <h2>Be Part of <span>The Crypto Era</span></h2>
                            <p>Buy DZC and 1000+ cryptocurrencies in cross-chain space.
                                Access, manage, and spend your funds anytime with the Dealzchain App</p>
                        </div>
                        <div class="app-link">
                            <a href="#">
                                <img src="{{ asset('frontend') }}/images/app-store.png" alt="">
                            </a>
                            <a href="#">
                                <img src="{{ asset('frontend') }}/images/google-play.png" alt="">
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="mission">

            <div class="section-frame">
                <div class="section-title text-center">
                    <h1>Infrastructure Roadmap</h1>

                </div>
                <div class="row mt-5 rod-li">
                    <div class="col-lg-4">
                        <div class="inf-title">
                            <h3><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""> Q3 2022</h3>
                        </div>
                        <div class="rod">
                            <ul>
                                <li>Website Update & Security Optimization</li>
                                <li>DVInstant Buy Integration & Internal Swap</li>
                                <li>User Account & DVStaking Options:
                                    <ul>
                                        <li>Integration Ethereum, Polkadot, Polygon Matic, Tron, Solana, Metis Layer 2 Into
                                        </li>
                                        <li>DApp
                                            Token Bridge & Swap DVto Different
                                            Blockchains</li>
                                    </ul>
                                </li>
                                <li>NFT Marketplace Development</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <div class="inf-title">
                            <h3><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""> Q3 2022</h3>
                        </div>
                        <ul>
                            <li>Website Update & Security Optimization</li>
                            <li>DVInstant Buy Integration & Internal Swap</li>
                            <li>User Account & DVStaking Options:
                                <ul>
                                    <li>Integration Ethereum, Polkadot, Polygon Matic, Tron, Solana, Metis Layer 2 Into</li>
                                    <li>DApp
                                        Token Bridge & Swap DVto Different
                                        Blockchains</li>
                                </ul>
                            </li>
                            <li>NFT Marketplace Development</li>
                        </ul>
                    </div>
                    <div class="col-lg-4">
                        <div class="inf-title">
                            <h3><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""> Q3 2022</h3>
                        </div>
                        <ul>
                            <li>Website Update & Security Optimization</li>
                            <li>DVInstant Buy Integration & Internal Swap</li>
                            <li>User Account & DVStaking Options:
                                <ul>
                                    <li>Integration Ethereum, Polkadot, Polygon Matic, Tron, Solana, Metis Layer 2 Into</li>
                                    <li>DApp
                                        Token Bridge & Swap DVto Different
                                        Blockchains</li>
                                </ul>
                            </li>
                            <li>NFT Marketplace Development</li>
                        </ul>
                    </div>
                </div>

                <div class="row mt-lg-5 rod-li">
                    <div class="col-lg-4">
                        <div class="inf-title">
                            <h3><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""> Q3 2022</h3>
                        </div>
                        <ul>
                            <li>Website Update & Security Optimization</li>
                            <li>DVInstant Buy Integration & Internal Swap</li>
                            <li>User Account & DVStaking Options:
                                <ul>
                                    <li>Integration Ethereum, Polkadot, Polygon Matic, Tron, Solana, Metis Layer 2 Into</li>
                                    <li>DApp
                                        Token Bridge & Swap DVto Different
                                        Blockchains</li>
                                </ul>
                            </li>
                            <li>NFT Marketplace Development</li>
                        </ul>
                    </div>
                    <div class="col-lg-4">
                        <div class="inf-title">
                            <h3><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""> Q3 2022</h3>
                        </div>
                        <ul>
                            <li>Website Update & Security Optimization</li>
                            <li>DVInstant Buy Integration & Internal Swap</li>
                            <li>User Account & DVStaking Options:
                                <ul>
                                    <li>Integration Ethereum, Polkadot, Polygon Matic, Tron, Solana, Metis Layer 2 Into</li>
                                    <li>DApp
                                        Token Bridge & Swap DVto Different
                                        Blockchains</li>
                                </ul>
                            </li>
                            <li>NFT Marketplace Development</li>
                        </ul>
                    </div>
                    <div class="col-lg-4">
                        <div class="inf-title">
                            <h3><img src="{{ asset('frontend') }}/images/right-sym.png" alt=""> Q3 2022</h3>
                        </div>
                        <ul>
                            <li>Website Update & Security Optimization</li>
                            <li>DVInstant Buy Integration & Internal Swap</li>
                            <li>User Account & DVStaking Options:
                                <ul>
                                    <li>Integration Ethereum, Polkadot, Polygon Matic, Tron, Solana, Metis Layer 2 Into</li>
                                    <li>DApp
                                        Token Bridge & Swap DVto Different
                                        Blockchains</li>
                                </ul>
                            </li>
                            <li>NFT Marketplace Development</li>
                        </ul>
                    </div>
                </div>

            </div>

        </div>

        </div>

        </div>

        <div class="partners" style="display: none;">
            <div class="section-frame">
                <h2 class="partners-title"><span>Our Partners</span></h2>
                <div class="partners-list partners-list_pc">
                    <div class="partners-item">
                        <a href="https://inkas.ca/"> <img src="{{ asset('frontend') }}/images/partners/partners-1.png"
                                alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://www.metis.io/"> <img
                                src="{{ asset('frontend') }}/images/partners/partners-2.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://icicb.com/"> <img src="{{ asset('frontend') }}/images/partners/partners-10.png"
                                alt=""> </a>
                    </div>
                    <div class="partners-item partners-item_single">
                        <a href="https://www.stakingrewards.com/earn/Dealzchaincoin/"> <img
                                src="{{ asset('frontend') }}/images/partners/partners-3.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://www.lwkgroup.ae/"> <img
                                src="{{ asset('frontend') }}/images/partners/partners-4.png" alt=""> </a>
                    </div>
                </div>
                <div class="partners-list partners-list_pc">
                    <div class="partners-item">
                        <a href="https://nikkibeach.com/"> <img
                                src="{{ asset('frontend') }}/images/partners/partners-5.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://d-rock.eu/"> <img src="{{ asset('frontend') }}/images/partners/partners-6.png"
                                alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://bulldozer-group.com/?q=uae-en"> <img
                                src="{{ asset('frontend') }}/images/partners/partners-7.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://parusfest.com/en/"> <img
                                src="{{ asset('frontend') }}/images/partners/partners-8.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://baba-yaga.com/en/"> <img
                                src="{{ asset('frontend') }}/images/partners/partners-9.png" alt=""> </a>
                    </div>
                </div>
                <div class="partners-list partners-list_mob">
                    <div class="partners-item">
                        <a href="https://inkas.ca/"><img src="{{ asset('frontend') }}/images/partners/partners-1.png"
                                alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://www.metis.io/"><img src="{{ asset('frontend') }}/images/partners/partners-2.png"
                                alt=""> </a>
                    </div>
                    <div class="partners-item partners-item_single">
                        <a href="https://icicb.com/"><img src="{{ asset('frontend') }}/images/partners/partners-10.png"
                                alt=""> </a>
                    </div>
                    <div class="partners-item partners-item_single">
                        <a href="https://www.stakingrewards.com/earn/Dealzchaincoin/"><img
                                src="{{ asset('frontend') }}/images/partners/partners-3.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://www.lwkgroup.ae/"><img
                                src="{{ asset('frontend') }}/images/partners/partners-4.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://nikkibeach.com/"><img
                                src="{{ asset('frontend') }}/images/partners/partners-5.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://d-rock.eu/"><img src="{{ asset('frontend') }}/images/partners/partners-6.png"
                                alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://bulldozer-group.com/?q=uae-en"><img
                                src="{{ asset('frontend') }}/images/partners/partners-7.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://parusfest.com/en/"><img
                                src="{{ asset('frontend') }}/images/partners/partners-8.png" alt=""> </a>
                    </div>
                    <div class="partners-item">
                        <a href="https://baba-yaga.com/en/"><img
                                src="{{ asset('frontend') }}/images/partners/partners-9.png" alt=""> </a>
                    </div>
                </div>
            </div>
        </div>
        </div>
        </div>
    </main>
@endsection

@section('script')
@endsection
