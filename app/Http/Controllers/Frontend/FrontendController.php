<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\HomeModel;
use App\Models\Property;
use App\Models\PropertyType;
use App\Models\PropertyImage;
use App\Models\VehicleCategory;
use App\Models\VehicleType;
use App\Models\CustomerBooking;
use Illuminate\Support\Str;
use Carbon\Carbon;
use App\Models\Amenity;
use App\Models\Brands;
use App\Models\Wishlist;
use App\Models\ModelType;
use App\Models\CarFeatures;
use App\Models\CarExtras;
use App\Models\Faq;
use App\Models\City;
use App\Models\Article;
use Illuminate\Support\Facades\Hash;
use DB;
use App;
use Auth;
use DateTime;
use Illuminate\Http\Request;
use App\Models\Service;
use App\Models\Area;
use App\Models\Users;
use App\Models\RatingReview;
use App\Models\Transaction;
use App\Models\ServiceType;
use App\Models\Car;
use App\Models\Watch;
use App\Models\Partner;
use App\Models\Yacht;
use Kreait\Firebase\Database;

class FrontendController extends Controller
{
    public function __construct(Database $database)
    {
        $this->database = $database;
    }
    public function index()
    {
        $data['watches'] = Watch::with(['images' => function ($q) {
            $q->where('property_type', 'watch');
        }])->where('watch.status', 1)->orderBy('id','DESC')->take(3)->get();

        $data['yacht'] = Yacht::with(['images' => function ($q) {
            $q->where('property_type', 'yacht');
        }])->where('status', 1)->orderBy('id','DESC')->take(3)->get();

        $data['cars'] = Car::with(['images' => function ($q) {
            $q->where('property_type', 'car');
        }])->where('status', 1)->orderBy('id','DESC')->take(3)->get();

        $data['property'] = Property::with(['images' => function ($q) {
            $q->where('property_type', 'property');
        }])->where('property_status', 1)->orderBy('property_id','DESC')->take(3)->get();
        $data['partners'] = Partner::where('status', 1)->get();
        return view('frontend.index', $data);
    }

    public function real_estate()
    {
        $type = 'property';
        $title = 'Real Estate';
        $url = url('realestate');
        $data = Property::with(['images' => function ($q) {
            $q->where('property_type', 'property');
        }])->where('property_status', 1)->orderBy('property_id','DESC')->distinct()->get();
        $amenity = Amenity::where("status", 1)->get();
         $city = DB::table('city')->select('city.id', 'city_name_en')->join('country','country.country_id','=','city.country_id')->where(["status" => 1, "country_status" => 1])->get();
        $max_sqft = Property::where("property_status", 1)->max('property_sqft');
        $max_price_range = Property::where("property_status", 1)->max('property_price');
        return view('frontend.listing_page', compact('city','max_sqft', 'max_price_range', 'amenity', 'data', 'type', 'title', 'url'));
    }
    public function watches()
    {
        $type = 'watch';
        $title = 'Watches';
        $url = url('watches');
        $car_makes     = Brands::where(['vehicle_type_id' => 3])->orderBy('name_en', 'asc')->get();
        $color  = DB::table('color')->where(['status' => 1])->get();
        $hour_marker = DB::table('hour_marker')->select('id','name_en as name')->where('status', 1)->get();
        $watch_styles  = DB::table('watch_styles')->select('id','name_en as name')->where('status', 1)->get();  
        $data = Watch::with(['images' => function ($q) {
            $q->where('property_type', 'watch');
        }])->where('status', 1)->orderBy('id','DESC')->distinct()->get();
        return view('frontend.listing_page', compact('car_makes', 'color', 'data', 'type', 'title', 'url','watch_styles','hour_marker'));
    }

