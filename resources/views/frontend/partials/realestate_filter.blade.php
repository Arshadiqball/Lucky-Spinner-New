<div class="filter-form-design">

    <div class="side-form-heading">
        <h4>SEARCH</h4>
    </div>
    <input type="hidden" name="type" value="{{ $type }}">

    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#Make-options1">Bedroom<span
                class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="Make-options1" class="collapse">
            <input type="hidden" id="bedroom" name="bedroom" value="">
            <ul class="list-value">
                @for ($i=1;$i<10;$i++ )
                    <li data-id="{{ $i }}" class="list-items">{{ $i }}</li>
                @endfor
            </ul>
        </div>
    </div>
    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#Make-options">Bathroom<span
                class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="Make-options" class="collapse">
            <input type="hidden" id="bathroom" name="bathroom" value="">
            <ul class="list-value">
                @for ($i=1;$i<10;$i++ )
                    <li data-id="{{ $i }}" class="list-items">{{ $i }}</li>
                @endfor
            </ul>
        </div>
    </div>

    

    <!--<div class="form-grouph select-design">-->
    <!--    <button type="button" class="btn btn-primary" data-toggle="collapse"-->
    <!--        data-target="#property_status-options">property Type-->
    <!--        <span class="icn"><i class="fas fa-chevron-right"></i></span></button>-->
    <!--    <div id="property_status-options" class="collapse year_search">-->
    <!--        <input type="hidden" id="property_status" name="property_status" value="">-->
    <!--        <ul class="list-value">-->
    <!--            <li data-id="1" class="list-items">For Sale</li>-->
    <!--            <li data-id="0" class="list-items">For Rent</li>-->

    <!--        </ul>-->
    <!--    </div>-->
    <!--</div>-->
     <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse"
            data-target="#property_status-option1s">City
            <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="property_status-option1s" class="collapse year_search">
            <input type="hidden" id="city_id" name="city_id" value="">
            <ul class="list-value">
                @foreach ($city as $key => $value)
                <li data-id="{{$value->id}}" class="list-items">{{$value->city_name_en}}</li>
                @endforeach
            </ul>
        </div>
    </div>
    
   

    <div class="form-grouph advanced-accordian-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#advanced-options">Advanced
            Options <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="advanced-options" class="collapse">
            <div class="card-body">
                {{-- <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Price</b></label>
                    <input type="range" id="price_range" min="0" step="10" max="{{ $max_price_range }}" name="price_range" value="">
                </div>
                --}}
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Amenities</b></label>
                    @foreach ($amenity as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input amenity" type="checkbox"
                                name="amenity[]" value="{{ $value->amenities_id }}"
                                id="amenity{{ $key }}">
                            <label class="form-check-label"
                                for="amenity{{ $key }}">{{ $value->amenities_name }}</label>
                        </div>
                    @endforeach
                </div>
              
            </div>
        </div>
    </div>
</div>
