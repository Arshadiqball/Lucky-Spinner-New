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
                <?php   //print_r($customers);?> 
                <div class="widget-content widget-content-area">
                   <table class=" table table-striped table-hover table-bordered no-footer">
                        <tr>
                           <td>User ID</td>
                           <td>{{getUserId($customers)}}</td>
                       </tr>
                       <tr>
                           <td>Invitation Code</td>
                           <td>{{$customers->invitation_code}}</td>
                       </tr>
                       <tr>
                           <td>Name</td>
                           <td>{{$customers->name}}</td>
                       </tr>
                       <tr>
                           <td>Email</td>
                           <td>{{$customers->user_email}}</td>
                       </tr>
                       <tr>
                           <td>Mobile</td>
                           <td>{{$customers->dial_code.$customers->phone_number}}</td>
                       </tr>
                         <tr>
                           <td>Country</td>
                           <td>@if(isset($country->country_name)){{$country->country_name}}@endif</td>
                       </tr>
                         <tr>
                           <td>Date of Birth</td>
                           <td>@if($customers->birthday){{displaydate($customers->birthday,true)}}@endif</td>
                       </tr>
                         <tr>
                           <td>Gender</td>
                           <td>{{ucfirst($customers->gender)}}</td>
                       </tr>
                         <tr>
                           <td>Registration Source</td>
                           <td> @if ( $customers->device_type == "" )
                                                {{ 'admin' }}
                                            @else
                                                {{ $customers->device_type }}
                                            @endif   </td>
                       </tr>
                       <tr>
                           <td>Current Points</td>
                           <td>{{$customers->points}}</td>
                       </tr>
                       <tr>
                           <td>Current Balance</td>
                           <td>{{$customers->wallet}}</td>
                       </tr>
                       <tr>
                           <td>Total Balance</td>
                           <td>{{$customers->total_earning}}</td>
                       </tr>
                       <tr>
                           <td>Redeem Balance</td>
                           <td>{{round($customers->total_earning-$customers->wallet,2)}}</td>
                       </tr>
                       <tr>
                           <td>Wrong Selection Enabled</td>
                           <td>{{$customers->wrong_selection_enabled==1 ? 'Yes' : 'No'}}</td>
                       </tr>
                       <tr>
                           <td>Referral Code Used for signup</td>
                           <td>{{$customers->reg_source}}</td>
                       </tr>
                       <tr>
                           <td>Total number of Competitions</td>
                           <td>{{$total_competitions_joined}}</td>
                       </tr>
                       @if($referalcodeused !=null )
                        <tr>
                             <td>Referal Code Used By</td>
                             <td>
                                @php $k = 0 ; @endphp
                                <table border="1">
                                <tr>
                                    <td></td>
                                    <td>Name</td>
                                    <td>Email</td>
                                    <td>Created At</td>
                                </tr>
                       @foreach($referalcodeused as $ech)
                        @php $k ++ ; @endphp
                            
                                <tr>
                                    <td>{{$k}}</td>
                                    <td><a href="{{url('admin/customers/view/'.$ech->id)}}">{{$ech->name}}</a></td>
                                    <td>{{$ech->email}}</td>
                                    <td>{{date('d M Y',strtotime($ech->created_at))}}</td>
                                </tr>
                           
                             
                       @endforeach
                        </table>
                       </td>
                       </tr>
                       @endif
                   </table>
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