    public function yachts()
    {
        $type = 'yacht';
        $title = 'Yachts';
        $url = url('yachts');
        $car_makes     = Brands::where(['vehicle_type_id' => 2])->orderBy('name_en', 'asc')->get();
        $vehicle_year  = DB::table('vehicle_year')->where('status', 1)->get();

        $data = Yacht::with(['images' => function ($q) {
            $q->where('property_type', 'yacht');
        }])->where('status', 1)->orderBy('id','DESC')->distinct()->get();
        return view('frontend.listing_page', compact('car_makes', 'vehicle_year', 'data', 'type', 'title', 'url'));
    }
    public function cars()
    {
        $type = 'car';
        $title = 'Cars';
        $url = url('cars');
        $data = Car::with(['images' => function ($q) {
            $q->where('property_type', 'car');
        }])->where('status', 1)->orderBy('id','DESC')->distinct()->get();


        $car_makes     = Brands::where(['vehicle_type_id' => 1])->orderBy('name_en', 'asc')->get();
        $vehicle_year  = DB::table('vehicle_year')->where('status', 1)->get();
        $color  = DB::table('color')->where(['status' => 1])->get();
        $transmission_type  = DB::table('transmission_type')->where(['transmission_language_code' => 1, 'transmission_status' => 1])->get();
        $country  = DB::table('country')->where(['country_status' => 1])->get();
        $doors_list           = ['2' => '2 door', '3' => '3 door', '4' => '4 door', '5' => '5+ door'];
       // $cylinder_list      = ['3' => '3', '4' => '4', '5' => '5', '6' => '6', '8' => '8', '10' => '10', '12' => '12'];
        $cylinder_list  = DB::table('cylinders')->select( DB::raw('CAST(name_en AS INT) AS id'),'name_en as name')->where(['status' => 1])->get();
        $seater_list         = ['2' => '2 Seats', '4' => '4 Seats', '5' => '5 Seats', '6' => '6 Seats', '8' => '8 Seats', '10' => '10 Seats', '11' => '10+ Seats'];
        $fuel_type  = DB::table('fuel_type')->where(['status' => 1])->get();
        $car_categories =  VehicleCategory::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $car_features     =  CarFeatures::where('status', 1)->orderBy('sort_order', 'desc')->get();
        $extra_features     =  CarExtras::where('status', 1)->orderBy('sort_order', 'desc')->get();
        return view('frontend.listing_page', compact(
            'data',
            'type',
            'title',
            'url',
            'car_makes',
            'vehicle_year',
            'color',
            'transmission_type',
            'country',
            'doors_list',
            'cylinder_list',
            'seater_list',
            'fuel_type',
            'car_categories',
            'car_features',
            'extra_features'
        ));
    }
    public function listing_page()
    {

        $property_types = PropertyType::orderBy('id', 'DESC')->distinct()->get();
        $location = Property::distinct()->pluck('property_location');
        $amenity = Amenity::where("status", 1)->get();
        $max_sqft = Property::where("property_status", 1)->max('property_sqft');
        $city = DB::table('city')->select('city.id', 'city_name_en')->join('country','country.country_id','=','city.country_id')->where(["status" => 1, "country_status" => 1])->get();
        $max_price_range = Property::where("property_status", 1)->max('property_price');
        $property_type = isset($_GET['property_type']) ? $_GET['property_type'] : '';
        $property_status = isset($_GET['property_status']) ? $_GET['property_status'] : '';
        $loc = isset($_GET['location']) ? $_GET['location'] : '';

        $property_statuses = array(
            'vacational_rent' => 'Vacational rent',
            'short_term_rent' => 'Short term rent',
            'recomended' => 'Recommmended',
            'luxary_house' => 'Luxury',
            // 'allow_guest'=>'Allows guest'
            'is_premium' => 'Premium',
            'featured' => 'Featured'
        );
        $offers = isset($_GET['offers']) ? $_GET['offers'] : '';
        $offers = ($loc) ? '' : $offers;
        $area_id = isset($_GET['area_id']) ? $_GET['area_id'] : '';
        $bed_rooms = isset($_GET['bedrooms']) ? $_GET['bedrooms'] : '';
        $bath_rooms = isset($_GET['bathrooms']) ? $_GET['bathrooms'] : '';
        $price_range = isset($_GET['price_range']) ? $_GET['price_range'] : '';
        $area_range = isset($_GET['area_range']) ? $_GET['area_range'] : '';
        $keyword = isset($_GET['keyword']) ? $_GET['keyword'] : '';
        $amenities = isset($_GET['amenities']) ? $_GET['amenities'] : '';
        $amenities = explode(",", $amenities);
        $amenities = array_values(array_filter($amenities));
        if (!$price_range) {
            $price_range = "0;0";
        }
        if (!$area_range) {
            $area_range = "0;0";
        }

        return view('frontend.listing_page', compact('city','area_id', 'offers', 'property_statuses', 'loc', 'property_status', 'amenities', 'keyword', 'area_range', 'price_range', 'bath_rooms', 'bed_rooms', 'location', 'property_type', 'property_types', 'amenity', 'location', 'max_sqft', 'max_price_range'));
    }

