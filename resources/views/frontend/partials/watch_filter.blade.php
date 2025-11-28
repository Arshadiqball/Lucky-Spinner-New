<div class="filter-form-design">

    <div class="side-form-heading">
        <h4>SEARCH</h4>
    </div>
    <input type="hidden" name="type" value="{{ $type }}">

    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#Make-options">Brands <span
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
        <button type="button" class="btn btn-primary" data-toggle="collapse"
            data-target="#water_resistance-options11">Styles 
            <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="water_resistance-options11" class="collapse year_search">
            <input type="hidden" id="style_id" name="style_id" value="">
            <ul class="list-value">
                 @foreach ($watch_styles as $styles)
                    <li data-id="{{ $styles->id }}" class="list-items">
                        {{ $styles->name }}</li>
                @endforeach

            </ul>
        </div>
    </div>
     <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse"
            data-target="#water_resistance-options112">Hour marker 
            <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="water_resistance-options112" class="collapse year_search">
            <input type="hidden" id="hour_marker" name="hour_marker" value="">
            <ul class="list-value">
                 @foreach ($hour_marker as $marker)
                    <li data-id="{{ $marker->id }}" class="list-items">
                        {{ $marker->name }}</li>
                @endforeach

            </ul>
        </div>
    </div>

    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse"
            data-target="#water_resistance-options">Water Resistant
            <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="water_resistance-options" class="collapse year_search">
            <input type="hidden" id="water_resistance" name="water_resistance" value="">
            <ul class="list-value">
                <li data-id="1" class="list-items">Yes</li>
                <li data-id="0" class="list-items">No</li>

            </ul>
        </div>
    </div>
    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#display_type-options">Display
            Type <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="display_type-options" class="collapse year_search">
            <input type="hidden" id="display_type" name="display_type" value="">
            <ul class="list-value">
                <li data-id="1" class="list-items">Analog</li>
                <li data-id="0" class="list-items">Digital</li>

            </ul>
        </div>
    </div>

    <div class="form-grouph advanced-accordian-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#advanced-options">Advanced
            Options <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="advanced-options" class="collapse">
            <div class="card-body">
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Color</b></label>
                    @foreach ($color as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input colors" type="checkbox"
                                name="color[]" value="{{ $value->id }}"
                                id="color{{ $key }}">
                            <label class="form-check-label"
                                for="color{{ $key }}">{{ $value->name_en }}</label>
                        </div>
                    @endforeach
                </div>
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
