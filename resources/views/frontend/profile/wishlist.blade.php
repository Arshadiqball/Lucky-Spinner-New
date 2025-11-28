<div class="col-12 col-md-8 col-lg-9">
    <div class="my-purchase main-cont">
        @if (!$wishlists['realestate']->count() && !$wishlists['car']->count() && !$wishlists['yacht']->count() && !$wishlists['watch']->count())
            <p>No details found</p>
        @endif
        @if ($wishlists['realestate']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Realestate</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($wishlists['realestate'] as $row)
                    <div class="investment-item col-md-4 col-12">
                        <div class="investment-item__header">
                            <p>{{ $row->property->property_name }}</p>
                            <!-- <span>New</span> -->
                        </div>
                        <div class="investment-item__content">
                            <div class="cont-image">
                                <div class="cont-img-wrap">
                                    <img src="{{ $row->property->images->first()->property_images_name }}"
                                        class="pro-img">
                                    <a href="{{ route('wishlist_remove', $row->id) }}"
                                        class="favorite-btn gredient-circle-border wish-link"><img
                                            src="{{ asset('frontend/images/fill-heart.svg') }}"></a>
                                    <!-- <a href="#" class="wish-link"><i class="fas fa-fill-heart"></i> </a>-->
                                </div>
                            </div>
                            <div class="investment-item__price">
                                <div class="investment-item__price-counter">
                                    <span class="d-flex">Price:
                                        <b>{{ $row->property->offer_price > 0 ? amount_double($row->property->offer_price) : amount_double($row->property->property_price) }}
                                            ETH</b></span>

                                </div>
                                @php
                                    $id = $row->property->property_id;
                                    $id = base64_encode($id);
                                @endphp
                                <a href="{{ route('details', ['property', $id]) }}">View Details</a>
                            </div>
                            <div class="investment-item__info">
                                <!--<p>Stake DVtokens and earn stable APY </p>-->

                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif

        @if ($wishlists['car']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Cars</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($wishlists['car'] as $row)
                    <div class="investment-item col-md-4 col-12">
                        <div class="investment-item__header">
                            <p>{{ $row->car->title_en }}</p>
                            <!-- <span>New</span> -->
                        </div>
                        <div class="investment-item__content">
                            <div class="cont-image">
                                <div class="cont-img-wrap">
                                    <img src="{{ $row->car->images->first()->property_images_name }}"
                                        class="pro-img">
                                    <a href="{{ route('wishlist_remove', $row->id) }}"
                                        class="favorite-btn gredient-circle-border wish-link"><img
                                            src="{{ asset('frontend/images/fill-heart.svg') }}"></a>
                                    <!-- <a href="#" class="wish-link"><i class="fas fa-fill-heart"></i> </a>-->
                                </div>
                            </div>
                            <div class="investment-item__price">
                                <div class="investment-item__price-counter">
                                    <span class="d-flex">Price:
                                        <b>{{ $row->car->offer_price > 0 ? amount_double($row->car->offer_price) : amount_double($row->car->price) }}
                                            ETH</b></span>

                                </div>
                               
                                <a href="{{ route('details', ['car', base64_encode($row->car->id)]) }}">View Details</a>
                            </div>
                            <div class="investment-item__info">
                                <!--<p>Stake DVtokens and earn stable APY </p>-->

                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif


        @if ($wishlists['yacht']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Yachts</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($wishlists['yacht'] as $row)
                    <div class="investment-item col-md-4 col-12">
                        <div class="investment-item__header">
                            <p>{{ $row->yacht->title_en }}</p>
                            <!-- <span>New</span> -->
                        </div>
                        <div class="investment-item__content">
                            <div class="cont-image">
                                <div class="cont-img-wrap">
                                    <img src="{{ $row->yacht->images->first()->property_images_name }}"
                                        class="pro-img">
                                    <a href="{{ route('wishlist_remove', $row->id) }}"
                                        class="favorite-btn gredient-circle-border wish-link"><img
                                            src="{{ asset('frontend/images/fill-heart.svg') }}"></a>
                                    <!-- <a href="#" class="wish-link"><i class="fas fa-fill-heart"></i> </a>-->
                                </div>
                            </div>
                            <div class="investment-item__price">
                                <div class="investment-item__price-counter">
                                    <span class="d-flex">Price:
                                        <b>{{ $row->yacht->offer_price > 0 ? amount_double($row->yacht->offer_price) : amount_double($row->yacht->price) }}
                                            ETH</b></span>

                                </div>
                               
                                <a href="{{ route('details', ['yacht', base64_encode($row->yacht->id)]) }}">View Details</a>
                            </div>
                            <div class="investment-item__info">
                                <!--<p>Stake DVtokens and earn stable APY </p>-->

                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif


        @if ($wishlists['watch']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Watches</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($wishlists['watch'] as $row)
                    <div class="investment-item col-md-4 col-12">
                        <div class="investment-item__header">
                            <p>{{ $row->watch->title_en }}</p>
                            <!-- <span>New</span> -->
                        </div>
                        <div class="investment-item__content">
                            <div class="cont-image">
                                <div class="cont-img-wrap">
                                    <img src="{{ $row->watch->images->first()->property_images_name }}"
                                        class="pro-img">
                                    <a href="{{ route('wishlist_remove', $row->id) }}"
                                        class="favorite-btn gredient-circle-border wish-link"><img
                                            src="{{ asset('frontend/images/fill-heart.svg') }}"></a>
                                    <!-- <a href="#" class="wish-link"><i class="fas fa-fill-heart"></i> </a>-->
                                </div>
                            </div>
                            <div class="investment-item__price">
                                <div class="investment-item__price-counter">
                                    <span class="d-flex">Price:
                                        <b>{{ $row->watch->offer_price > 0 ? amount_double($row->watch->offer_price) : amount_double($row->watch->price) }}
                                            ETH</b></span>

                                </div>
                                
                                <a href="{{ route('details', ['watch', base64_encode($row->watch->id)]) }}">View Details</a>
                            </div>
                            <div class="investment-item__info">
                                <!--<p>Stake DVtokens and earn stable APY </p>-->

                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif



    </div>

</div>


</div>