    public function get_list()
    {
        $data=[];
        if ($_GET['type'] == "car") {
            $data = Car::with(['images' => function ($q) {
                $q->where('property_type', 'car');
            }]);
            if (isset($_GET['make']) && $_GET['make'] != "") {
                $data = $data->where('make_id', $_GET['make']);
            }
            if (isset($_GET['model']) && $_GET['model'] != "") {
                $data = $data->where('model_id', $_GET['model']);
            }
            if (isset($_GET['vehicle_category']) && $_GET['vehicle_category'] != "") {
                $data = $data->where('vehicle_category', $_GET['vehicle_category']);
            }
            if (isset($_GET['year']) && $_GET['year'] != "") {
                $data = $data->where('year_of_model', $_GET['year']);
            }
            if (isset($_GET['doors']) && $_GET['doors'] != "") {
                $data = $data->whereIn('doors', $_GET['doors']);
            }
            if (isset($_GET['cylinder']) && $_GET['cylinder'] != "") {
                $data = $data->whereIn('cylinders', $_GET['cylinder']);
            }
            if (isset($_GET['transmission_ids']) && $_GET['transmission_ids'] != "") {
                $data = $data->whereIn('transmission_id', $_GET['transmission_ids']);
            }

            if (isset($_GET['color']) && $_GET['color'] != "") {
                $data = $data->whereIn('color_id', $_GET['color']);
            }
            if (isset($_GET['warranty_ids']) && $_GET['warranty_ids'] != "") {
                $data = $data->whereIn('warranty', $_GET['warranty_ids']);
            }

            if (isset($_GET['car_features']) && $_GET['car_features'] != "") {
                $car_id = DB::table('car_features_list')->whereIn('feature_id', $_GET['car_features'])->pluck('car_id');
                $data = $data->whereIn('id', $car_id);
            }
            if (isset($_GET['extra_features']) && $_GET['extra_features'] != "") {
                $car_id = DB::table('car_extras')->whereIn('extras_id', $_GET['extra_features'])->pluck('car_id');
                $data = $data->whereIn('id', $car_id);
            }
            if (isset($_GET['sort']) && $_GET['sort'] != "") {
                $sort = ($_GET['sort'] == "lth") ? 'ASC' : 'DESC';
                $data = $data->orderBy('actual_price', $sort);
               
            }
            $data = $data->where('status', 1)->orderBy('id','DESC')->distinct()->paginate(15);
        }

        if ($_GET['type'] == "yacht") {
            $data = Yacht::with(['images' => function ($q) {
                $q->where('property_type', 'yacht');
            }]);
            if (isset($_GET['make']) && $_GET['make'] != "") {
                $data = $data->where('make_id', $_GET['make']);
            }

            if (isset($_GET['seller_type']) && $_GET['seller_type'] != "") {
                $data = $data->where('seller_type', $_GET['seller_type']);
            }
            if (isset($_GET['year']) && $_GET['year'] != "") {
                $data = $data->where('year_of_model', $_GET['year']);
            }

            if (isset($_GET['warranty_ids']) && $_GET['warranty_ids'] != "") {
                $data = $data->whereIn('warranty', $_GET['warranty_ids']);
            }
            if (isset($_GET['sort']) && $_GET['sort'] != "") {
                $sort = ($_GET['sort'] == "lth") ? 'ASC' : 'DESC';
                $data = $data->orderBy('actual_price', $sort);
                
            }
            $data = $data->where('status', 1)->orderBy('id','DESC')->distinct()->paginate(15);
        }
        if ($_GET['type'] == "watch") {
            $data = Watch::with(['images' => function ($q) {
                $q->where('property_type', 'watch');
            }]);
            if (isset($_GET['make']) && $_GET['make'] != "") {
                $data = $data->where('brand_id', $_GET['make']);
            }

            if (isset($_GET['display_type']) && $_GET['display_type'] != "") {
                $data = $data->where('display_type', $_GET['display_type']);
            }
            if (isset($_GET['water_resistance']) && $_GET['water_resistance'] != "") {
                $data = $data->where('water_resistance', $_GET['water_resistance']);
            }
            if (isset($_GET['color']) && $_GET['color'] != "") {
                $data = $data->where('color_id', $_GET['color']);
            }
            if (isset($_GET['hour_marker']) && $_GET['hour_marker'] != "") {
                $data = $data->where('hour_marker', $_GET['hour_marker']);
            }
            if (isset($_GET['style_id']) && $_GET['style_id'] != "") {
                $data = $data->where('style_id', $_GET['style_id']);
            }

            if (isset($_GET['warranty_ids']) && $_GET['warranty_ids'] != "") {
                $data = $data->whereIn('warranty', $_GET['warranty_ids']);
            }
            if (isset($_GET['sort']) && $_GET['sort'] != "") {
                $sort = ($_GET['sort'] == "lth") ? 'ASC' : 'DESC';
               $data = $data->orderBy('actual_price', $sort);
               
            }
            $data = $data->where('status', 1)->orderBy('id','DESC')->distinct()->paginate(15);
        }
        if ($_GET['type'] == "property") {
            $data = Property::with(['images' => function ($q) {
                $q->where('property_type', 'property');
            }]);
            if (isset($_GET['property_status']) && $_GET['property_status'] != "") {
                $data = $data->where('property_status', $_GET['property_status']);
            }

            if (isset($_GET['bedroom']) && $_GET['bedroom'] != "") {
                $data = $data->where('property_bedroom', $_GET['bedroom']);
            }
            if (isset($_GET['bathroom']) && $_GET['bathroom'] != "") {
                $data = $data->where('property_bathroom', $_GET['bathroom']);
            }

            if (isset($_GET['city_id']) && $_GET['city_id'] != "") {
                $data = $data->where('city_id', $_GET['city_id']);
            }
            if (isset($_GET['amenity']) && $_GET['amenity']) {
                $pro = Property::join("property_amenities", 'property_amenities.property_id', '=', 'property.property_id')->whereIn('property_amenities.amenities_id', $_GET['amenity'])->pluck('property.property_id');
                $data = $data->whereIn('property.property_id', $pro);
            }
            if (isset($_GET['sort']) && $_GET['sort'] != "") {
                $sort = ($_GET['sort'] == "lth") ? 'ASC' : 'DESC';
               $data = $data->orderBy('actual_price', $sort);
               
            }
            $data = $data->where('property_status', 1)->orderBy('property_id','DESC')->distinct()->paginate(15);
        }

        $type = $_GET['type'];
        return view('frontend.list', compact('data', 'type'));
    }


