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
        </div>
        <a href="{{route('admin.company.create')}}" class="btn btn-create btn-button-7 mb-3 mt-4" style="float: right;">Create New</a>
    </div>

    <div class="row layout-spacing ">
        
        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    <div class="table-responsive mb-4">
                        <table id="datatable-buttons" class="table table-striped table-hover table-bordered" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Mobile</th>   
                                    <th>Total Competition</th>                                    
                                    <th>Created At</th>
                                    <th>Status</th>
                                    <th data-orderable ="false">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                                       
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
    <script src="{{ asset('admin-assets/plugins/table/datatable/datatables.js') }}"></script>
    <script>
        
        $(document).ready(function() {
            $.ajaxSetup({
                headers: {
                    'X-CSRF-TOKEN': "{{ csrf_token() }}"
                }
            });
            data = $('#datatable-buttons').DataTable({
                "processing": true,
                "serverSide": true,
                "order": [],
                dom: 'Brtip',
                "lengthMenu": [
                    [10, 25, 50, -1],
                    [10, 25, 50, "All"]
                ],
                buttons: [
                    
                    {
                        extend: 'pageLength'
                    }
                ],
                "ajax": {
                    "url": "{{ url('admin/company_data') }}",
                    "dataType": "json",
                    "type": "POST",
                    "data": function(d) {
                        


                    }
                },
                // "columns": [{
                //         "data": "id"
                //     },
                //     {
                //         "data": "name"
                //     },
                //     {
                //         "data": "email"
                //     },
                //     {
                //         "data": "mobile"
                //     },
                //     {
                //         "data": "total_competetion"
                //     },
                //     {
                //         "data": "created_at"
                //     },
                    
                //     {
                //         "data": "status"
                //     },
                //     {
                //         "data": "action" ,"orderable": false
                //     },

                // ],
                columns: [
                    { data: 'id' },
                    { data: 'name' },
                    { data: 'email' },
                    { data: 'mobile' },
                    { data: 'total_competetion' },
                    { data: 'created_at' },
                    { data: 'status', orderable: false },
                    { data: 'action', orderable: false }
                ],

                createdRow: function( row, data, dataIndex ) {
                    $( row ).addClass(data.publish_menu);

                },

            });
        });

        function applyParams() {
            data.ajax.reload();
        }

        function reload_table(){
            data.ajax.reload( null, false );
        }

        function showDeleteModal(id){
            $("#id").val(id);
            $("#deleteModal").modal("show");
        }

        $(".deleteRecord").click(function(){
            $.ajax({
                type:'POST',
                url: "{{ route("admin.company.delete") }}",
                data: $('.form-delete').serialize(),
                success: function(response){
                    if(response.success){
                        $("#deleteModal").modal("hide");
                        toastr["success"](response.message);
                        data.ajax.reload();                        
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