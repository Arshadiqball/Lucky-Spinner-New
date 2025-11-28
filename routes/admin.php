<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/


// Admin login route
Route::get('/admin/login', 'App\Http\Controllers\Admin\LoginController@login')->name('admin.login');
Route::post('checklogin', 'App\Http\Controllers\Admin\LoginController@save')->name('admin.checklogin');
// Route::post('/admin/login', 'App\Http\Controllers\Admin\LoginController@save')->name('admin.login.save');

// Admin routes protected with authentication layer
Route::namespace('App\Http\Controllers\Admin')->prefix('admin')->middleware('admin')->name('admin.')->group(function () {


    Route::get('change-password', 'AdminController@changePassword')->name('change.password');
    Route::post('change-password', 'AdminController@changePasswordSave')->name('change.password.save');
    Route::get('logout', 'AdminController@logout')->name('logout');

    Route::get('dashboard', 'AdminController@dashboard')->name('dashboard');

    Route::get('properties', 'PropertyController@index')->name('property.list');
    Route::get('property/create', 'PropertyController@create')->name('property.add');
    Route::get('property/edit/{id}', 'PropertyController@edit')->name('property.edit');
    Route::post('property/save', 'PropertyController@saveProperty')->name('property.add_edit_save');
    Route::post('property/delete', 'PropertyController@deleteProperty')->name('property.delete');

    Route::get('property_nearby_areas', 'PropertyNearByController@index')->name('property_nearby_areas');
    Route::get('property_nearby/create', 'PropertyNearByController@create')->name('property_nearby_areas.add');
    Route::get('property_nearby/edit/{id}', 'PropertyNearByController@edit')->name('property_nearby_areas.edit');
    Route::post('property_nearby/save', 'PropertyNearByController@save')->name('property_nearby_areas.save');
    Route::post('property_nearby/delete', 'PropertyNearByController@delete')->name('property_nearby_areas.delete');

    Route::get('cities', 'CityController@index')->name('cities');
    Route::get('city/create', 'CityController@create')->name('cities.add');
    Route::get('city/edit/{id}', 'CityController@edit')->name('cities.edit');
    Route::post('city/save', 'CityController@save')->name('cities.save');
    Route::post('city/delete', 'CityController@delete')->name('cities.delete');

    Route::get('areas', 'AreaController@index')->name('areas');
    Route::get('area/create', 'AreaController@create')->name('areas.add');
    Route::get('area/edit/{id}', 'AreaController@edit')->name('areas.edit');
    Route::post('area/save', 'AreaController@save')->name('areas.save');
    Route::post('area/delete', 'AreaController@delete')->name('areas.delete');

    Route::post('property/get/images', 'PropertyController@properImages')->name('property.images');
    Route::post('property/delete/image', 'PropertyController@properDeleteImage')->name('property.delete.image');
    Route::post('property/image/order/change', 'PropertyController@imageOrderChange')->name('property.image.order.change');
    Route::post('property/image/upload', 'PropertyController@propertyImageUpload')->name('property.image.upload');

    Route::get('categories', 'CategoryController@index')->name('category');
    Route::get('category/create', 'CategoryController@create')->name('category.add');
    Route::get('category/edit/{id}', 'CategoryController@edit')->name('category.edit');
    Route::post('category/save', 'CategoryController@save')->name('category.save');
    Route::post('category/delete', 'CategoryController@delete')->name('category.delete');

    Route::get('property_types', 'PropertyTypeController@index')->name('property_types');
    Route::get('type/create', 'PropertyTypeController@create')->name('property_types.add');
    Route::get('type/edit/{id}', 'PropertyTypeController@edit')->name('property_types.edit');
    Route::post('type/save', 'PropertyTypeController@save')->name('property_types.save');
    Route::post('type/delete', 'PropertyTypeController@delete')->name('property_types.delete');


    Route::get('service_types', 'ServiceTypeController@index')->name('service_types');
    Route::get('service_type/create', 'ServiceTypeController@create')->name('service_types.add');
    Route::get('service_type/edit/{id}', 'ServiceTypeController@edit')->name('service_types.edit');
    Route::post('service_type/save', 'ServiceTypeController@save')->name('service_types.save');
    Route::post('service_type/delete', 'ServiceTypeController@delete')->name('service_types.delete');

    Route::get('services', 'ServiceController@index')->name('services');
    Route::get('service/create', 'ServiceController@create')->name('services.add');
    Route::get('service/edit/{id}', 'ServiceController@edit')->name('services.edit');
    Route::post('service/save', 'ServiceController@save')->name('services.save');
    Route::post('service/delete', 'ServiceController@delete')->name('services.delete');

    Route::get('rates', 'ServiceRateController@index')->name('rates');
    Route::get('rate/create', 'ServiceRateController@create')->name('rates.add');
    Route::get('rate/edit/{id}', 'ServiceRateController@edit')->name('rates.edit');
    Route::post('rate/save', 'ServiceRateController@save')->name('rates.save');
    Route::post('rate/delete', 'ServiceRateController@delete')->name('rates.delete');

    // Route::get('property/type/list', 'PropertyTypeController@index')->name('property.type.list');
    // Route::get('property/type/create/{id}', 'PropertyTypeController@propertyTypeAddEdit')->name('property.type.add_edit');
    // Route::post('property/type/save', 'PropertyTypeController@savePropertyType')->name('property.type.add_edit_save');
    // Route::post('property/type/delete', 'PropertyTypeController@deletePropertyType')->name('property.type.delete');

    Route::get('amenities', 'AmenityController@index')->name('amenities.list');
    Route::get('amenity/create', 'AmenityController@create')->name('amenities.add');
    Route::get('amenity/edit/{id}', 'AmenityController@edit')->name('amenities.edit');
    Route::post('amenity/save', 'AmenityController@save')->name('amenities.add_edit_save');

    Route::get('videos', 'VideoController@index')->name('video.list');
    Route::get('video/create', 'VideoController@create')->name('video.add');
    Route::get('video/edit/{id}', 'VideoController@edit')->name('video.edit');
    Route::post('video/save', 'VideoController@save')->name('video.add_edit_save');
    Route::post('video/delete', 'VideoController@delete')->name('video.delete');

    Route::get('subscibed_users', 'AdminController@subscibed_users')->name('subscibed_users');
    Route::get('rating_reviews', 'AdminController@rating_reviews')->name('rating_reviews');

    Route::get('content/list', 'PagesController@contentList')->name('content.list');
    Route::get('content/create/{id}', 'PagesController@contentAddEdit')->name('content.add_edit');
    Route::post('content/save', 'PagesController@saveContent')->name('content.add_edit_save');
    Route::post('content/delete', 'PagesController@deleteContent')->name('content.delete');


    Route::get('contact_details', 'PagesController@contact_details')->name('contact_details');
    Route::post("contact_us_setting_store", "PagesController@contact_us_setting_store")->name('contact_us_setting_store');
    // Route::get('faq', 'PagesController@faq')->name('faq');

    Route::resource("faq", "FaqController");
    Route::post("faq/update/{id}", "FaqController@update")->name('admin.faq.update');
    Route::delete("faq/{id}", "FaqController@destroy")->name('admin.faq.destroy');

    Route::get('customers', 'CustomerController@index')->name('customers');
    Route::get('customers/edit/{id}', 'CustomerController@edit')->name('customers.edit');
    Route::post('customers/delete', 'CustomerController@delete')->name('customers.delete');
    Route::get('customers/view/{id}', 'CustomerController@viewCustomer')->name('customers.view');
    Route::post('customers/save', 'CustomerController@save')->name('customers.save');
    Route::get('customer_requests', 'CustomerController@customer_requests')->name('customer_requests');
    Route::get('customers/referral_list/{name?}', 'CustomerController@referral_list')->name('customers.referral_list');
    Route::get('customers/contests/{id}', 'CustomerController@contests')->name('customers.contests');
    Route::get('customers/payments/{id}', 'CustomerController@payments')->name('customers.payments');

    Route::get('inquiries', 'PagesController@contact_quries')->name('contact_quries');
    Route::get('customer_bookings', 'CustomerBookingController@index')->name('customer_bookings');
    Route::post('update_booking_status', 'CustomerBookingController@update_booking_status')->name('update_booking_status');
    Route::get('bookings/{id}', 'CustomerBookingController@view')->name('customer_bookings.view');

    Route::get('stores', 'StoreController@index')->name('stores');
    Route::get('store/create', 'StoreController@create')->name('stores.add');
    Route::get('store/edit/{id}', 'StoreController@edit')->name('stores.edit');
    Route::get('store/view/{id}', 'StoreController@view')->name('stores.view');
    Route::post('store/save', 'StoreController@save')->name('stores.save');

    Route::get('store_managers', 'StoreManagerController@index')->name('store_managers');
    Route::get('managers_staff/{id}', 'StoreManagerController@managers_staff')->name('managers_staff');

    Route::get('manager/create', 'StoreManagerController@create')->name('store_managers.add');
    Route::get('manager/edit/{id}', 'StoreManagerController@edit')->name('store_managers.edit');
    Route::get('manager/view/{id}', 'StoreManagerController@view')->name('store_managers.view');
    Route::post('manager/save', 'StoreManagerController@save')->name('store_managers.save');
    Route::post("manager/toggle_managers_status", "StoreManagerController@toggle_managers_status")->name('store_managers.toggle_managers_status');
    Route::post('manager/delete', 'StoreManagerController@delete')->name('store_managers.delete');


    Route::get('car_categories', 'VehicleCategoryController@index')->name('car_categories');
    Route::get('car_category/create', 'VehicleCategoryController@create')->name('car_categories.add');
    Route::get('car_category/edit/{id}', 'VehicleCategoryController@edit')->name('car_categories.edit');
    Route::post('car_category/save', 'VehicleCategoryController@save')->name('car_categories.save');
    Route::post('car_category/delete', 'VehicleCategoryController@delete')->name('car_categories.delete');

    Route::get('cars_list', 'CarsController@index')->name('cars');
    Route::get('car/create', 'CarsController@create')->name('cars.add');
    Route::get('car/edit/{id}', 'CarsController@edit')->name('cars.edit');
    Route::post('car/save', 'CarsController@save')->name('cars.save');
    Route::post('car/delete', 'CarsController@delete')->name('cars.delete');

    Route::get('policies', 'PoliciesController@index')->name('policies');
    Route::get('policy/create', 'PoliciesController@create')->name('policies.add');
    Route::get('policy/edit/{id}', 'PoliciesController@edit')->name('policies.edit');
    Route::post('policy/save', 'PoliciesController@save')->name('policies.save');
    Route::post('policy/delete', 'PoliciesController@delete')->name('policies.delete');

    Route::get('cms_pages', 'PagesController@index')->name('cms_pages');
    Route::get('page/create', 'PagesController@create')->name('cms_pages.add');
    Route::get('page/edit/{id}', 'PagesController@edit')->name('cms_pages.edit');
    Route::post('page/save', 'PagesController@save')->name('cms_pages.save');
    Route::post('page/delete', 'PagesController@delete')->name('cms_pages.delete');

    Route::get('pending_payments', 'ReportController@pending_payments')->name('pending_payments');
    
    Route::get('customers_report', 'ReportController@customers_report')->name('customers_report');
    
    Route::get('sales_report', 'ReportController@sales_report')->name('sales_report');
    Route::get('sales_history', 'ReportController@sales_history')->name('sales_history');
    Route::get('top_searched_properties', 'ReportController@top_searched_properties')->name('top_searched_properties');
    Route::get('top_properties', 'ReportController@top_properties')->name('top_properties');
    Route::get('top_services', 'ReportController@top_services')->name('top_services');
    Route::get('payments_report', 'ReportController@payments_report')->name('payments_report');
    Route::get('contest_report', 'ReportController@contest_report')->name('contest_report');
    Route::post('payment/redeemed', 'ReportController@redeemed')->name('payment.redeemed');
    Route::get('report/winners', 'ReportController@winners')->name('report.winners');

    Route::get('report/download/{id}', 'ReportController@contestInvoice')->name('report.contestInvoice');

    Route::get('coupons', 'DiscountCouponController@index')->name('coupons');
    Route::get('coupon/create', 'DiscountCouponController@create')->name('coupons.add');
    Route::get('coupon/edit/{id}', 'DiscountCouponController@edit')->name('coupons.edit');
    Route::post('coupon/save', 'DiscountCouponController@save')->name('coupons.save');
    Route::post('coupon/delete', 'DiscountCouponController@delete')->name('coupons.delete');



    Route::get('partner', 'PartnerController@index')->name('partner');
    Route::get('partner/create', 'PartnerController@create')->name('partner.add');
    Route::get('partner/edit/{id}', 'PartnerController@edit')->name('partner.edit');
    Route::post('partner/save', 'PartnerController@save')->name('partner.save');
    Route::post('partner/delete', 'PartnerController@delete')->name('partner.delete');



    Route::get('property_master/{type}', 'CarPropertyController@index')->name('property_master')->where('type', 'car|yacht|watch');
    Route::get('property_master/create/{type}', 'CarPropertyController@create')->name('property_master.add')->where('type', 'car|yacht|watch');;
    Route::get('property_master/edit/{type}/{id}', 'CarPropertyController@edit')->name('property_master.edit')->where('type', 'car|yacht|watch');;
    Route::post('property_master/save', 'CarPropertyController@save')->name('property_master.save');
    Route::post('property_master/delete', 'CarPropertyController@delete')->name('property_master.delete');


    Route::get('car_features', 'CarFeatureController@index')->name('car_features');
    Route::get('car_feature/create', 'CarFeatureController@create')->name('car_feature.add');
    Route::get('car_feature/edit/{id}', 'CarFeatureController@edit')->name('car_feature.edit');
    Route::post('car_feature/save', 'CarFeatureController@save')->name('car_feature.save');
    Route::post('car_feature/delete', 'CarFeatureController@delete')->name('car_feature.delete');

    Route::get('car_extras', 'CarExtrasController@index')->name('car_extras');
    Route::get('car_extra/create', 'CarExtrasController@create')->name('car_extra.add');
    Route::get('car_extra/edit/{id}', 'CarExtrasController@edit')->name('car_extra.edit');
    Route::post('car_extra/save', 'CarExtrasController@save')->name('car_extra.save');
    Route::post('car_extra/delete', 'CarExtrasController@delete')->name('car_extra.delete');


    Route::post('cars/get/images', 'CarsController@Images')->name('cars.images');
    Route::post('cars/delete/image', 'CarsController@DeleteImage')->name('cars.delete.image');
    Route::post('cars/image/order/change', 'CarsController@imageOrderChange')->name('cars.image.order.change');
    Route::post('cars/image/upload', 'CarsController@ImageUpload')->name('cars.image.upload');


    Route::get('yacht_list', 'YachtController@index')->name('yachts');
    Route::get('yacht/create', 'YachtController@create')->name('yacht.add');
    Route::get('yacht/edit/{id}', 'YachtController@edit')->name('yacht.edit');
    Route::post('yacht/save', 'YachtController@save')->name('yacht.save');
    Route::post('yacht/delete', 'YachtController@delete')->name('yacht.delete');

    Route::post('yacht/get/images', 'YachtController@Images')->name('yacht.images');
    Route::post('yacht/delete/image', 'YachtController@DeleteImage')->name('yacht.delete.image');
    Route::post('yacht/image/order/change', 'YachtController@imageOrderChange')->name('yacht.image.order.change');
    Route::post('yacht/image/upload', 'YachtController@ImageUpload')->name('yacht.image.upload');


    Route::get('watch_list', 'WatchController@index')->name('watches');
    Route::get('watch/create', 'WatchController@create')->name('watch.add');
    Route::get('watch/edit/{id}', 'WatchController@edit')->name('watch.edit');
    Route::post('watch/save', 'WatchController@save')->name('watch.save');
    Route::post('watch/delete', 'WatchController@delete')->name('watch.delete');

    Route::post('watch/get/images', 'WatchController@Images')->name('watch.images');
    Route::post('watch/delete/image', 'WatchController@DeleteImage')->name('watch.delete.image');
    Route::post('watch/image/order/change', 'WatchController@imageOrderChange')->name('watch.image.order.change');
    Route::post('watch/image/upload', 'WatchController@ImageUpload')->name('watch.image.upload');


    Route::post('cars/getModelByMake', 'CarsController@getModelByMake')->name('cars.getModelByMake');
    Route::post('cars/getCities', 'CarsController@getCities')->name('cars.getCities');



    Route::get('brands', 'BrandsController@index')->name('brands');
    Route::get('brands/create', 'BrandsController@create')->name('brands.add');
    Route::get('brands/edit/{id}', 'BrandsController@edit')->name('brands.edit');
    Route::post('brands/save', 'BrandsController@save')->name('brands.save');
    Route::post('brands/delete', 'BrandsController@delete')->name('brands.delete');


    Route::get('body_conditions', 'BodyConditionController@index')->name('body_condition');
    Route::get('body_condition/create', 'BodyConditionController@create')->name('body_condition.add');
    Route::get('body_condition/edit/{id}', 'BodyConditionController@edit')->name('body_condition.edit');
    Route::post('body_condition/save', 'BodyConditionController@save')->name('body_condition.save');
    Route::post('body_condition/delete', 'BodyConditionController@delete')->name('body_condition.delete');

    Route::get('mechanical_conditions', 'MechanicalConditionController@index')->name('mechanical_condition');
    Route::get('mechanical_condition/create', 'MechanicalConditionController@create')->name('mechanical_condition.add');
    Route::get('mechanical_condition/edit/{id}', 'MechanicalConditionController@edit')->name('mechanical_condition.edit');
    Route::post('mechanical_condition/save', 'MechanicalConditionController@save')->name('mechanical_condition.save');
    Route::post('mechanical_condition/delete', 'MechanicalConditionController@delete')->name('mechanical_condition.delete');

    Route::get('fuel_types', 'FuelTypeController@index')->name('fuel_type');
    Route::get('fuel_type/create', 'FuelTypeController@create')->name('fuel_type.add');
    Route::get('fuel_type/edit/{id}', 'FuelTypeController@edit')->name('fuel_type.edit');
    Route::post('fuel_type/save', 'FuelTypeController@save')->name('fuel_type.save');
    Route::post('fuel_type/delete', 'FuelTypeController@delete')->name('fuel_type.delete');

    Route::get('horsepowers', 'HorsepowerController@index')->name('horsepower');
    Route::get('horsepower/create', 'HorsepowerController@create')->name('horsepower.add');
    Route::get('horsepower/edit/{id}', 'HorsepowerController@edit')->name('horsepower.edit');
    Route::post('horsepower/save', 'HorsepowerController@save')->name('horsepower.save');
    Route::post('horsepower/delete', 'HorsepowerController@delete')->name('horsepower.delete');

    Route::get('colors', 'ColorController@index')->name('color');
    Route::get('color/create', 'ColorController@create')->name('color.add');
    Route::get('color/edit/{id}', 'ColorController@edit')->name('color.edit');
    Route::post('color/save', 'ColorController@save')->name('color.save');
    Route::post('color/delete', 'ColorController@delete')->name('color.delete');

    Route::get('cylinders', 'CylinderController@index')->name('cylinder');
    Route::get('cylinder/create', 'CylinderController@create')->name('cylinder.add');
    Route::get('cylinder/edit/{id}', 'CylinderController@edit')->name('cylinder.edit');
    Route::post('cylinder/save', 'CylinderController@save')->name('cylinder.save');
    Route::post('cylinder/delete', 'CylinderController@delete')->name('cylinder.delete');

    Route::get('car_specs', 'CarSpecController@index')->name('car_spec');
    Route::get('car_spec/create', 'CarSpecController@create')->name('car_spec.add');
    Route::get('car_spec/edit/{id}', 'CarSpecController@edit')->name('car_spec.edit');
    Route::post('car_spec/save', 'CarSpecController@save')->name('car_spec.save');
    Route::post('car_spec/delete', 'CarSpecController@delete')->name('car_spec.delete');

    Route::get('country', 'CountryController@index')->name('country');
    Route::get('country/create', 'CountryController@create')->name('country.add');
    Route::get('country/edit/{id}', 'CountryController@edit')->name('country.edit');
    Route::post('country/save', 'CountryController@save')->name('country.save');
    Route::post('country/delete', 'CountryController@delete')->name('country.delete');


    Route::get('vendors', 'VendorController@index')->name('vendors');
    Route::get('vendor/create', 'VendorController@create')->name('vendor.add');
    Route::get('vendor/edit/{id}', 'VendorController@edit')->name('vendor.edit');
    Route::get('vendor/view/{id}', 'VendorController@view')->name('vendor.view');
    Route::post('vendor/save', 'VendorController@save')->name('vendor.save');
    Route::post("vendor/toggle_vendors_status", "VendorController@toggle_vendors_status")->name('vendor.toggle_vendors_status');
    Route::post('vendor/delete', 'VendorController@delete')->name('vendor.delete');
    
    Route::get('models', 'ModelsController@index')->name('models');
    Route::get('models/create', 'ModelsController@create')->name('models.add');
    Route::get('models/edit/{id}', 'ModelsController@edit')->name('models.edit');
    Route::post('models/save', 'ModelsController@save')->name('models.save');
    Route::post('models/delete', 'ModelsController@delete')->name('models.delete');
    
     Route::get('banner', 'BannerController@index')->name('banner');
    Route::get('banner/create', 'BannerController@create')->name('banner.add');
    Route::get('banner/edit/{id}', 'BannerController@edit')->name('banner.edit');
    Route::post('banner/save', 'BannerController@save')->name('banner.save');
    Route::post('banner/delete', 'BannerController@delete')->name('banner.delete');
    Route::get('booking_view/{id}', 'CustomerBookingController@my_booking_view')->name('booking_view');
    
      Route::get('notifications', 'NotificationController@notifications')->name('notifications');
    Route::get('notifications/create', 'NotificationController@create')->name('notifications.add');
       Route::post('notifications/save', 'NotificationController@save')->name('notifications.save');
       Route::post('notifications/delete', 'NotificationController@delete')->name('notifications.delete');



    Route::get('contest', 'ContestController@index')->name('contest');
    
    Route::get('contest_user/{id}', 'ContestController@contest_user')->name('contest_user');
    
    Route::get('contest/create', 'ContestController@create')->name('contest.add');
    Route::get('contest/edit/{id}', 'ContestController@edit')->name('contest.edit');
    Route::post('contest/save', 'ContestController@save')->name('contest.save');
    Route::post('contest/delete', 'ContestController@delete')->name('contest.delete');
    Route::post('contest/start_round', 'ContestController@start_round')->name('contest.start_round');
    Route::get('contest/details/{id}', 'ContestController@details')->name('contest.details');
    Route::get('contest/round_results/{id}', 'ContestController@round_results')->name('contest.round_results');
    Route::get('contest/winners/{id}', 'ContestController@winners')->name('contest.winners');
    Route::post('contest/announce_result', 'ContestController@announce_result')->name('contest.announce_result');
    Route::post('contest/play_ads', 'ContestController@play_ads')->name('contest.play_ads');
    Route::post('contest/announce_final_winner', 'ContestController@announceWinner')->name('contest.announce_final_winner');
    Route::post('contest/saveCompleted', 'ContestController@saveCompleted')->name('contest.saveCompleted');

    Route::get('contest/download/{id}', 'ContestController@downloadQR')->name('contest.downloadQR');

    Route::get('contest_duplicate/{id}', 'ContestController@duplicate')->name('contest_duplicate');
   


    Route::get('company', 'CompanyController@index')->name('company');
    Route::post('company_data', 'CompanyController@getData')->name('company_data');
    Route::get('company/create', 'CompanyController@create')->name('company.create');
    Route::post('company/save', 'CompanyController@save')->name('company.save');
    Route::get('company/edit/{id}', 'CompanyController@create')->name('company.edit');
    Route::post('company/delete', 'CompanyController@delete')->name('company.delete');
    Route::post('company_change_status/{id}', 'CompanyController@changeStatus')->name('company_change_status');

    Route::get('joineduser_results/{contest_id}/{user_id}', 'ContestController@joinedResult')->name('contest.joined_results');

    Route::get('payment_methods', 'PaymentMethodController@index')->name('payment_methods');
    Route::get('payment_method/create', 'PaymentMethodController@create')->name('payment_methods.add');
    Route::post('payment_method/save', 'PaymentMethodController@save')->name('payment_methods.save');
    Route::get('payment_method/edit/{id}', 'PaymentMethodController@create')->name('payment_methods.edit');
    Route::post('payment_method/delete', 'PaymentMethodController@delete')->name('payment_methods.delete');

     Route::get('get_points', 'PointsController@index')->name('get_points');
     Route::get('get_points/add', 'PointsController@create')->name('get_points.add');
     Route::get('get_points/edit/{id}', 'PointsController@create')->name('get_points.edit');
     Route::post('get_points/save', 'PointsController@save')->name('get_points.save');
     Route::post('get_points/delete', 'PointsController@delete')->name('get_points.delete');

});
