@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css">
    <!--<link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">-->
    
    
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/2.3.6/css/buttons.dataTables.min.css">
       <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.css"
       integrity="sha512-MQXduO8IQnJVq1qmySpN87QQkiR1bZHtorbJBD0tzy7/0U9+YIC93QWHeGTEoojMVHWWNkoCp8V6OzVSYrX0oQ=="
       crossorigin="anonymous" referrerpolicy="no-referrer" />
       <style type="text/css">
           @media print {
           body {
              -webkit-print-color-adjust: exact;
           }
        }
       </style>
@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>Contest Report</h3>
        </div>
    </div>

    <div class="row layout-spacing">
        <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    <input type="button" onclick="printDiv('printableArea')" class="btn btn-primary m-0" value="PDF" />
                    <div id="printableArea">
                      
                        <table class="w-100">
                            <tr>
                            <td >
                                    <img src="{{ $contest->company->logo }}" class="img-fluid" style="height: 60px; width: fit-content; object-fit: cover;" />
                                </td>
                                <td class="text-right">
                                    <img src="{{ asset('') }}admin-assets/assets/img/lucky_spinner.png" class="img-fluid" style="height: 60px; width: fit-content; object-fit: cover;" />
                                </td>
                               
                                
                            </tr>
                        </table>
                        <hr style="border-top: 3px solid #000;" />

                        <div class="text-center mb-4">
                            <h4 class="font-weight-bold">"{{$contest->name}}" Competition Report</h4>
                        </div>


                        <table width="100%">
                            <tr>
                                <td colspan="1">
                                    <h6 class="mb-3">Company Refer Number : @if($contest->company){{($contest->company->unique_id)}}@endif</h6>
                                </td>
                                <td colspan="3">
                                    <h6 class="mb-3">Competition Refer Number : {{$contest->contest_ref}}</h6>
                                </td>
                            </tr>
					      	<tr>
					      		<td><h6 class="mb-3">Day : {{date('l',strtotime($contest->start_date))}}</h6></td>
					      		<td><h6 class="mb-3">Date : {{date('d-M-Y',strtotime($contest->start_date))}}</h6></td>
					      		<td><h6 class="mb-3">Time : {{date('h:i A',strtotime($contest->start_time))}}</h6></td>
					      	</tr>
					      	<tr>
					      		<td><h6 class="mb-3">Country : {{$contest->country->country_name}}</h6></td>
					      		<!-- <td><h6 class="mb-3">City : {{date('d-M-Y',strtotime($contest->start_date))}}</h6></td> -->
					      		<td><h6 class="mb-3">Location : {{$contest->location}}</h6></td>
					      	</tr>
					      	<tr>
					      		<td><h6 class="mb-4">Organizer : {{$contest->company->company_name}}</h6></td>
					      		<td><h6 class="mb-4">Round Number : {{$contest->rounds_count}}</h6></td>
					      		<td><h6 class="mb-4">Total Prize : {{config('global.default_currency_code')}} {{$contest->first_prize+$contest->second_prize+$contest->third_prize}}</h6></td>
					      	</tr>
                            <tr>
                                <td colspan="12" class="text-center">
                                    <h5 class="mb-4">Total People join the competition = {{$contest->joinedpeople_count}}</h5>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="12" class="text-center d-none">
                                   
                                    <ul class="text-center d-inline-block mb-5">
                                        <li style="float:left; margin:10px; list-style-type:none; width: fit-content;">
                                            <img style="height:40px" src="https://t3.ftcdn.net/jpg/03/47/54/84/360_F_347548443_HYyk9dgqXtDPQKiefuA87kz8HvTfkxEr.jpg" class="img-fluid mb-3" alt="">
                                            <p>{{config('global.default_currency_code')}} {{$contest->first_prize}}</p>
                                        </li>
                                        <li style="float:left; margin:10px; list-style-type:none; width: fit-content;">
                                            <img style="height:40px" src="https://t3.ftcdn.net/jpg/03/47/54/84/360_F_347548443_HYyk9dgqXtDPQKiefuA87kz8HvTfkxEr.jpg" class="img-fluid mb-3" alt="">
                                            <p>{{config('global.default_currency_code')}} {{$contest->second_prize}}</p>
                                        </li>
                                        <li style="float:left; margin:10px; list-style-type:none; width: fit-content;">
                                            <img style="height:40px" src="https://t3.ftcdn.net/jpg/03/47/54/84/360_F_347548443_HYyk9dgqXtDPQKiefuA87kz8HvTfkxEr.jpg" class="img-fluid mb-3" alt="">
                                            <p>{{config('global.default_currency_code')}} {{$contest->third_prize}}</p>
                                        </li>
                                        
                                    </ul>
                                </td>
                            </tr>
					      </table>

                          <table class="w-100">
                            <tbody>
                                <tr>
                                    <td style="width:30%">
                                        <img src="{{$contest->banner_image}}" class="img-fluid w-100" />
                                    </td>
                                    <td style="width:70%">
                                        <div class="text-center mb-4">
                                            <h5 class="mb-4">Competition Result :</h5>
                                            <ul class="d-inline-block">
                                               
                                                @foreach($contest->rounds as $round)
                                                <li style="display:block;padding:5px; list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; @if($round->result=='blue'){{'background:#2c6592; background-color:#2c6592;'}}@else{{'background:#e21c21; background-color:#e21c21;'}} @endif">{{$round->round_id}}</li>
                                                @endforeach
                                               
                                               
                                                <hr style="border-top: 3px solid #ed5736; margin-top: 14px; width: 90%; margin-left: auto; margin-right: auto;">
                                            </ul>
                                        </div>
                                        <div class="text-center">
                                            <h5 class="mb-4">Final Result Board :</h5>
                                            <div style="max-width:500px; margin: auto; border-radius: 10px; padding: 10px 10px 0 10px;   background-image: linear-gradient(to right top, #d16ba5, #c777b9, #ba83ca, #aa8fd8, #9a9ae1, #8aa7ec, #79b3f4, #69bff8, #52cffe, #41dfff, #46eefa, #5ffbf1);">
                                                <table style="width:100%; color: #fff">
                                                    <thead>
                                                        <tr>
                                                            <th>
                                                                <p>Position</p>
                                                            </th>
                                                            <th>
                                                                <p>Grand Prize</p>
                                                            </th>
                                                            <th>
                                                                <p>Winners</p>
                                                            </th>
                                                            <th>
                                                                <p>Points</p>
                                                            </th>
                                                            <th>
                                                                <p>Price for each winner</p>
                                                            </th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        @php $total_rounds = $contest->rounds->count(); @endphp
                                                        <tr>
                                                            <td><p>1</p></td>
                                                            <td><p>{{config('global.default_currency_code')}} {{$contest->first_prize}}</p></td>
                                                            <td><p>{{$contest->first_prize_winner_count}}</p></td>
                                                            <td><p>@if($contest->first_prize_winner_count > 0 ) {{$total_rounds}}@endif</p></td>
                                                            
                                                            <td><p> {{ config('global.default_currency_code') }}
                                                                    {{
                                                                        $contest->first_prize_winner_count > 0
                                                                            ? number_format($contest->first_prize / $contest->first_prize_winner_count, 2)
                                                                            : '0.00'
                                                                    }}</p>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td><p>2</p></td>
                                                            <td><p>{{config('global.default_currency_code')}} {{$contest->second_prize}}</p></td>
                                                            <td><p>{{$contest->second_prize_winner_count}}</p></td>
                                                            <td><p>@if($contest->second_prize_winner_count > 0 ) {{$total_rounds-1}}@endif</p></td>
                                                            <td><p>{{ config('global.default_currency_code') }}
                                                                    {{
                                                                        $contest->second_prize_winner_count > 0
                                                                            ? number_format($contest->second_prize / $contest->second_prize_winner_count, 2)
                                                                            : '0.00'
                                                                    }}</p>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td><p>3</p></td>
                                                            <td><p>{{config('global.default_currency_code')}} {{$contest->third_prize}}</p></td>
                                                            <td><p>{{$contest->third_prize_winner_count}}</p></td>
                                                            <td><p>@if($contest->third_prize_winner_count > 0 ) {{$total_rounds-2}}@endif</p></td>
                                                            <td><p>{{ config('global.default_currency_code') }}
                                                                    {{
                                                                        $contest->third_prize_winner_count > 0
                                                                            ? number_format($contest->third_prize / $contest->third_prize_winner_count, 2)
                                                                            : '0.00'
                                                                    }}</p></td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                          </table>

                        <!-- <p>Total People join the competition = {{$contest->joinedpeople_count}}</p> -->
                        <div class="row d-none">
                            <div class="col-lg-4">
                                <img src="{{$contest->banner_image}}" class="img-fluid w-100" />
                            </div>
                            <div class="col-md-8">
                                <div class="text-center">
                                    <h5 class="mb-4">Competition Result :</h5>
                                    <ul class="d-inline-block">
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#2c6592;">1</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#e21c21;">2</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#2c6592;">3</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#e21c21;">4</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#2c6592;">5</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#e21c21;">6</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#2c6592;">7</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#e21c21;">8</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#2c6592;">9</li>
                                        <li style="list-style:none; margin:0px 2px; float:left; width:30px; height:30px; border-radius:50rem; color:#fff; background:#e21c21;">10</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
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
        $(document).ready(function() {
    $('#example').DataTable( {
        dom: 'Bfrtip',
        buttons: [
            {
                extend: 'copyHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4,5,6,7,8,9]
                }
            },
            {
                extend: 'excelHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4,5,6,7,8,9]
                }
            },
            {
                extend: 'pdfHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4,5,6,7,8,9]
                }
            },
            {
                extend: 'csvHtml5',
                exportOptions: {
                    columns: [ 0,1, 2, 3,4,5,6,7,8,9]
                }
            },
            'colvis'
        ]
    } );
} );

      
// function printDiv(divName) {
//      var printContents = document.getElementById(divName).innerHTML;
//      var originalContents = document.body.innerHTML;


//      document.body.innerHTML = printContents;

//      window.print();

//      document.body.innerHTML = originalContents;
// }



function printDiv(divID) {  
       //Get the HTML of div  
       var divElements = document.getElementById(divID).innerHTML;  
       //Get the HTML of whole page  
       var oldPage = document.body.innerHTML;  
       //Reset the page's HTML with div's HTML only  
       document.body.innerHTML = "<html><head><title></title></head><body>" + divElements + "</body>";  
       //Print Page  
       window.print();  
       //Restore orignal HTML  
       document.body.innerHTML = oldPage;  
       //disable postback on print button  
       return false;  
          }  
    </script>

@endsection