    public function detail_page($type, $property_id)
    {


        if (!is_numeric($property_id)) {
            $property_id = base64_decode($property_id);
        } else {
            abort(404);
        }

        session()->put('link', url()->full());
        if ($type == "property") {
            $url = url('realestate');
            $details = Property::select(['user_id','property_id', 'property_amenities', 'property_name', 'property_price', 'offer_price', 'property_desc','latitude','longitude'])->with(['images' => function ($q) {
                $q->where('property_type', 'property');
            }])->where('property_id', $property_id)->first();
            $specifications = $this->real_estate_spec($property_id);

            $you_may_like = Property::select('property.*', 'wishlist.user_id')->with(['images' => function ($q) {
                $q->where('property_type', 'property');
            }])->leftJoin('wishlist', function ($join) {
                $join->on('wishlist.property_id', '=', 'property.property_id');
                $join->where('type', '=', 'property');
                $join->where('wishlist.user_id', '=', isset(Auth::user()->id) ? Auth::user()->id : '0');
            })->where('property_status', 1)->where('property.property_id', '!=', $property_id)->orderBy('property_id','DESC')->take(6)->get();
        } else  if ($type == "watch") {
            $url = url('watches');
            $details = Watch::select(['user_id','id', 'title_en', 'price', 'offer_price', 'description_eng as description'])->with(['images' => function ($q) {
                $q->where('property_type', 'watch');
            }])->where('id', $property_id)->first();
            $specifications = $this->watch_spec($property_id);


            $you_may_like = Watch::select('watch.*', 'wishlist.user_id')->with(['images' => function ($q) {
                $q->where('property_type', 'watch');
            }])->leftJoin('wishlist', function ($join) {
                $join->on('wishlist.property_id', '=', 'watch.id');
                $join->where('type', '=', 'watch');
                $join->where('wishlist.user_id', '=', isset(Auth::user()->id) ? Auth::user()->id : '0');
            })->where('status', 1)->where('watch.id', '!=', $property_id)->orderBy('watch.id','DESC')->take(6)->get();
        } else  if ($type == "yacht") {
            $url = url('yachts');
            $details = Yacht::select(['id','user_id', 'title_en', 'price', 'offer_price', 'description_eng as description','user_id'])->with(['images' => function ($q) {
                $q->where('property_type', 'yacht');
            }])->where('id', $property_id)->first();
            $specifications = $this->yacht_spec($property_id);

            $you_may_like = Yacht::select('yachts.*', 'wishlist.user_id')->with(['images' => function ($q) {
                $q->where('property_type', 'yacht');
            }])->leftJoin('wishlist', function ($join) {
                $join->on('wishlist.property_id', '=', 'yachts.id');
                $join->where('type', '=', 'yacht');
                $join->where('wishlist.user_id', '=', isset(Auth::user()->id) ? Auth::user()->id : '0');
            })->where('status', 1)->where('yachts.id', '!=', $property_id)->orderBy('yachts.id','DESC')->take(6)->get();
        } else  if ($type == "car") {
            $url = url('cars');
            $details = Car::select(['id','user_id', 'title_en', 'price', 'offer_price', 'description_eng as description'])->with(['images' => function ($q) {
                $q->where('property_type', 'car');
            }])->where('id', $property_id)->first();
            $specifications = $this->car_spec($property_id);


            $you_may_like = Car::select('cars.*', 'wishlist.user_id')->with(['images' => function ($q) {
                $q->where('property_type', 'car');
            }])->leftJoin('wishlist', function ($join) {
                $join->on('wishlist.property_id', '=', 'cars.id');
                $join->where('type', '=', 'car');
                $join->where('wishlist.user_id', '=', isset(Auth::user()->id) ? Auth::user()->id : '0');
            })->where('status', 1)->where('cars.id', '!=', $property_id)->orderBy('cars.id','DESC')->take(6)->get();
        } else {
            abort(404);
        }
        if ($type == "property") {
            $link = 'realestate';
        } else if ($type == "watch") {
            $link = 'watches';
        } else {
            $link = $type . 's';
        }
        if (Auth::check()) {
            $wishlist = Wishlist::where(['property_id' => $property_id, 'type' => $type, 'user_id' => Auth::user()->id])->count();
        } else {
            $wishlist = 0;
        }
        if (!empty($details)) {
            if ($details->user_id) {
                $vendor = Users::where('id', $details->user_id)->first();
                $details->seller_email = $vendor->email;
                $details->seller_phone = $vendor->phone_number;
            } else {
                $details->seller_email = '-';
                $details->seller_phone = '-';
            }
            unset($details->user_id);
        }


        return view('frontend.detail_page', compact('url', 'specifications', 'details', 'wishlist', 'type', 'you_may_like', 'link'));
    }


