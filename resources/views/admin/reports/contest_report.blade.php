@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css">
    <!--<link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">-->
    
    
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/2.3.6/css/buttons.dataTables.min.css">
       <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.css"
       integrity="sha512-MQXduO8IQnJVq1qmySpN87QQkiR1bZHtorbJBD0tzy7/0U9+YIC93QWHeGTEoojMVHWWNkoCp8V6OzVSYrX0oQ=="
       crossorigin="anonymous" referrerpolicy="no-referrer" />
@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>{{$page_heading}} </h3>
        </div>
    </div>

    <div class="row layout-spacing ">
       
        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">

                <div class="widget-content widget-content-area">
                     <form method="get" class="mb-4">
                        <div class="row">
                            <div class="col-lg-3">
                              <label>Company</label>
                                <select class="form-control contest_status" name="company_id">
                               
                                    <option value="">Select</option>
                                        @foreach($companies as $each)
                                        <option value="{{$each->id}}" @if(isset($_GET['company_id']) && $_GET['company_id'] ==$each->id) {{'selected'}} @endif>{{$each->company_name}}</option>
                                        @endforeach
                                </select>
                            </div>
                            <div class="col-lg-3">
                              <label>Contest Status</label>
                                <select class="form-control contest_status" name="contest_status">
                                  <option value="999">Select</option>
                                    <option value="2" @if(isset($_GET['contest_status']) && $_GET['contest_status'] ==2) {{'selected'}} @endif>Completed</option>
                                    <option value="1" @if(isset($_GET['contest_status']) && $_GET['contest_status'] ==1) {{'selected'}} @endif>Live</option>
                                    <option value="0" @if(isset($_GET['contest_status']) && $_GET['contest_status'] ==0) {{'selected'}} @endif>Pending</option>


                                     <option value="3" @if(isset($_GET['contest_status']) && $_GET['contest_status'] ==3) {{'selected'}} @endif>Upcoming</option>
                                </select>
                            </div>
                             <div class="col-lg-3">
                                <label>From Date</label>
                                <input type="text" name="start_date"  id="start_date" value="@if(isset($_GET['start_date']) && $_GET['start_date']!=""){{date('d-m-Y',strtotime($_GET['start_date']))}}@endif"
                                    class="form-control basicdate"  placeholder="Enter From Date" >
                              </div>
                              <div class="col-lg-3">
                                <label>To Date</label>
                                <input type="text" name="end_date"  id="end_date" value="@if(isset($_GET['end_date']) && $_GET['end_date']!=""){{date('d-m-Y',strtotime($_GET['end_date']))}}@endif"
                                    class="form-control basicdate"  placeholder="Enter End Date" >
                              </div>
                            <div class="col-md-4 d-flex align-items-end mt-3" style="gap:10px; flex-wrap:wrap;">
                                <input type="submit" value="Search" class="btn btn-primary m-0">
                                <a href="{{url('admin/contest_report')}}" class="btn btn-primary m-0">Clear</a>
                            </div>
                        </div>
                    </form>
                    <div class="table-responsive mb-4">
                        <table id="example" class="display" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Contest Ref</th>
                                    <th>Contest Name</th>
                                    <th>Company Name</th>
                                    <th>Country</th>
                                    <th>Start Date</th>
                                    <th>Total Prize Amount</th>
                                    <th>Collected Prize Amount</th>
                                    <th>Balance Prize Amount</th>
                                    <th>Joined Users</th>
                                    <th>Winners Users</th>
                                    <th>Total Rounds</th>
                                    <th>Contest Status</th>
                                    <th>Action</th>
                                    
                                </tr>
                            </thead>
                            <tbody>
                                
                                @foreach ($list as $key =>  $row)
                                    <tr>
                                        <td>{{ $key +1 }}</td>
                                        <td>{{ format_contest_ref($row->contest_ref) }}</td>
                                        <td>{{ $row->name }}</td>
                                        <td>{{ $row->company->company_name??"" }}</td>
                                        <td>{{ $row->country->country_name??"" }}</td>
                                        <td>{{ $row->start_date }}</td>
                                        <td>{{ number_format($row->first_prize + $row->second_prize + $row->third_prize, 2) }}</td>

                                        @php
                                       
                                                    $redeemSum =     $row->winners->sum('won_amount');
                                        @endphp
                                        <td>{{ number_format($redeemSum, 2) }}</td>
                                        @php
                                            $totalPrize = $row->first_prize + $row->second_prize + $row->third_prize;
                                            $remaining = $totalPrize - $redeemSum;
                                        @endphp
                                        <td>{{ number_format(max($remaining, 0), 2) }}</td>

                                        
                                        <td>
                                        <a style="background: #2c6592;color: white;padding: 10px 15px;display: block;border-radius: 5px;font-size: 13px;" href="{{ route('admin.contest_user', $row->id) }}">
                                           Users({{ $row->joinedpeople_count }})
                                        </a>
                                         </td>
                                         <td><a style="background: #2c6592;color: white;padding: 10px 15px;display: block;border-radius: 5px;font-size: 13px;" href="{{ route('admin.contest.winners', ['id' => $row->id])}}">Winners({{ $row->winners_count }})</a></td>


                                        <!-- <td>{{ $row->first_prize }}</td>
                                        <td>{{ $row->second_prize }}</td>
                                        <td>{{ $row->third_prize }}</td> -->
                                        <td>{{ $row->rounds_count }}</td>
                                        <td> @if($row->contest_status == 2)
                                         {{'Completed'}}
                                         @elseif($row->contest_status == 1)
                                         {{'Live'}}
                                         @elseif(strtotime($row->contest_time) > strtotime(date('Y-m-dH:i:s')))
                                         {{'Upcoming'}}
                                         @else
                                         {{'Pending'}}
                                         @endif</td>
                                         <td>
                                             <a style="background: #2c6592;color: white;padding: 10px 15px;display: block;border-radius: 5px;font-size: 13px;" href="{{url('admin/report/download/'.$row->id)}}">View</a>
                                         </td>
                                       
                                    </tr>                                    
                                @endforeach                            
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


 <!-- Delete Modal -->
    <div class="modal fade" id="changeModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
        <div class="modal-dialog" role="document">
            <form method="post" class="form-validate form-delete" method="post">
                @csrf
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Amount Redeem</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        Are you sure you want to redeem status?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-danger redeem_status">Yes</button>
                    </div>
                    <input type="hidden" name="id" id="id" value="">
                    <input type="hidden" name="payment_id" id="payment_id" value="">
            </form>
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

