<div class="investment-list">
    @if ($data->count())

        @foreach ($data as $row)
            @php
                $id = $type == 'property' ? $row->property_id : $row->id;
                $id = base64_encode($id);
            @endphp
            <div class="investment-item">
                <div class="investment-item__header">
                    <p>{{ $type == 'property' ? $row->property_name : $row->title_en }}
                    </p>
                    <!-- <span>New</span> -->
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
                                <!-- <a href="#" class="wish-link"><i class="fas fa-heart"></i> </a> -->
                            </a>
                        </div>
                    </div>
                    <div class="investment-item__price">
                        <div class="investment-item__price-counter">
                            <span>Price:</span>
                            <b>{{ ($type == 'property'? ($row->offer_price > 0? amount_double($row->offer_price): amount_double($row->property_price)): $row->offer_price > 0)? amount_double($row->offer_price): amount_double($row->price) }}
                                ETH</b>
                        </div>

                        <a class="view_details" style="width:150px" href="{{ route('details', [$type, $id]) }}">View Details</a>
                    </div>
                    <div class="investment-item__info">
                        <!--<p>Stake DVtokens and earn stable APY </p>-->

                    </div>
                </div>
            </div>
        @endforeach
    @else
        No record Found
    @endif

</div>

<div class="pagination-container mt-2 mb-4">
    <nav>
        {!! $data->links('frontend.partials.user_pagination') !!}
    </nav>
</div>