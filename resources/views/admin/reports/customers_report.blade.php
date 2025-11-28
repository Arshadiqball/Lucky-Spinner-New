@extends('admin.layouts.master')
@section('headerFiles')
   <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css">
    <!--<link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">-->
    
    
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/2.3.6/css/buttons.dataTables.min.css">

@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>Customer Registrations Report </h3>
        </div>
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    <div class="table-responsive mb-4">
                        <!--<table id="zero-config" class="table table-striped table-hover table-bordered" style="width:100%">-->
                        <table id="example" class="display" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>UserID</th>
                                    <th>Customer Name</th>
                                    <th>Email</th>
                                    <th>Mobile</th>
                                    <th>Gender</th>
                                    <th>DOB</th>
                                    <td>Registration Source</td>
                                    <td>Country</td>
                                    <th>Total Amount</th>
                                    <th>Redeem Amount</th>
                                    <th>Balance Amount</th>
                                    <th>Registered At</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($customers as $key =>  $row)
                                    <tr>
                                        <td>{{ $key +1 }}</td>
                                        <td>{{getUserId($row)}}</td>
                                        <td>{{ $row->name }}</td>
                                        <td>{{ $row->email }}</td>
                                        <td>{{ $row->dial_code.$row->phone_number }}</td>
                                        <td>{{$row->gender}}</td>
                                        <td>{{$row->birthday}}</td>
                                        <td> @if ( $row->device_type == "" )
                                                {{ 'admin' }}
                                            @else
                                                {{ $row->device_type }}
                                            @endif   </td>
                                            <td>{{$row->countryname->country_name?? ""}}</td>
                                        <td>{{ round($row->total_earning,1) }}</td>
                                        <td>{{ round($row->payments_redeem_amount ,1)}}</td>
                                        
                                        <td>{{ round($row->wallet,1) }}</td>
                                        <td>{{ date('d-m-Y ',strtotime($row->created_at)) }}</td>
                                    </tr>                                    
                                @endforeach                            
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <form method="post" class="form-validate form-delete" method="post">
            @csrf
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Delete Confirmation</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
            <div class="modal-body">
                Are you sure you want to delete this record?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-danger deleteRecord">Delete</button>
            </div>
            <input type="hidden" name="id" id="id" value="">
        </form>
      </div>
    </div>
  </div>

@endsection

@section('footerJs')
   <script src="https://code.jquery.com/jquery-3.5.1.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.1.3/jszip.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>
<!-- Add these before your DataTable initialization -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.1/moment.min.js"></script>
<script src="https://cdn.datatables.net/plug-ins/1.13.4/sorting/datetime-moment.js"></script>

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
    ],
     columnDefs: [
            {
                targets: '_all', // This applies to all columns
                orderable: true  // Make every column sortable
            }
        ]
    } );
} );
   

        function showDeleteModal(id){
            $("#id").val(id);
            $("#deleteModal").modal("show");
        }

        $(".deleteRecord").click(function(){
            $.ajax({
                type:'POST',
                url: "{{ route("admin.video.delete") }}",
                data: $('.form-delete').serialize(),
                success: function(response){
                    if(response.success){
                        toastr["success"](response.message);
                        setTimeout(function(){ 
                            window.location.href = "{{ route("admin.video.list")}}";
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