<!-- Add these before your DataTable initialization -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.1/moment.min.js"></script>
<script src="https://cdn.datatables.net/plug-ins/1.13.4/sorting/datetime-moment.js"></script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.js"
    integrity="sha512-K/oyQtMXpxI4+K0W7H25UopjM8pzq0yrVdFdG21Fh5dBe91I40pDd9A4lzNlHPHBIP2cwZuoxaUSX0GJSObvGA=="
    crossorigin="anonymous" referrerpolicy="no-referrer"></script>

    <script>
        $(document).ready(function() {
              $.fn.dataTable.moment('DD-MM-YYYY');
    $('#example').DataTable( {
        dom: 'Blfrtip',
         lengthMenu: [ [10, 25, 50, -1], [10, 25, 50, "All"] ],
        pageLength: 10,
        order: [],
        scrollX: true,
        buttons: [
        {
            extend: 'copyHtml5',
            exportOptions: {
                columns: function (idx, data, node) {
                    return true; // export all
                }
            }
        },
        {
            extend: 'excelHtml5',
            exportOptions: {
                columns: function (idx, data, node) {
                    return true; // export all
                }
            }
        },
        {
            extend: 'pdfHtml5',
            orientation: 'landscape',
            pageSize: 'A3',
            exportOptions: {
                columns: ':visible'
            },
            customize: function (doc) {
                doc.defaultStyle.fontSize = 7;
                doc.styles.tableHeader.fontSize = 8;
                doc.styles.tableBody = {
                    alignment: 'left'
                };

                var table = doc.content.find(el => el.table);
                if (table) {
                    table.table.widths = [
                        20, 60, 40, 80, 50, 80, 100, 60, 30, 60, 70, 60, 60, 80
                    ]; // total 14 columns
                }

                doc.content[1].layout = {
                    hLineWidth: function () { return 0.5; },
                    vLineWidth: function () { return 0.5; },
                    hLineColor: function () { return '#aaa'; },
                    vLineColor: function () { return '#aaa'; },
                    paddingLeft: function () { return 4; },
                    paddingRight: function () { return 4; },
                    paddingTop: function () { return 2; },
                    paddingBottom: function () { return 2; }
                };
            }
        },
        {
            extend: 'csvHtml5',
            exportOptions: {
                columns: function (idx, data, node) {
                    return true; // export all
                }
            }
        },
        'colvis'
    ], columnDefs: [
            {
                targets: '_all', // This applies to all columns
                orderable: true  // Make every column sortable
            }
        ]
    } );
} );

       $('.redeem_amount').on('click',function(){
            
            var payid = $(this).attr('payid');
            $('#payment_id').val(payid);           
            //$("#changeModal").modal("show");

             $.ajax({
                type: 'POST',
                url: "{{ route('admin.payment.redeemed') }}",
                data: {
                    'id': payid,
                    '_token' : '{{csrf_token()}}'
                },
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            window.location.href = "{{ url('admin/payments_report') }}";
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function() {
                    toastr["error"]("Something went wrong");
                }
            });
        });

$(".basicdate").flatpickr({
        enableTime: false,
        dateFormat: "d-m-Y",
       



    });
    </script>

@endsection