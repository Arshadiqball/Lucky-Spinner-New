@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">

@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>Contests Participated</h3>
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
                                    <th>Contest Ref</th>
                                    <th>Contest Name</th>
                                
                                    <th>Company Name</th>
                                    <th>Score</th>
                                    <th>Position</th>
                                    <th>Winning Amount</th>
                                    <th>Contest Date</th>
                                    <th>Wrong Selection Enabled</th>
                                    <th data-orderable ="false">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($contests as $key =>  $row)
                                    <tr>
                                        <td>{{ $key +1 }}</td>
                                        <td>{{ format_contest_ref($row->contest_ref) }}</td>
                                        <td>{{ $row->name }}
                                         
                                        </td>
                                        
                                         <td>{{ $row->company_name }}</td>
                                        <td>{{ (int)$row->points }}</td>
                                        @php
                                            if (!function_exists('ordinal')) {
                                                function ordinal($number) {
                                                    if (!in_array(($number % 100), [11,12,13])) {
                                                        switch ($number % 10) {
                                                            case 1: return $number.'st';
                                                            case 2: return $number.'nd';
                                                            case 3: return $number.'rd';
                                                        }
                                                    }
                                                    return $number.'th';
                                                }
                                            }
                                        @endphp

                                        <td>{{ isset($row->winner_position) ? ordinal($row->winner_position) : 'N/A' }}</td>

                                        <td>{{ $row->amount }}</td>
                                        
                                        <td>{{ date('d-m-Y ',strtotime($row->start_date)) }}</td>
                                        <td>@if($row->wrong_enabled ==1){{'Yes'}}@else {{'No'}}@endif</td>
                                         <td>
                                            <ul class="table-controls">
                                               
                                                <li><a href="{{ url('admin/joineduser_results/'.$row->id.'/'.$row->user_id)}}"><i class="fal fa-eye"></i></a></li>

                                             </ul>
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
<div class="modal fade" id="modal-media_details">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Customer Details</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                    <span class="sr-only">Close</span>
                </button>
            </div>
            <div class="modal-body modal-tab-container" id="detailDIv">


            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>

            </div>
        </div>
        <!-- /.modal-content -->
    </div>
    <!-- /.modal-dialog -->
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
        $('#zero-config').DataTable({
            "language": {
                "paginate": { "previous": "<i class='flaticon-arrow-left-1'></i>", "next": "<i class='flaticon-arrow-right'></i>" },
                "info": "Showing page _PAGE_ of _PAGES_"
            }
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
