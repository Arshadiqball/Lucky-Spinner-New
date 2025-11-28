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
            <h3>{{$page_heading}}</h3>
        </div>
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
                    @if ( session('message'))
            <div class="alert alert-success alert-dismissable custom-success-box" style="margin: 15px;">
                <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                <strong> {{ session('message') }} </strong>
            </div>
        @endif
                @if ( session('error'))
            <div class="alert alert-danger alert-dismissable custom-success-box" style="margin: 15px;">
                <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                <strong> {{ session('error') }} </strong>
            </div>
        @endif
        
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    <div class="table-responsive mb-4">
                        <table id="zero-config" class="table table-striped table-hover table-bordered" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>User ID</th>
                                    <th>Name</th>
                                    <th>Wallet Amount</th>
                                    <th> Winning Amount</th>
                                    <th>Redeem Request</th>
                                    <th>Total Amount</th>
                                    <th>Redeemed</th>
                                    <th>Request Date</th>
                                    <th>Payment Gateway Name</th>
                                    <th>Payment Gateway Account</th>
                                    <th>Transaction Date</th>
                                    <th>Transaction No</th>
                                    
                                    
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($payments as $key=> $each)
                                    <tr>
                                        <td>{{$key+1}}</td>
                                        <td>{{getUserId($each->user)}}</td>
                                        <td>{{$each->user->name}}</td>
                                        <td>@if($each->redeem_status == 0){{$each->current_wallet_amount+$each->redeem_amount}}@else{{$each->current_wallet_amount}}@endif</td>
                                        <td>{{$each->contest_won_prize}}</td>
                                        <!-- <td>{{$each->total_amount}}</td> -->
                                        <td>@if($each->redeem_status == 0) {{$each->redeem_amount}}@endif</td>
                                        <td>{{$each->total_amount}}</td>
                                        <!-- <td>
                                            {{
                                                number_format(
                                                    ($each->current_wallet_amount ?? 0) +
                                                    ($each->contest_won_prize ?? 0), 2
                                                )
                                            }}
                                        </td> -->
                                        <!-- <td>
                                            {{
                                                number_format(
                                                    max(
                                                        ($each->current_wallet_amount ?? 0) +
                                                        ($each->contest_won_prize ?? 0) -
                                                        ($each->redeem_amount ?? 0),
                                                        0
                                                    ),
                                                    2
                                                )
                                            }}
                                        </td> -->

                                        
                                       
                                        <td>@if($each->redeem_status == 1) {{$each->redeem_amount}}@endif</td>
                                        <td>{{displaydate($each->created_at)}}</td>
                                        <!-- <td>@if($each->paid_date){{displaydate($each->paid_date)}}@endif</td> -->
                                       <td>{{ get_payment_gateway_name($each->payment_gateway) }}</td>
                                        <td>{{$each->payment_gateway_account}}</td>
                                        <td>@if($each->paid_date){{displaydate($each->paid_date)}}@endif</td>
                                        <td>{{$each->payment_id}}</td> 

                                    </tr>
                                @endforeach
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
                doc.defaultStyle.fontSize = 8;
                doc.styles.tableHeader.fontSize = 9;
                doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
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
    ]
        });

        function showDeleteModal(id){
            $("#id").val(id);
            $("#deleteModal").modal("show");
        }

        $(".deleteRecord").click(function(){
            $.ajax({
                type:'POST',
                url: "{{ route("admin.customers.delete") }}",
                data: $('.form-delete').serialize(),
                success: function(response){
                    if(response.success){
                        toastr["success"](response.message);
                        setTimeout(function(){
                            window.location.href = "{{ route("admin.customers")}}";
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function(){
                    toastr["error"]("Something went wrong");
                }
            });
        });
    </script>

@endsection
