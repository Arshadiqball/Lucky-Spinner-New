<div class="filter-form-design">

    <div class="side-form-heading">
        <h4>SEARCH</h4>
    </div>
    <input type="hidden" name="type" value="{{ $type }}">

    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#Make-options">Engine <span
                class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="Make-options" class="collapse">
            <input type="hidden" id="make" name="make" value="">
            <ul class="list-value">
                @foreach ($car_makes as $value)
                    <li data-id="{{ $value->id }}" class="list-items">
                        {{ $value->name_en }}</li>
                @endforeach
            </ul>
        </div>
    </div>

    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#Year-options">Year <span
                class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="Year-options" class="collapse year_search">
            <input type="hidden" id="year" name="year" value="">
            <ul class="list-value">
                @foreach ($vehicle_year as $value)
                    <li data-id="{{ $value->vehicle_year }}" class="list-items">
                        {{ $value->vehicle_year }}</li>
                @endforeach
            </ul>
        </div>
    </div>

    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#seller_type-options">Seller
            Type <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="seller_type-options" class="collapse year_search">
            <input type="hidden" id="seller_type" name="seller_type" value="">
            <ul class="list-value">
                <li data-id="1" class="list-items">Owner</li>
                <li data-id="0" class="list-items">Dealer</li>

            </ul>
        </div>
    </div>

    <div class="form-grouph advanced-accordian-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#advanced-options">Advanced
            Options <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="advanced-options" class="collapse">
            <div class="card-body">
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Warranty</b></label>
                    <div class="form-check">
                        <input class="form-check-input warranty" type="checkbox" name="warranty_ids[]"
                            value="Under Warranty" id="defaulttypewarr_Under Warranty">
                        <label class="form-check-label" for="defaulttypewarr_Under Warranty">Under Warranty</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input warranty" type="checkbox" name="warranty_ids[]"
                            value="Does not apply" id="defaulttypewarr_Does not apply">
                        <label class="form-check-label" for="defaulttypewarr_Does not apply">Does not apply</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input warranty" type="checkbox" name="warranty_ids[]" value="Expired"
                            id="defaulttypewarr_Expired">
                        <label class="form-check-label" for="defaulttypewarr_Expired">Expired</label>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
