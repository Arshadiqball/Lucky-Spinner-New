<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\Category;
use App\Models\Area;
use App\Models\PropertyType;
use App\Models\PropertyImage;
use App\Models\RatingReview;
use App;
use DB;

class Property extends Model
{
    use HasFactory;

    protected $table = 'property';
    protected $primaryKey = 'property_id';
    public $timestamps = false;
    public function __construct()
    {
    }
    public function area()
    {
        return $this->belongsTo(Area::class, 'area_id', 'id');
    }
    public function category()
    {
        return $this->hasOne(Category::class, 'id', 'category_type');
    }

    public function propertytype()
    {
        return $this->hasOne(PropertyType::class, 'id', 'property_type');
    }
    public function images()
    {
        return $this->hasMany(PropertyImage::class, 'property_id', 'property_id')->select([DB::raw("CONCAT('".public_url()."','/',property_images_name) as property_images_name"),'property_id'])->where('property_type','property')->orderBy('sort_order','ASC');
    }
    public function rating_reviews()
    {
        return $this->hasMany(RatingReview::class, 'property_id', 'property_id');
    }
    public function customer_bookings()
    {
        return $this->hasMany(CustomerBooking::class, 'property_id', 'property_id');
    }
    public function search_history()
    {
        return $this->hasMany(SearchHistory::class, 'property_id', 'property_id');
    }

    // for front end
    static public function home($where)
    {
        $language = App::getLocale();
        $result = [];
        $name = ($language == "en") ? 'property_name' : 'property_name_ar';
        $data = Property::select('property_id','property_sqft', 'property_bathroom', 'property_bedroom', DB::raw('(select property_images_name from property_images where property_id  = property.property_id  order by property_images_id asc limit 1) as property_images_name'), 'property_price', 'offer_price', 'discount_percentage', 'property_name', 'property_name_ar')
        ->where($where)
        ->where('property_status',1)
    //    ->whereDate(DB::raw('DATE(start_date)'), '<=', date('Y-m-d'))
      //  ->whereDate(DB::raw('DATE(end_date)'), '>=', date('Y-m-d'))
        ->orderBy('property.property_id', 'desc')->get()->toArray();

        if (!empty($data)) {
            foreach ($data as $key => $row) {
                $result[$key]['property_name'] = ($language == "en") ? $row['property_name'] : $row['property_name_ar'];
                $result[$key]['image'] = public_url('uploads/property/') . $row['property_images_name'];
                $result[$key]['align'] = ($language == "en") ? 'ltr' : 'rtl';
                $result[$key]['amount'] = $row['property_price'];
                $result[$key]['offer_price'] = $row['offer_price'];
                $result[$key]['discount_percentage'] = round($row['discount_percentage']);
                $result[$key]['final_amount'] = $row['property_price']-$row['offer_price'];
                $result[$key]['bed'] = $row['property_bedroom'] . ' ' . trans('messages.bed');;
                $result[$key]['bath'] = $row['property_bathroom'] . ' ' . trans('messages.bath');;
                $result[$key]['sqft'] = $row['property_sqft'] . ' ' . trans('messages.sqft');
                $result[$key]['link']= url('detail_page/'.base64_encode($row['property_id']));
            }
        }
        
        return $result;
    }

