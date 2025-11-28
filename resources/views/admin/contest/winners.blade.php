@extends('admin.layouts.master')
@section('headerFiles')
<link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css">
    <!--<link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">-->


    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/2.3.6/css/buttons.dataTables.min.css">
       <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.css"
       integrity="sha512-MQXduO8IQnJVq1qmySpN87QQkiR1bZHtorbJBD0tzy7/0U9+YIC93QWHeGTEoojMVHWWNkoCp8V6OzVSYrX0oQ=="
       crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">

@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>Winners</h3>            
        </div>
     
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    
                    <div class="table-responsive mb-4">
                        @if($winnerDetails->count() > 0 ) 
                            <table class="table table-striped table-hover table-bordered">
                                <tr>
                                    
                                    <td>Position</td>
                                    <td>Point</td>
                                    <td>Total users won</td>
                                    <td>Position Price</td>
                                    
                                    <td>Amount / User</td>
                                </tr>
                                @foreach($winners as $ech)
                                <tr>
                                    <td>{{winner_position($ech->winner_position)}}</td>
                                    <td>{{$ech->points}}/{{$roundscompleted}}</td>
                                    <td>{{$ech->count}}</td>
                                    <td>{{$ech->amount}}</td>
                                    
                                    <td>{{round($ech->amount/$ech->count,1)}}</td>
                                </tr> 
                                @endforeach
                            </table>
                        @endif
                        <table id="zero-config" class="table table-striped table-hover table-bordered" style="width:100%">

                            
                           
                                @if($winnerDetails->count() > 0 )
                                <thead>
                                <tr>
                                    <th>#</th>
                                    <th>UserID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Phone Number</th>
                                    <th>Gender</th>
                                    <th>DOB</th>
                                    <td>Registration Source</td>
                                    <td>Country</td>
                                    <th>Points</th>
                                    <th>Position</th>
                                    <th>Wrong Selection Used</th>
                                    
                                </tr>
                            </thead>
                                 <tbody>
                            @foreach ($winnerDetails as $key => $con)
                                <tr>
                                    <td>{{ $key +1 }}</td>
                                    <td>{{getUserId($con)}}</td>
                                    <td>{{ $con->name }}</td>
                                 
                                        <td>{{$con->email}}</td>
                                        <td>{{$con->dial_code." ".$con->phone_number}}</td>
                                        <td>{{$con->gender}}</td>
                                        <td>{{$con->birthday}}</td>
                                        <td> @if ( $con->device_type == "" )
                                                {{ 'admin' }}
                                            @else
                                                {{ $con->device_type }}
                                            @endif   </td>
                                            <td>{{$con->country_name}}</td>
                                    <td>{{ $con->points }} / {{$roundscompleted}}</td>
                                    <td>{{ winner_position($con->winner_position) }}</td>
                                    <td>@if($con->wrong_enabled==1) {{'Yes'}}@else {{'No'}}@endif</td>
                                     
                                </tr>                                    
                            @endforeach  
                             </tbody>
                            @else 
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Name</th>
                                    <th>Points</th>
                                    <th>Wrong Selection Used</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            @foreach ($result as $key => $con)
                            <tr>
                                    <td>{{ $key +1 }}</td>
                                    <td>{{ $con->name }}</td>
                                    <td>{{ $con->points }}/{{$roundscompleted}}</td>
                                    <td>@if($con->wrong_enabled==1) {{'Yes'}}@else {{'No'}}@endif</td>
                                    <td><a href="{{ url('admin/joineduser_results/'.$con->contest_id.'/'.$con->user_id)}}">View Details</a></td>
                                    
                                </tr>  
                            @endforeach
                            @endif                          
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

@endsection

@section('footerJs')
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
  <script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
    <script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.3/jquery.validate.js"></script>
    <script src="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.js') }}"></script>
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.1.3/jszip.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.js"
    integrity="sha512-K/oyQtMXpxI4+K0W7H25UopjM8pzq0yrVdFdG21Fh5dBe91I40pDd9A4lzNlHPHBIP2cwZuoxaUSX0GJSObvGA=="
    crossorigin="anonymous" referrerpolicy="no-referrer"></script>
    <script>
    <script>
    
        $('#zero-config').DataTable({
            "language": {
                "paginate": { "previous": "<i class='flaticon-arrow-left-1'></i>", "next": "<i class='flaticon-arrow-right'></i>" },
                "info": "Showing page _PAGE_ of _PAGES_"
            },
            dom: 'Bfrtip',
        buttons: [
            {
                extend: 'copyHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4]
                }
            },
            {
                extend: 'excelHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4]
                }
            },
            {
                extend: 'pdfHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4]
                }
            },
            {
                extend: 'csvHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4]
                }
            },
            'colvis'
        ]
        });
        
    </script>

@endsection