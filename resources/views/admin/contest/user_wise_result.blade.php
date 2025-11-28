@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">

@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>{{$page_heading}}</h3> 
            <p>Contest  : {{$contest->name}}</p>
            <p>Points : {{$points}} @if($total_rounds !=0) {{'/'.$total_rounds}}@endif</p>           
        </div>
     
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    
                    <div class="table-responsive mb-4">
                        
                        <table id="zero-config" class="table table-striped table-hover table-bordered" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Round</th>
                                    <th>Date</th>                                    
                                    
                                    <th>Result</th>
                                    <th>Points</th>
                                    <th>Wrong Selection Enabled</th>
                                    
                                </tr>
                            </thead>
                            <tbody>
                            	@for($i=1;$i<=  $total_rounds ;$i++)

                            		<tr>
                            			<td>{{$i}}</td>

                            			<td>{{$i}}</td>
                                       
                                        @if(in_array($i,$roundplays))
                                         @php 
                                        $ar = array_search($i,$roundplays); @endphp
                                       @php     $each = $result[$ar] @endphp

                                        <td>{{displayDate($each['created_at'])}}</td>                                        
                            			<td>{{strtoupper($each['user_prediction'])}}</td>
                            			<td>{{$each['points']}}</td>
                                        <td>@if($each['requested_help'] ==1){{"YES"}}@else{{'NO'}}@endif</td>
                                        @else 
                                        <td>-</td>
                                        <td>-</td>
                                        <td>-</td>
                                        <td>-</td>
                                         @endif
                            			
                                       
                                        
                            		</tr>
                            	@endfor
                           	</tbody>                   
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

@endsection

@section('footerJs')
    <script src="{{ asset('admin-assets/plugins/table/datatable/datatables.js') }}"></script>
    <script>
    
        $('#zero-config').DataTable({
            "language": {
                "paginate": { "previous": "<i class='flaticon-arrow-left-1'></i>", "next": "<i class='flaticon-arrow-right'></i>" },
                "info": "Showing page _PAGE_ of _PAGES_"
            }
        });
        
    </script>

@endsection