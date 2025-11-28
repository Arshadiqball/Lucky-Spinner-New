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
            
        </div>
        
       
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-6 col-lg-6 col-sm-6  ">
            <h4>QR Code</h4>
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                  
                    <div class="table-responsive mb-4 mt-4" id="downloaddiv">

                       <img src="{{public_url().'/'.$link}}" download>

                    </div>
                    <a href="javascript:void(0)" onclick="printDiv('downloaddiv')" class="btn">Print</a>
                </div>
            </div>

        </div>
        <div class="col-xl-6 col-lg-6 col-sm-6 ">
            <h4>Details</h4>
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                  
                    <div class="table-responsive mb-4 mt-4" id="downloaddiv">
                        <table id="zero-config" class="table table-striped table-hover table-bordered" style="width:100%">
                            <tr>
                                <td>Name</td>
                                <td>{{$contest->name}}</td>
                            </tr>
                            <tr>
                                <td>Company Name</td>
                                <td>{{$contest->company->company_name}}</td>
                            </tr>
                             <tr>
                                <td>Banner Image</td>
                                <td><img src="{{$contest->banner_image}}" width="50" height="50"></td>
                            </tr>
                            <tr>
                                <td>Start Date & Time</td>
                                <td>{{date('d M Y h:i A',strtotime($contest->start_date.$contest->start_time))}}</td>
                            </tr>
                            <tr>
                                <td>Contest Type</td>
                                <td>{{ $contest->contest_type ==1 ? 'Live Stage' : 'Offline' }}</td>
                            </tr>
                            <tr>
                                <td>Status</td>
                                <td>
                                         @if($contest->contest_status == 2)
                                         {{'Completed'}}
                                         @elseif($contest->contest_status == 1)
                                         {{'Live'}}
                                         @elseif(strtotime($contest->contest_time) > strtotime(date('Y-m-dH:i:s')))
                                         {{'Upcoming'}}
                                         @else
                                         {{'Pending'}}
                                         @endif
                                     </td>
                            </tr>
                            <tr>
                                <td>First Prize</td>
                                <td>{{ $contest->first_prize }}</td>
                            </tr>
                            <tr>
                                <td>Second Prize</td>
                                <td>{{ $contest->second_prize }}</td>
                            </tr>
                            <tr>
                                <td>Third Prize</td>
                                <td>{{ $contest->third_prize }}</td>
                            </tr>
                            <tr>
                                <td>Description</td>
                                <td>{{ $contest->description }}</td>
                            </tr>
                            <tr>
                                <td>Address</td>
                                <td>{{ $contest->location }}</td>
                            </tr>
                            @if($contest->instagram_link !='')
                            <tr>
                                <td>Instagram</td>
                                <td>{{ $contest->instagram_link }}</td>
                            </tr>
                            @endif
                            @if($contest->twitter_link !='')
                            <tr>
                                <td>Twitter</td>
                                <td>{{ $contest->twitter_link }}</td>
                            </tr>
                            @endif
                            @if($contest->facebook_link !='')
                            <tr>
                                <td>Facebook</td>
                                <td>{{ $contest->facebook_link }}</td>
                            </tr>
                            @endif
                            @if($contest->youtube_link !='')
                            <tr>
                                <td>Youtube</td>
                                <td>{{ $contest->youtube_link }}</td>
                            </tr>
                            @endif
                            @if($contest->website_link !='')
                            <tr>
                                <td>Website</td>
                                <td>{{ $contest->website_link }}</td>
                            </tr>
                            @endif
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
    <script>

        $('#zero-config').DataTable({
            "language": {
                "paginate": { "previous": "<i class='flaticon-arrow-left-1'></i>", "next": "<i class='flaticon-arrow-right'></i>" },
                "info": "Showing page _PAGE_ of _PAGES_"
            }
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

    function printDiv(divName) {
     var printContents = document.getElementById(divName).innerHTML;
     var originalContents = document.body.innerHTML;
     document.body.innerHTML = printContents;
     window.print();
     document.body.innerHTML = originalContents;
}
    </script>

@endsection
