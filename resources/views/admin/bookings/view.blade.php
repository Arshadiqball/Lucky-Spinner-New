@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">

@endsection

@section('content')

<div class="container">
    <!-- <div class="page-header">
        <div class="page-title">
            <h3>{{$page_heading}} </h3>
             <a href="{{route('admin.customer_bookings')}}"  class="mt-4 btn btn-button-7" style="float: right;">Back </a>
        </div>
    </div> -->
    <div class="page-header">
        <div class="page-title">
            <h3>{{$page_heading}}</h3>
        </div>
        <a href="{{route('admin.customer_bookings')}}" class="mt-4 btn btn-button-7" style="float: right;">Back</a>
        
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    <div class="row">
                        <div class="col-sm-12 col-md-12">
                            <div>
                                <table class="table" style="width:100%;">
                                    <tbody>
                                        <tr>
                                            <th style="background-color:rgba(34, 77, 139, 1); color:#FFF;width:100%;"  >Purchase Details</th>
                                            <th style="background-color:rgba(34, 77, 139, 1); color:#FFF;width:100%;"  ><a target="_blank" href="{{route('admin.booking_view',$booking->id)}}" class="btn btn-button-7" style="float: right;">View Details</a></th>
                                        </tr>
                                        <tr>
                                            <th style="width:30%;">Category : </th>
                                            <td style="width:70%;">{{ ucfirst($booking->type) }}</td>
                                        </tr>
                                       
                                        <tr>
                                            <th style="width:30%;">Price : </th>
                                            <td style="width:70%;">{{ amount_double($booking->booking_price)}} ETH </td>
                                        </tr>

                                        @if($booking->type == 'property')
                                            <tr>
                                                <th style="width:30%;">Property Name : </th>
                                                <td style="width:70%;">{{ $booking->property ? $booking->property->property_name : '' }}</td>
                                            </tr>
                                            <tr>
                                                <th style="width:30%;">Property Location : </th>
                                                <td style="width:70%;">{{$booking->property ? $booking->property->property_location : ''}}</td>
                                            </tr>
                                        @endif
                                        @if($booking->type == 'car')
                                            <tr>
                                                <th style="width:30%;">Car Name : </th>
                                                <td style="width:70%;">{{ $booking->car ? $booking->car->title_en : ''  }}</td>
                                            </tr>
                                        @endif
                                         @if($booking->type == 'watch')
                                            <tr>
                                                <th style="width:30%;">Watch Name : </th>
                                                <td style="width:70%;">{{ $booking->watch ? $booking->watch->title_en : ''  }}</td>
                                            </tr>
                                        @endif
                                          @if($booking->type == 'yacht')
                                            <tr>
                                                <th style="width:30%;">Yacht Name : </th>
                                                <td style="width:70%;">{{ $booking->yacht ? $booking->yacht->title_en : ''  }}</td>
                                            </tr>
                                        @endif
                                        <tr>
                                            <th style="width:30%;">Customer Name : </th>
                                            <td style="width:70%;">{{ ucfirst($booking->user->name) }}</td>
                                        </tr>
                                        <tr>
                                            <th style="width:30%;">Email : </th>
                                            <td style="width:70%;">{{ ($booking->user->user_email) }}</td>
                                        </tr>
                                        <tr>
                                            <th style="width:30%;">Wallet Address : </th>
                                            <td style="width:70%;">{{ ($booking->user->wallet_address) }}</td>
                                        </tr>
                                        <tr>
                                            <th style="width:30%;">Mobile : </th>
                                            <td style="width:70%;">{{ ($booking->user->phone_number) }}</td>
                                        </tr>
                                        <tr>
                                            <th style="width:30%;">Purchase Date : </th>
                                            <td style="width:70%;">{{ date('d-m-Y ',strtotime($booking->created_at)) }}</td>
                                        </tr>
                                    </tbody>
                                </table>
                                
                            </div>
                        </div>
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
                        }, 3000);                        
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