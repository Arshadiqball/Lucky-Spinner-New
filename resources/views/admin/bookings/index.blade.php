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
    </div>
   <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                
                <div class="widget-content widget-content-area">
                    <form class="form-horizontal" method="GET">
                        <div class="form-group row">
                                <div class="col-md-6 col-sm-12">
                                    <label for="t-text">Category</label>
                                     <select class="form-control" name="category" >
            <option value="">All Category</option>
            <option @if($category=="property") selected="" @endif value="property">Property</option>
            <option  @if($category=="car") selected="" @endif  value="car">Car</option>
            <option  @if($category=="watch") selected="" @endif  value="watch">Watch</option>
            <option  @if($category=="yacht") selected="" @endif value="yacht">Yacht</option>
        </select>
                                </div>
                                <div class="col-md-6 col-sm-12">
                                    <label for="t-text">Order ID</label>
                                    <input type="text" value="{{ $booking_code}}"  name="booking_code" class="form-control"/>
                                </div>
                            </div>
      
         <div class="form-group row mb-2 mt-2 float-end">
        <button type="submit" class="btn btn-danger">Filter</button> 
        <a href="{{url('admin/customer_bookings')}}" type="button" class="btn btn-info">Reset</a> 
        </div>
    </form>
    </div>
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
                                    <th>Order ID</th>
                                    <th>Category</th>
                                    <th>Price (ETH)</th>
                                    <th>Purchased On </th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($customer_bookings as $key =>  $row)
                                    <tr>
                                        <td>{{ $key +1 }}</td>
                                        <td>{{ ($row->booking_code) }}</td>
                                        <td>{{ ucfirst($row->type) }}</td>
                                        <td>{{ amount_double($row->booking_price) }}</td>
                                        <td>{{ date('d-m-Y ',strtotime($row->created_at)) }}</td>
                                        <td>
                                            <ul class="table-controls">
                                                <li>
                                                    <a href="{{ route('admin.customer_bookings.view', ["id" => $row->id])}}">
                                                        <i class="flaticon-view-1 bs-tooltip" data-placement="top" data-original-title="View"></i>
                                                    </a>
                                                </li>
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

<!-- Modal -->
<div class="modal fade" id="changeStatusModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <form method="post" class="form-validate form-delete" method="post">
            @csrf
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Change Status Confirmation</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
            <div class="modal-body">
                Are you sure you want to Change Status?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-success change_status">Change</button>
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

        function showChangeStatusModal(id){
            $("#id").val(id);
            $("#changeStatusModal").modal("show");
        }

        $(".change_status").click(function(){
            $.ajax({
                type:'POST',
                url: "{{ route("admin.update_booking_status") }}",
                data: $('.form-delete').serialize(),
                success: function(response){
                    if(response.success){
                        toastr["success"](response.message);
                        setTimeout(function(){ 
                            window.location.reload();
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