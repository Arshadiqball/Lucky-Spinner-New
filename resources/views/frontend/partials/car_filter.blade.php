<div class="filter-form-design">

    <div class="side-form-heading">
        <h4>SEARCH</h4>
    </div>
    <div class="form-grouph select-design">
        <input type="hidden" name="type" value="{{ $type }}">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#vehicle-options">Category
            <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="vehicle-options" class="collapse">
            <input type="hidden" id="vehicle_category" name="vehicle_category" value="">
            <ul class="list-value">
                @foreach ($car_categories as $value)
                    <li data-id="{{ $value->id }}" class="list-items">
                        {{ $value->name_en }}</li>
                @endforeach
            </ul>
        </div>
    </div>
    <div class="form-grouph select-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#Make-options">Make <span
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
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#Model-options">Model <span
                class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="Model-options" class="collapse">
            <input type="hidden" id="model" name="model" value=""/>
             <ul class="list-value model">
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
    <div class="form-grouph advanced-accordian-design">
        <button type="button" class="btn btn-primary" data-toggle="collapse" data-target="#advanced-options">Advanced
            Options <span class="icn"><i class="fas fa-chevron-right"></i></span></button>
        <div id="advanced-options" class="collapse">
            <div class="card-body">

                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Doors</b></label>
                    @foreach ($doors_list as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input doors" type="checkbox" name="doors[]"
                                value="{{ $key }}" id="defaulttypedo_{{ $key }}">
                            <label class="form-check-label" for="defaulttypedo_{{ $key }}">
                                {{ $value }}</label>
                        </div>
                    @endforeach
                </div>
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>No. of Cylinders</b></label>
                    @foreach ($cylinder_list as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input cylinders" type="checkbox" name="cylinder[]"
                                value="{{ $value->id }}" id="cylinder{{ $value->id }}">
                            <label class="form-check-label" for="cylinder{{ $value->id }}">
                                {{ $value->name }}</label>
                        </div>
                    @endforeach

                </div>
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Transmission Type</b></label>
                    @foreach ($transmission_type as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input transmission" type="checkbox" name="transmission_ids[]"
                                value="{{ $value->transmission_id }}" id="transmission_id{{ $key }}">
                            <label class="form-check-label"
                                for="transmission_id{{ $key }}">{{ $value->transmission_name }}</label>
                        </div>
                    @endforeach

                </div>
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Technical Features</b></label>

                    @foreach ($car_features as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input features" type="checkbox" name="car_features[]"
                                value="{{ $value->id }}" id="car_features{{ $key }}">
                            <label class="form-check-label"
                                for="car_features{{ $key }}">{{ $value->name_en }}</label>
                        </div>
                    @endforeach
                </div>
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Extra Features</b></label>
                    @foreach ($extra_features as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input extra_features" type="checkbox" name="extra_features[]"
                                value="{{ $value->id }}" id="extra_features{{ $key }}">
                            <label class="form-check-label"
                                for="extra_features{{ $key }}">{{ $value->name_en }}</label>
                        </div>
                    @endforeach

                </div>
                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Color</b></label>
                    @foreach ($color as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input colors" type="checkbox" name="color[]"
                                value="{{ $value->id }}" id="color{{ $key }}">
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

                <div class="col-md-12 chkbox mb-3 p-0">
                    <label><b>Fuel Type</b></label>
                    @foreach ($fuel_type as $key => $value)
                        <div class="form-check">
                            <input class="form-check-input fuel_type" type="checkbox" name="fuel_type_ids[]"
                                value="{{ $value->id }}" id="fuel_type_ids{{ $key }}">
                            <label class="form-check-label"
                                for="fuel_type_ids{{ $key }}">{{ $value->name_en }}</label>
                        </div>
                    @endforeach

                </div>
            </div>
        </div>
    </div>
</div>
