@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.css"
       integrity="sha512-MQXduO8IQnJVq1qmySpN87QQkiR1bZHtorbJBD0tzy7/0U9+YIC93QWHeGTEoojMVHWWNkoCp8V6OzVSYrX0oQ=="
       crossorigin="anonymous" referrerpolicy="no-referrer" />
@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>Contest List</h3>
        </div>
        
        <a href="{{ route('admin.contest.add')}}" class="mt-4 btn btn-button-7" style="float: right;">+ Add New</a>
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                  <form method="get" id="search_form">
                        <div class="row">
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
                    <div class="col-lg-2">
                        <label>Contest Type</label>
                <select class="form-control contest_status" name="contest_type">
                  <option value="999">Select</option>
                    <option value="0" @if(isset($_GET['contest_type']) && $_GET['contest_type'] ==0) {{'selected'}} @endif>Offline</option>
                    <option value="1" @if(isset($_GET['contest_type']) && $_GET['contest_type'] ==1) {{'selected'}} @endif>Live Stage</option>

                </select>
            </div>
            <div class="col-lg-2">
                <label>Status</label>
        <select class="form-control contest_status" name="status">
          <option value="999">Select</option>
            <option value="0" @if(isset($_GET['status']) && $_GET['status'] ==0) {{'selected'}} @endif>Inactive</option>
            <option value="1" @if(isset($_GET['status']) && $_GET['status'] ==1) {{'selected'}} @endif>Active</option>

        </select>
    </div>
            <div class="col-lg-3">
                <label>Start Date</label>
                <input type="text" name="start_date"  id="start_date" value="@if(isset($_GET['start_date']) && $_GET['start_date']!=""){{date('d-m-Y',strtotime($_GET['start_date']))}}@endif"
                    class="form-control basicdate"  placeholder="Enter Start Date" >
              </div>
              <div class="col-lg-2">
                <div class="d-flex align-items-center mt-4" style="gap:10px">
                    <input type="submit"  value="Search"  class="btn btn-primary m-0">
                    <a href="{{url('admin/contest')}}" class="btn btn-primary m-0">Clear</a>
                </div>
              </div>
                    </div>

                    </form>
                    <div class="table-responsive mb-4 mt-4">

                        <table id="zero-config" class="table table-striped table-hover table-bordered" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Contest Ref</th>
                                    <th>Contest Name</th>
                                    <th>Company Name</th>
                                    <th>Start Date</th>
                                    <th>Start Time</th>
                                    <th>Contest Type</th>
                                    <th>Created At</th>
                                    <th>Active/Inactive</th>
                                    <th>Contest Status</th>
                                    <th data-orderable ="false">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                            @foreach ($contest as $key => $con)
                                <tr>
                                    <td>{{ $key +1 }}</td>
                                    <td>{{ format_contest_ref($con->contest_ref) }}</td>
                                    <td>{{ $con->name }}</td>
                                    <td>@if($con->company){{$con->company->company_name}} @endif</td>
                                    <td>{{ $con->start_date }}</td>
                                    <td>{{ $con->start_time }} @if($con->country && $con->start_time!="")({{$con->country->country_name}})@endif</td>
                                    <td>{{ $con->contest_type ==1 ? 'Live Stage' : 'Offline' }}</td>
                                     <td>{{ date('d-m-Y ', strtotime($con->created_at)) }}</td>
                                     <td>@if($con->status ==1) {{'Active'}}@else{{'Inactive'}} @endif</td>
                                     <td>
                                         @if($con->contest_status == 2)
                                         {{'Completed'}}
                                         @elseif($con->contest_status == 1)
                                         {{'Live'}}
                                         @elseif(strtotime($con->contest_time) > strtotime(date('Y-m-dH:i:s')))
                                         {{'Upcoming'}}
                                         @else
                                         {{'Pending'}}
                                         @endif
                                     </td>
                                    <td class="align-center">
                                        <ul class="table-controls">
                                            <li><a href="{{ route('admin.contest.edit', ['id' => $con->id])}}"><i class="flaticon-edit-fill-2"></i></a></li>
                                            <li><a href="javascript:;" onclick="showDeleteModal('{{ $con->id }}')"><i class="flaticon-delete"></i></a></li>
                                             <li><a href="{{ route('admin.contest.details', ['id' => $con->id])}}"><i class="flaticon-bar-chart-2"></i></a></li>
                                             <li><a href="{{ route('admin.contest.downloadQR', ['id' => $con->id])}}"><i class="flaticon-view"></i></a></li>
                                             <li><a href="{{ route('admin.contest_user', ['id' => $con->id])}}">User</a></li>
                                             <li><a href="{{ route('admin.contest.winners', ['id' => $con->id])}}">Winners</a></li>
                                              <li><a href="javascript:void(0)"  onclick="contestDuplicate('{{ $con->id }}')" >Copy</a></li>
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
 <!-- Delete Modal -->
    <div class="modal fade" id="deleteModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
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
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="{{ asset('admin-assets/plugins/jqvalidation/jqBootstrapValidation-1.3.7.min.js') }}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.3/jquery.validate.js"></script>
<script src="{{ asset('admin-assets/plugins/notification/toastr/toastr.min.js') }}"></script>
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
<script src="https://cdn.jsdelivr.net/timepicker.js/latest/timepicker.min.js"></script>





 <script src="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.js"
    integrity="sha512-K/oyQtMXpxI4+K0W7H25UopjM8pzq0yrVdFdG21Fh5dBe91I40pDd9A4lzNlHPHBIP2cwZuoxaUSX0GJSObvGA=="
    crossorigin="anonymous" referrerpolicy="no-referrer"></script>
    <script src="{{ asset('admin-assets/plugins/table/datatable/datatables.js') }}"></script>
     <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.1/moment.min.js"></script>
<script src="https://cdn.datatables.net/plug-ins/1.13.4/sorting/datetime-moment.js"></script>
    <script>
        $.fn.dataTable.moment('DD-MM-YYYY');
        $('#zero-config').DataTable({
            "language": {
                "paginate": { "previous": "<i class='flaticon-arrow-left-1'></i>", "next": "<i class='flaticon-arrow-right'></i>" },
                "info": "Showing page _PAGE_ of _PAGES_"
            },
            scrollX: true,
            pageLength: 10,
            order: [], // Prevent default ordering
        });
            function showDeleteModal(id) {
            $("#id").val(id);
            $("#deleteModal").modal("show");
        }
    $(".deleteRecord").click(function() {
            $.ajax({
                type: 'POST',
                url: "{{ route('admin.contest.delete') }}",
                data: $('.form-delete').serialize(),
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            window.location.href = "{{ route('admin.contest') }}";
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

    // $('.contest_status').on('change',function(){
    //     $('#search_form').submit();
    // })
    $(".basicdate").flatpickr({
        enableTime: false,
        dateFormat: "d-m-Y",


    });

    function contestDuplicate(contestid)
    {
        
         $.ajax({
                type: 'GET',
                url: "{{ url('admin/contest_duplicate') }}/"+contestid,
                data: $('.form-delete').serialize(),
                success: function(response) {
                    if (response.success) {
                        toastr["success"](response.message);
                        setTimeout(function() {
                            window.location.href = "{{ route('admin.contest') }}";
                        }, 1000);
                    } else {
                        toastr["error"](response.message);
                    }
                },
                error: function() {
                    toastr["error"]("Something went wrong");
                }
            });
    }
    </script>

@endsection
