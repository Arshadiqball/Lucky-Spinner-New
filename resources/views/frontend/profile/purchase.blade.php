<div class="col-12 col-md-8 col-lg-9">
    <div class="my-purchase main-cont">
        @if (!$my_bookings['realestate']->count() && !$my_bookings['car']->count() && !$my_bookings['yacht']->count() && !$my_bookings['watch']->count())
        <p>No details found</p>
        @endif
        @if ($my_bookings['realestate']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Realestate</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($my_bookings['realestate'] as $row) 
                    <div class="ord-sec">
                        <div class="ord-list d-flex">
                            <div class="col-sm-3 col-12">
                                <div class="prod-img">
                                    <img src="{{isset($row->property->images->first()->property_images_name)?$row->property->images->first()->property_images_name:''}}"
                                        style="height:140px;width:380px;">
                                </div>
                            </div>
                            <div class="col-sm-6 col-12">
                                <div class="cont">
                                    <h6 class="text-charcoal mb-2 mb-md-1">
                                        <a href="#" class="text-charcoal">ID: #   {{$row->booking_code ? $row->booking_code : ''}}</a>
                                    </h6>
                                    <ul class="list-unstyled text-pebble mb-2 small">
                                        <li class="">
                                            {{$row->property ? $row->property->property_name : ''}}
                                        </li>

                                    </ul>
                                    <h6 class="text-charcoal text-left mb-0 mb-md-2 price">Price:
                                        <span>{{ $row->booking_price }} ETH</span>
                                    </h6>
                                </div>
                            </div>
                            <div class="col-12 col-md-3 hidden-sm-down">
                                <h5 class="date-time">{{ date('d M Y h:i A', strtotime($row->created_at)) }}</h5>
                                <a href="#" class="btn btn-secondary w-100 mt-1 mb-2 d-flex"><span><img
                                            src="{{ asset('frontend/images/metamask.png') }}"></span>&nbsp;
                                    <span>Metamask</span></a>
                                <a href="{{ route('my_booking_view',$row->id) }}" class="btn connect-wallet w-100">View Details</a>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif

        @if ($my_bookings['car']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Cars</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($my_bookings['car'] as $row)
                    <div class="ord-sec">
                        <div class="ord-list d-flex">
                            <div class="col-sm-3 col-12">
                                <div class="prod-img">
                                    <img src="{{ $row->car->images->first()->property_images_name }}"
                                        style="width: 100%">
                                </div>
                            </div>
                            <div class="col-sm-6 col-12">
                                <div class="cont">
                                    <h6 class="text-charcoal mb-2 mb-md-1">
                                        <a href="#" class="text-charcoal">ID: # {{ $row->booking_code }}</a>
                                    </h6>
                                    <ul class="list-unstyled text-pebble mb-2 small">
                                        <li class="">
                                            {{ $row->car->title_en }}
                                        </li>

                                    </ul>
                                    <h6 class="text-charcoal text-left mb-0 mb-md-2 price">Price:
                                        <span>{{ $row->booking_price }} ETH</span>
                                    </h6>
                                </div>
                            </div>
                            <div class="col-12 col-md-3 hidden-sm-down">
                                <h5 class="date-time">{{ date('d M Y h:i A', strtotime($row->created_at)) }}
                                </h5>
                                <a href="#" class="btn btn-secondary w-100 mt-1 mb-2 d-flex"><span><img
                                            src="{{ asset('frontend/images/metamask.png') }}"></span>&nbsp;
                                    <span>Metamask</span></a>
                                <a href="{{ route('my_booking_view',$row->id) }}" class="btn connect-wallet w-100">View Details</a>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif


        @if ($my_bookings['yacht']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Yachts</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($my_bookings['yacht'] as $row)
                    <div class="ord-sec">
                        <div class="ord-list d-flex">
                            <div class="col-sm-3 col-12">
                                <div class="prod-img">
                                    <img src="{{ $row->yacht->images->first()->property_images_name }}"
                                        style="width: 100%">
                                </div>
                            </div>
                            <div class="col-sm-6 col-12">
                                <div class="cont">
                                    <h6 class="text-charcoal mb-2 mb-md-1">
                                        <a href="#" class="text-charcoal">ID: # {{ $row->booking_code }}</a>
                                    </h6>
                                    <ul class="list-unstyled text-pebble mb-2 small">
                                        <li class="">
                                            {{ $row->yacht->title_en }}
                                        </li>

                                    </ul>
                                    <h6 class="text-charcoal text-left mb-0 mb-md-2 price">Price:
                                        <span>{{ $row->booking_price }} ETH</span>
                                    </h6>
                                </div>
                            </div>
                            <div class="col-12 col-md-3 hidden-sm-down">
                                <h5 class="date-time">{{ date('d M Y h:i A', strtotime($row->created_at)) }}
                                </h5>
                                <a href="#" class="btn btn-secondary w-100 mt-1 mb-2 d-flex"><span><img
                                            src="{{ asset('frontend/images/metamask.png') }}"></span>&nbsp;
                                    <span>Metamask</span></a>
                                <a href="{{ route('my_booking_view',$row->id) }}" class="btn connect-wallet w-100">View Details</a>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif


        @if ($my_bookings['watch']->count())
            <div class="cont mb-5">
                <h2 class="acc-title h3">Watches</h2>
                {{-- <p>There is a problem related to assets and liquidity on different blockchains. We would like to offer users the functionality to swap any assets on any blockchains...</p> --}}
            </div>
            <div class="row wish-list">
                @foreach ($my_bookings['watch'] as $row)
                    <div class="ord-sec">
                        <div class="ord-list d-flex">
                            <div class="col-sm-3 col-12">
                                <div class="prod-img">
                                    <img src="{{ $row->watch->images->first()->property_images_name }}"
                                        style="width: 100%">
                                </div>
                            </div>
                            <div class="col-sm-6 col-12">
                                <div class="cont">
                                    <h6 class="text-charcoal mb-2 mb-md-1">
                                        <a href="#" class="text-charcoal">ID: # {{ $row->booking_code }}</a>
                                    </h6>
                                    <ul class="list-unstyled text-pebble mb-2 small">
                                        <li class="">
                                            {{ $row->watch->title_en }}
                                        </li>

                                    </ul>
                                    <h6 class="text-charcoal text-left mb-0 mb-md-2 price">Price:
                                        <span>{{ $row->booking_price }} ETH</span>
                                    </h6>
                                </div>
                            </div>
                            <div class="col-12 col-md-3 hidden-sm-down">
                                <h5 class="date-time">{{ date('d M Y h:i A', strtotime($row->created_at)) }}
                                </h5>
                                <a href="#" class="btn btn-secondary w-100 mt-1 mb-2 d-flex"><span><img
                                            src="{{ asset('frontend/images/metamask.png') }}"></span>&nbsp;
                                    <span>Metamask</span></a>
                                <a href="{{ route('my_booking_view',$row->id) }}" class="btn connect-wallet w-100">View Details</a>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif



    </div>

</div>


</div>