    function real_estate_spec($id)
    {
        $details = Property::where('property_id', $id)->first();
        if(!$details){
            return [];
        }
        $amenity_arr = explode(',', $details->property_amenities);
        $amenity_arr = array_values(array_filter($amenity_arr));
        $specifications =[];
        $spec = [];
        if(!empty($amenity_arr)){ 
        $specifications = Amenity::whereIn('amenities_id', $amenity_arr)->get();
        foreach ($specifications as $key => $row) {
            $spec['amenities'][$key + 1] = $row->amenities_name;
        }
        }else{
            $spec['amenities']=[];
        }
      
        $spec['property_details']['Property type'] = PropertyType::where('id',$details->property_type)->value('name_en')??'';;
        $spec['property_details']['Area'] = $details->property_sqft . ' sq ft';
        $spec['property_details']['Bedroom'] = ($details->property_bedroom)?(string)$details->property_bedroom:'';
        $spec['property_details']['Bathroom'] =($details->property_bathroom)?(string)$details->property_bathroom:'';
        
        return $spec;
    }
    function car_spec($id)
    {
        $spec = [];
        $doors_list           = ['2' => '2 door', '3' => '3 door', '4' => '4 door', '5' => '5+ door'];
   //     $seater_list         = ['2' => '2 Seats', '4' => '4 Seats', '5' => '5 Seats', '6' => '6 Seats', '8' => '8 Seats', '10' => '10 Seats', '11' => '10+ Seats'];


        $details = Car::where('id', $id)->first();
        $spec['Year'] = $details->year_of_model;
        $spec['Make'] = Brands::where('id', $details->make_id)->value('name_en')??'';
        $spec['Model'] = DB::table('car_models')->where('model_id', $details->model_id)->value('title')??'';
        $spec['Fuel Type'] = DB::table('fuel_type')->where('id', $details->fuel_type_id)->value('name_en')??'';
        $spec['Transmission'] = DB::table('transmission_type')->where('transmission_id', $details->transmission_id)->value('transmission_name')??'';
        $spec['Car Spec'] = DB::table('car_specs')->where('id', $details->car_spec)->value('name_en')??'';
        $spec['Body Condition']  = DB::table('body_conditions')->where(['id' => $details->body_condition_id])->value('name_en')??'';
        $spec['Mechanical Condition']  = DB::table('mechanical_condition')->where(['id' => $details->mechanical_condition_id])->value('name_en')??'';
        $spec['Color']  = DB::table('color')->where(['id' => $details->color_id])->value('name_en')??'';
        $spec['Cylinder'] = (string)$details->cylinders;
        $type = ($details->mileage_unit == 1) ? 'Km' : 'Mile';
        $spec['Mileage'] = $details->fuel_economy . ' ' . $type;
        $spec['Warranty'] = $details->warranty;
        $spec['Doors'] = isset($doors_list[$details->doors]) ? $doors_list[$details->doors] : '-';
        $spec['Seats'] = isset($seater_list[$details->seater]) ? $seater_list[$details->seater] : '-';
        $spec['Horse Power'] = DB::table('hoursepower')->where('id', $details->hoursepower)->value('name_en')??'';;
        $spec['Features']    =    CarFeatures::join('car_features_list', 'car_features_list.feature_id', '=', 'car_features.id')->where('car_id', $id)->pluck('name_en')->toArray();
        $spec['Extra Features']    =    CarExtras::join('car_extras', 'car_extras.extras_id', '=', 'extras.id')->where('car_id', $id)->pluck('name_en')->toArray();
        $spec['Features'] = implode(',', $spec['Features']);
        $spec['Extra Features'] = implode(',', $spec['Extra Features']);
        return $spec;
    }