    static function details($property_id){
        $data['property'] = Property::where('property_id','=',$property_id)->first();
        if (!$data['property']) {
            abort(404);
        }
        $data['property']->property_type=PropertyType::where('id',$data['property']->property_type)->value('name_en');
        $data['images'] = PropertyImage::where(["property_id"=> $property_id,"file_type"=>"jpg"])->orderBy('sort_order', 'asc')->get()->toArray();
        $data['video'] = PropertyImage::where(["property_id"=> $property_id,"file_type"=>"mp4"])->first();
        $data['recent'] = Property::select('*', DB::raw('(select property_images_name from property_images where property_id  = property.property_id  order by property_images_id asc limit 1) as property_images_name'))/*->whereDate(DB::raw('DATE(start_date)'), '<=', date('Y-m-d'))->whereDate(DB::raw('DATE(end_date)'), '>=', date('Y-m-d'))*/->where('property_status',1)->orderBy('property_id','DESC')->take(3)->get()->toArray();
        $data['similar'] = Property::select('*', DB::raw('(select property_images_name from property_images where property_id  = property.property_id  order by property_images_id asc limit 1) as property_images_name'))/*->whereDate(DB::raw('DATE(start_date)'), '<=', date('Y-m-d'))->whereDate(DB::raw('DATE(end_date)'), '>=', date('Y-m-d'))*/->where('property_status',1)->orderBy('property_id','DESC')->where('category_type',$data['property']->category_type)->take(3)->get()->toArray();
        $data['featured'] = Property::select('*', DB::raw('(select property_images_name from property_images where property_id  = property.property_id  order by property_images_id asc limit 1) as property_images_name'))/*->whereDate(DB::raw('DATE(start_date)'), '<=', date('Y-m-d'))->whereDate(DB::raw('DATE(end_date)'), '>=', date('Y-m-d'))*/->where('property_status',1)->orderBy('property_id','DESC')->where('featured',1)->take(4)->get()->toArray();
        //$data['images'] = PropertyImage::where("property_id", $property_id)->orderBy('sort_order', 'asc')->take(5)->get()->toArray();
        $data['reviews']=RatingReview::with('property','users')->where("property_id", $property_id)->orderBy('id', 'desc')->get();
        $amenity_arr=explode(',',$data['property']->property_amenities);
        $amenity_arr=array_values(array_unique($amenity_arr));
        $data['amenities'] = Amenity::whereIn('amenities_id',$amenity_arr)->get()->toArray();
       
        return $data;
    }

    public static function getList($where = [], $filter = [])
    {
        $pro=[];
         if (isset($filter['amenities']) && $filter['amenities']) {
                $amt = explode(",", $filter['amenities']);
               $pro= Property::join("property_amenities", 'property_amenities.property_id', '=', 'property.property_id')->whereIn('property_amenities.amenities_id', $amt)->pluck('property.property_id');
               $pro=$pro->toArray();
            }
        $properties = Property::where($where)->distinct();
        
        if (isset($filter['sort']) && $filter['sort']) {
            if ($filter['sort'] == "lth") {
                $properties->orderBy('property_price', 'asc');
            } else {
                $properties->orderBy('property_price', 'desc');
            }
        } else {
            if(isset($filter['sort_order']) && $filter['sort_order']){
                $properties->orderBy('sort_order','asc')->orderBy('property_created_date','DESC');
            }else{
                $properties->orderBy('property_created_date', 'desc');
            }            
        }
        if (!empty($filter)) {
            if (isset($filter['amenities']) && $filter['amenities']) {
                 $properties->whereIn('property.property_id',$pro);
            }
            if (!empty($filter['area_id']) && $filter['area_id']) {
                $properties->where('area_id', $filter['area_id']);
            }
            if (!empty($filter['property_status']) && $filter['property_status']) {
                $properties->where($filter['property_status'], 1);
            }
            if (!empty($filter['property_type']) && $filter['property_type']) {
                $properties->where('property_type', $filter['property_type']);
            }
            if (!empty($filter['location']) && $filter['location']) {
                $properties->where('property_location', $filter['location']);
            }
            if (!empty($filter['offers'])) {
                $properties->where('discount_percentage','>', 0);
            }
            if (!empty($filter['keyword']) && $filter['keyword']) {
                $srch = $filter['keyword'];
                $properties->whereRaw("(property_name ilike '%$srch%')");
            }
            if (isset($filter['bedrooms']) && $filter['bedrooms']) {
                $properties->where('property_bedroom', $filter['bedrooms']);
            }
            if (isset($filter['bathrooms']) && $filter['bathrooms']) {
                $properties->where('property_bathroom', $filter['bathrooms']);
            }

            if (isset($filter['min_price']) && isset($filter['max_price'])) {
                $min_price = $filter['min_price'];
                $max_price = $filter['max_price'];
                $properties->whereBetween('property_price', [$min_price, $max_price]);
            }
            if (isset($filter['min_area']) && isset($filter['max_area'])) {
                $min_area = $filter['min_area'];
                $max_area = $filter['max_area'];
                $properties->whereBetween('property.property_sqft', [$min_area, $max_area]); 
            }
            if (isset($filter['checkin']) && isset($filter['checkout'])) {
               // $properties->whereDate(DB::raw('DATE(start_date)'), '<=', $filter['checkin']);
               // $properties->whereDate(DB::raw('DATE(end_date)'), '>=', $filter['checkout']);
            }
            
            
        }
        return $properties;
    }
}
