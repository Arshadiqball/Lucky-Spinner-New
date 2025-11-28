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

                             <div class="col-lg-4">
                                <label>From Date</label>
                                <input type="text" name="start_date"  id="start_date" value="@if(isset($_GET['start_date']) && $_GET['start_date']!=""){{date('d-m-Y',strtotime($_GET['start_date']))}}@endif"
                                    class="form-control basicdate"  placeholder="Enter From Date" >
                              </div>
                              <div class="col-lg-4">
                                <label>To Date</label>
                                <input type="text" name="end_date"  id="end_date" value="@if(isset($_GET['end_date']) && $_GET['end_date']!=""){{date('d-m-Y',strtotime($_GET['end_date']))}}@endif"
                                    class="form-control basicdate"  placeholder="Enter End Date" >
                              </div>
                            <div class="col-lg-4 d-flex align-items-end " style="gap:10px; flex-wrap:wrap;">
                                <input type="submit" value="Search" class="btn btn-primary m-0">
                                <a href="{{url('admin/report/winers')}}" class="btn btn-primary m-0">Clear</a>
                            </div>
                        </div>
                    </form>
                    <div class="table-responsive mb-4">
                        <table id="example" class="display" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Contest Ref</th>
                                    <th>UserID</th>
                                    <th>Contest Name</th>
                                    <th>Position</th>    
                                    <th>Customer Name</th>
                                    <th>Email</th>
                                    <th>Mobile</th>
                                    <th>Gender</th>
                                    <th>DOB</th>
                                    <td>Registration Source</td>
                                    <td>Country</td>
                                    <th>Won Amount</th>
                                    <th>Date</th>

                                </tr>
                            </thead>
                            <tbody>

                                @foreach ($list as $key =>  $row)
                                    <tr>
                                        <td>{{ $key +1 }}</td>
                                        
                                        <td>@if($row->contest){{ format_contest_ref($row->contest->contest_ref) }}@endif</td>
                                        <td>{{getUserId($row->user)}}</td>
                                        <td><a href="{{ route('admin.contest.downloadQR', ['id' => $row->contest_id])}}">@if($row->contest){{ $row->contest->name }}@endif</a></td>
                                         <td>
                                            @if($row->winner_position==1)
                                            {{'First' }}
                                            @elseif($row->winner_position==2)
                                            {{'Second'}}
                                            @else
                                            {{'Third'}}
                                            @endif
                                        </td>
                                        <td>{{ $row->user->name }}</td>
                                        <td>{{ $row->user->email }}</td>
                                        <td>{{ $row->user->dial_code.$row->user->phone_number }}</td>
                                        <td>{{$row->user->gender}}</td>
                                        <td>{{$row->user->birthday}}</td>
                                        <td> @if ( $row->user->device_type == "" )
                                                {{ 'admin' }}
                                            @else
                                                {{ $row->user->device_type }}
                                            @endif   </td>
                                            <td>{{ $row->user->countryname->country_name ?? '' }}</td>
                                        <td>{{ $row->won_amount }}</td>
                                       <td>{{ date('d M Y h:i A',strtotime($row->created_at)) }}</td>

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
               $.fn.dataTable.moment('DD MMM YYYY hh:mm A');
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
    ],
    columnDefs: [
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