    function yacht_spec($id)
    {
        $spec = [];
        $details = Yacht::where('id', $id)->first();
        $spec['Year'] = (string)$details->year_of_model;
        $spec['Engine'] = Brands::where('id', $details->make_id)->value('name_en')??'';;
        $spec['Condition']  = DB::table('body_conditions')->where(['id' => $details->body_condition_id])->value('name_en')??'';;
        $type = ($details->length_unit == 1) ? 'Ft' : 'Meter';
        $spec['Length'] = $details->length . ' ' . $type;
        $spec['Warranty'] = $details->warranty??'';;
        $spec['Seller Type'] = ($details->seller_type == 1) ? 'Owner' : 'Dealer';
        return $spec;
    }
    function watch_spec($id)
    {
        $spec = [];
        $details = Watch::where('id', $id)->first();
        $spec['Brand'] = Brands::where('id', $details->brand_id)->value('name_en')??'';;
        $spec['Water Resistance'] = ($details->water_resistance == 1) ? 'Yes' : 'No';
        $spec['Warranty'] = $details->warranty;
        $spec['Papers'] = ($details->papers == 1) ? 'Yes' : 'No';
        $spec['In Box'] = ($details->box == 1) ? 'Yes' : 'No';
        $spec['Display'] = ($details->display_type == 1) ? 'Analog' : 'Digital';
       // $spec['Gender'] = ($details->gender == 1) ? 'Men' : ($details->gender == 2)?'Women':'Unisex' ;
        $spec['Gender'] = ($details->gender == 1)  ? 'Men'  : (($details->gender == 2) ? 'Women' : 'Unisex');

        $spec['Color']  = DB::table('color')->where(['id' => $details->color_id])->value('name_en')??'';;
        $spec['Watch Style']  = DB::table('watch_styles')->where(['id' => $details->style_id])->value('name_en')??'';;
        $spec['Hour marker']  = DB::table('hour_marker')->where(['id' => $details->hour_marker])->value('name_en')??'';;
        return $spec;
    }
    public function services()
    {
        // $data['services'] = Service::where('status', 1)->orderBy('sort_order', 'asc')->get();

        $data['services'] = ServiceType::whereNull('parent_id')->where('status', 1)->orderBy('sort_order', 'asc')->get();

        return view('frontend.services', $data);
    }

    public function aboutus()
    {
        $data = Article::where('id', 1)->value('desc_en');
        return view('frontend.aboutus', compact('data'));
    }
    public function privacy_policy()
    {
        $title = 'Privacy Policy';
        $data = Article::where('id', 1)->value('desc_en');
        return view('frontend.cms_pages', compact('data', 'title'));
    }
    public function terms_conditions()
    {
        $title = 'Terms & Conditions';
        $data = Article::where('id', 1)->value('desc_en');
        return view('frontend.cms_pages', compact('data', 'title'));
    }
    public function user_agreement()
    {
        $title = 'User Agreement';
        $data = Article::where('id', 1)->value('desc_en');
        return view('frontend.cms_pages', compact('data', 'title'));
    }
    public function contact()
    {
        return view('frontend.contact');
    }
    public function landlord()
    {
        return view('frontend.landlord');
    }

    public function about()
    {
        return view('frontend.about');
    }

    public function checkout(Request $request)
    {
        if (!Auth::check()) {
            return redirect()->back()->with('error', 'Please login.');
        } else {
            if (Auth::user()->user_type == 'admin') {
                return redirect()->back()->with('error', 'Please login.');
            }
        }
        $request->validate([
            'property_id' => 'required',
            'type' => 'required',
        ]);

        $data['check_in'] = date('Y-m-d', strtotime($request->check_in));
        $data['check_out'] = date('Y-m-d', strtotime($request->check_out));
        $data['guest'] = $request->guest;
        $data['room'] = $request->room;
        $datetime1 = new DateTime($data['check_in']);
        $datetime2 = new DateTime($data['check_out']);
        $data['days'] = $datetime1->diff($datetime2)->format('%a');
        $data['days'] = ($data['days']) ? $data['days'] : 1;

        $booking = CustomerBooking::where(["property_id" => $request->property_id, 'type' => $request->type])->first();
        if ($booking) {
            return redirect()->back()->with('error', 'Already purchased.');
        }
        $booking = new CustomerBooking();
        $booking->user_id = Auth::user()->id;
        $booking->property_id = $request->property_id;
        $booking->name = Auth::user()->name;
        $booking->email = Auth::user()->email;
        $booking->mobile = Auth::user()->phone_number;
        $booking->type = $request->type;
        $booking->booking_price = $request->booking_price;
        $booking->status = 'open';
        $booking->booking_code   = $this->generateUniqueNumber();
        if ($booking->save()) {
            $trans = new Transaction;
            $trans->customer_booking_id = $booking->id;
            $trans->user_id = $booking->user_id;
            $trans->amount = $booking->booking_price;
            $trans->payment_status = 'unpaid';
            $trans->transaction_type = 'cash';
            $trans->payment_id = null;
            $trans->payment_response = null;
            $trans->save();
            $name=Auth::user()->name;
            $booking_code=$booking->booking_code;
            send_email(Auth::user()->email, 'Purchase successful', view('frontend.mail.success_mail', compact('name','booking_code')));
            
            //send nottification
            $users = Users::where(['id'=>Auth::user()->id])->get()->toArray();
            
            $bd_data = [];
                $push_dat= [];
                $title          = 'Order placed';
                $ntype          = 'order_placed';
                $notification_id = time();
                foreach($users as $seller){
                    $description    = 'Hi, there is a new open request for you';
                    $in_data = [
                        "title" => $title,
                        "description" => $description,
                        "notificationType" => $ntype,
                        "createdAt" => gmdate("d-m-Y H:i:s", $notification_id),
                        "request_id" => (string) $booking->id,
                        "url" => "",
                        "imageURL" => "",
                        "read" => "0",
                        "seen" => "0"
                    ];
                    if($seller['fcm_token'] != "" ){
                        $push_dat[] = $seller['fcm_token'];
                    }
                    if($seller['firebase_user_key'] != "" ){
                        $bd_data["Notifications/".$seller['firebase_user_key']."/".$notification_id] = $in_data;
                    }
                }
                if(!empty($push_dat)){
                    send_multicast_notification($push_dat,
                    [
                        "title" => $title,
                        "body" => $description,
                        "icon" => 'myicon',
                        "sound" => 'default',
                        "click_action" => "EcomNotification",
                    ],
                    [
                        "type" => $ntype,
                        "notificationID" => $notification_id,
                         "booking_id" => (string) $booking->id,// "request_id" => (string) $request_id,
                        "imageURL" => '',
                    ]);
                }
                if(!empty($bd_data)){
                    $this->database->getReference()->update($bd_data);
                }
                
            return redirect()->route('thankyou', $booking->booking_code);
        } else {
            return redirect()->back()->with('error', 'Purchase failed');
        }
    }


