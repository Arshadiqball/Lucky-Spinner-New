@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/jqvalidation/custom-jqBootstrapValidation.css') }}">
    <link href="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.css') }}" rel="stylesheet" type="text/css" />
    <!-- END GLOBAL MANDATORY STYLES -->    
    <style type="text/css">
        .error{
            color: red;
            display: block;
        }

    </style>
@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>{{ $page_title }}</h3>
        </div>
    </div>

    <div class="row layout-spacing ">
        @if ( session('error'))
            <div class="alert alert-danger alert-dismissable custom-danger-box" style="margin: 15px;">
                <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                <strong> {{ session('error') }} </strong>
            </div>
        @endif

        <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                
                <div class="widget-content widget-content-area">
                    <form method="post" action="{{route('admin.customers.save')}}" id="admin-form" enctype="multipart/form-data">
                        <input type="hidden" name="id" value="{{ $customers->id }}">
                        @csrf
                        <div class="row  d-flex justify-content-between align-items-center">
                            <div class="col-md-6 form-group">
                                <label>First name *</label>
                                <input type="text" name="first_name" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$customers->first_name}}" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Last name *</label>
                                <input type="text" name="last_name" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$customers->last_name}}">
                            </div>
                            <div class="col-md-2 form-group">
                                <label>Dial Code</label>
                                 <select class="custom-select" name="dial_code" id="dial_code" required>
                                        <option value="">Choose a Country</option>
                                        @foreach ($country as $row)
                                            <option value="{{ $row->country_dial_code	 }}"
                                                {{ $customers->dial_code == $row->country_dial_code	 ? 'selected' : '' }}>
                                                {{ $row->country_dial_code	 }}</option>
                                        @endforeach
                                    </select>
                                
                            </div>
                            <div class="col-md-4 form-group">
                                <label>Mobile Number  *</label>
                                <input type="number" name="phone_number" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$customers->phone_number}}" required>
                            </div>
                             <div class="col-md-6 form-group">
                                <label>Email  *</label>
                                <input type="email" name="email" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$customers->email}}" required>
                            </div>
                             <div class="col-md-6 form-group d-none">
                                <label>Wallet Address</label>
                                <input type="email" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$customers->wallet_address}}" readonly="" disabled>
                            </div>
                            
                            
                            
                            <div class="col-md-6 form-group">
                                <label>Country</label>
                                 <select class="custom-select " name="country_id" id="country_id" required>
                                        <option value="">Choose a Country</option>
                                        @foreach ($country as $row)
                                            <option value="{{ $row->country_id }}"
                                                {{ $customers->country_id == $row->country_id ? 'selected' : '' }}>
                                                {{ $row->country_name }}</option>
                                        @endforeach
                                    </select>
                                
                            </div>
                            
                            <div class=" col-md-6 form-group">
                                    <label>City</label>
                                    <select class="custom-select " name="city_id" id="city_id" required>
                                        <option value="">Choose a City</option>
                                        @if(!empty($city))
                                          @foreach ($city as $row)
                                            <option value="{{ $row->id }}"
                                                {{ $customers->city_id == $row->id ? 'selected' : '' }}>
                                                {{ $row->city_name_en }}</option>
                                        @endforeach
                                        @endif
                                        
                                    </select>
                                </div>
                                 <div class="col-md-6 form-group">
                                <label>Birthday</label>
                                <input type="date" max='{{date("Y-m-d",strtotime("-1 years"))}}' name="birthday" class="form-control jqv-input" data-jqv-required="true"
                                    value="{{$customers->birthday}}"  >
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Gender</label>
                                @foreach($gender as $k => $each)
                                <input type="radio" name="gender" value="{{$k}}" {{$customers->gender == $k ? 'checked' : ''}} id="{{$k}}">  <label for="{{$k}}">{{$each}}</label>
                                @endforeach
                            </div>
                               <div class="col-md-6 form-group">
                                <label>QR Code</label>
                                <div class="mb-3">{!! DNS2D::getBarcodeHTML('4445645656', 'QRCODE') !!}</div>
                            </div>

                            <div class="col-md-12 text-center mt-3">
                                <button type="submit" class="mt-4 btn btn-button-7">Submit</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        
    </div>

</div>

@endsection

@section('footerJs')
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.3/jquery.validate.js"></script>
<script>
 $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });
   $('#country_id').change(function() {
            var html = [];
            var country_id = $(this).children("option:selected").val();
            var url = "{{ route('admin.cars.getCities') }}";
            if (country_id != '') {
                $.ajax({
                    type: "POST",
                    url: url,
                    data: {
                        country_id: country_id
                    },
                    dataType: "json",
                    success: function(responce) {
                        var html = '<option value="">Choose City...</option>';
                        if (responce.status == 1) {
                            var data = responce.data;
                            for (var i = 0; i < data.length; i++) {
                                html += '<option value="' + data[i]['id'] + '">' + data[i][
                                    'city_name_en'
                                ] + '</option>';
                            }
                        }
                        $('#city_id').html(html);
                    },
                    error: function(error) {
                        console.log(error);
                    }
                });
            }
        });
 
</script>

@endsection