    function confirm(Request $request)
    {
        $check_in = date('Y-m-d', strtotime($request->check_in));
        $check_out = date('Y-m-d', strtotime($request->check_out));
        $prop = Property::where("property_id", $request->property_id)->first();
        $booking = new CustomerBooking();
        $booking->user_id = Auth::user()->id;
        $booking->property_id = $request->property_id;
        $booking->name = Auth::user()->name;
        $booking->email = Auth::user()->email;
        $booking->mobile = Auth::user()->phone_number;
        $booking->booking_start_date  = date('Y-m-d', strtotime($check_in));
        $booking->booking_end_date  = date('Y-m-d', strtotime($check_out));
        $datetime1 = new DateTime($booking->booking_start_date);
        $datetime2 = new DateTime($booking->booking_end_date);
        $interval = $datetime1->diff($datetime2);
        $booking->booking_price  = $interval->format('%a') * ($prop->property_price - $prop->offer_price);
        $booking->booking_days  =  $interval->format('%a');
        $booking->booking_code   = $this->generateUniqueNumber();
        $booking->guest_number  = $request->guest;
        $booking->rooms  = $request->room;
        $booking->service_id = 0;
        $booking->type = 'property';
        $booking->status = 'open';
        $booking->message = '';
        if ($booking->save()) {
            $trans = new Transaction;
            $trans->customer_booking_id = $booking->id;
            $trans->user_id = $booking->user_id;
            $trans->amount = $booking->booking_price;
            $trans->payment_status = 'unpaid';
            $trans->transaction_type = 'cash';
            $trans->payment_id = null;
            $trans->payment_response = null;
            $trans->save();
            return redirect()->route('thankyou', $booking->booking_code);
        } else {
            return redirect()->back()->with('error', 'Booking adding failed');
        }
    }



    public function thankyou($code)
    {
        $data = CustomerBooking::where("booking_code", "=", $code)->first();
        if (!$data) {
            abort(404);
        }

        return view('frontend.thankyou', $data);
    }

    public function add_review(Request $request)
    {
        if (!Auth::check()) {
            return redirect()->back()->with('error', 'Please login to submit your review.');
        } else {
            if (Auth::user()->user_type == 'admin') {
                return redirect()->back()->with('error', 'Please login to submit your review.');
            }
        }
        $review = RatingReview::where(["property_id" => $request->property_id, 'user_id' => Auth::user()->id])->first();
        if (!$review) {
            $review = new RatingReview;
        } else {
            return redirect()->back()->with('message', 'You have already reviewed this property.');
        }
        $review->user_id = Auth::user()->id;
        $review->property_id = $request->property_id;
        $review->ratings = $request->rating;
        $review->reviews = $request->reviews;
        if ($review->save()) {
            return redirect()->back()->with('message', 'Review added successfully');
        } else {
            return redirect()->back()->with('error', 'Review adding failed');
        }
    }
    public function add_booking_data(Request $request)
    {

        if (!Auth::check()) {

            return redirect()->back()->with('error', 'Please login.');
        } else {

            if (Auth::user()->user_type == 'admin') {
                return redirect()->back()->with('error', 'Please login.');
            }
        }

        $request->validate([
            'property_id' => 'required',
            'check_in' => 'required',
            'check_out' => 'required',
            'room' => 'required',
            'guest' => 'required',
        ]);
        $check_in = date('Y-m-d', strtotime($request->check_in));
        $check_out = date('Y-m-d', strtotime($request->check_out));
        $url = 'checkin=' . $check_in . '&checkout=' . $check_out . '&rooms=' . $request->room . '&guests=' . $request->guest . '&token=' . base64_encode($request->property_id);
        return redirect()->route('checkout?' . $url);
    }
    public function generateUniqueNumber()
    {
        do {
            $code = random_int(100000, 999999);
        } while (CustomerBooking::where("booking_code", "=", $code)->first());

        return 'DEALZ_' . $code;
    }

    public function add_wishlist(Request $request)
    {

        if (!Auth::check()) {

            return redirect()->back()->with('error', 'Please login.');
        } else {

            if (Auth::user()->user_type == 'admin') {
                return redirect()->back()->with('error', 'Please login.');
            }
        }
        $user = Auth::user();
        $wishlist   = Wishlist::where('user_id', $user->id)->where('property_id', $request->property_id)->where('type', $request->type)->get()->count();
        if ($wishlist) {
            Wishlist::where('user_id', $user->id)->where('property_id', $request->property_id)->where('type', $request->type)->delete();

            return  redirect()->back()->with('message', 'Removed from wishlist.');
        } else {
            $wishlist = new Wishlist;
            $wishlist->property_id = $request->property_id;
            $wishlist->user_id = $user->id;
            $wishlist->type = $request->type;
            $wishlist->save();
        }
        return  redirect()->back()->with('message', 'Added to wishlist.');
    }
    function forgot_password(Request $request)
    {

        if (!filter_var($request->email, FILTER_VALIDATE_EMAIL)) {
            return response()->json(['IsValid' => false, 'Message' => 'A valid email is required']);
        }
        $user = Users::where('email', $request->email)->first();
        if (is_null($user)) {
            return response()->json(['IsValid' => false, 'Message' => 'User not found']);
        } else {
            $token = Str::random(64);
            DB::table('password_reset')->insert([
                'user_id' => $user->id,
                'reset_code' => $token,
                'reset_request_date' => Carbon::now()
            ]);
            try {
                send_email($request->email, 'Forgot Password email', view('frontend.mail.password_reset_mail', compact('user', 'token')));
            } catch (\Exception $e) {
                dd($e);
            }

            return response()->json(['IsValid' => true, 'Message' => 'We have e-mailed your password reset link!']);
        }
    }
    public function reset_form($token)
    {
        $checktoken = DB::table('password_reset')->where(['reset_code' => $token])->first();
        if (!$checktoken) {
            return redirect('/')->with('error', 'Link expired');
        }
        return view('frontend.auth.reset_password', ['token' => $token]);
    }

    public function reset_password(Request $request)
    {

        $request->validate([
            'password' => 'required|confirmed',
            'password_confirmation' => 'required'
        ]);

        $updatePassword = DB::table('password_reset')->where(['reset_code' => $request->reset_token])->first();

        if (!$updatePassword) {
            return response()->json(['IsValid' => false, 'Message' => 'Invalid token!']);
        }


        $user = Users::where('id', $updatePassword->user_id)->update(['password' => Hash::make($request->password)]);
        DB::table('password_reset')->where(['user_id' => $updatePassword->user_id])->delete();
        $user = Users::where('id', $updatePassword->user_id)->first();
        $request->session()->pull("user_id");
        $request->session()->pull("user");
        $request->session()->put('user_id', $user->id);
        $request->session()->put('user', $user);

        return response()->json(['IsValid' => true, 'Message' => 'Your password has been changed!']);
    }

    public function faq()
    {
        $title = 'FAQ';
        $faq = Faq::select('title_en as title', 'desc_en as description')->where('status', 1)->get();

        return view("frontend.faq", compact('title', 'faq'));
    }

    public function getAreasFromCityid(Request $request)
    {

        $city_id = $request->city_id;
        $data = [];
        $area = areas($city_id);
        foreach ($area as $key => $row) {
            $data[$row->id] = $row->name_en;
        }
        return response()->json($data);
    }
    
      function getModelByMake(Request $request)
    {
        $record = ModelType::select('model_id', 'title')->where(["model_status" => 1, "make_id" => $request->make])->get();
        return response()->json(['status' => 1, 'data' => $record]);
    }
      function getCityByCountry(Request $request)
    {
        $record = City::select('id', 'city_name_en')->where(["status" => 1, "country_id" => $request->country_id])->get();
        return response()->json(['status' => 1, 'data' => $record]);
    }

    public function contestDetail($id)
    {
        echo $id;
    }
    public function invitationCode($code)
    {
        
        $getFriend = \App\Models\Users::where('invitation_code',trim($code))->first();
        if($getFriend != null ){
            
            echo 'success';
        } else {
            echo 'failed';
        }
    }
}
