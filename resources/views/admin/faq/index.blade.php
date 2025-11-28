@extends('admin.layouts.master')
@section('headerFiles')
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/datatables.css') }}">
    <link rel="stylesheet" type="text/css" href="{{ asset('admin-assets/plugins/table/datatable/custom_dt_zero_config.css') }}">

@endsection

@section('content')

<div class="container">
    <div class="page-header">
        <div class="page-title">
            <h3>Faq's List</h3>
        </div>
        <a href="{{ route('admin.faq.create')}}" class="mt-4 btn btn-button-7" style="float: right;">+ Add New</a>
    </div>

    <div class="row layout-spacing ">

        <div class="col-xl-12 col-lg-12 col-sm-12  layout-spacing">
       @if ( session('message'))
                <div class="alert alert-success alert-dismissable custom-success-box" style="margin: 15px;">
                    <a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>
                    <strong> {{ session('message') }} </strong>
                </div>
            @endif
            <div class="statbox widget box box-shadow">
                <div class="widget-content widget-content-area">
                    <div class="table-responsive mb-4">
                        <table id="zero-config" class="table table-striped table-hover table-bordered table-wrap" style="width:100%">
                            <thead>
                                <tr>
                                <th>#</th>
                                <th>Title (eng)</th>
                                <!--<th>Title (ar)</th>-->
                                <th>Description (eng)</th>
                                <!--<th>Description (ar)</th>-->
                                <th>Created Date</th>
                                <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>

                                @foreach($data as $key => $row)
                                    <tr>
                                        <td>{{$key + 1}}</td>
                                        <td style="white-space: pre-wrap; overflow-wrap: break-word;">{{ $row->title_en }}</td>
                                        <!--<td style="white-space: pre-wrap; overflow-wrap: break-word;">{{ $row->title_ar }}</td>-->
                                        <td style="white-space: pre-wrap; overflow-wrap: break-word;">{!! $row->desc_en !!}</td>
                                        <!--<td style="white-space: pre-wrap; overflow-wrap: break-word;">{!! $row->desc_ar !!}</td>-->


                                        <td style="white-space: pre-wrap; overflow-wrap: break-word;">{{ date('M-d-Y',strtotime($row->created_at))}}</td>
                                        <td>
                                            <ul class="table-controls">
                                                <li><a href="{{ route('admin.faq.edit', $row->id)}}"><i class="flaticon-edit-fill-2"></i></a></li>
                                                 <li>
                                                    <a href="javascript:void(0);" 
                                                       class="deleteBtn" 
                                                       data-id="{{ $row->id }}">
                                                       <i class="flaticon-delete"></i>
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
$(document).on('click', '.deleteBtn', function () {
    let id = $(this).data('id');
    $('#id').val(id);
    $('#deleteModal').modal('show');
});

$('.deleteRecord').on('click', function () {
    let id = $('#id').val();
    let form = $('<form>', {
        'method': 'POST',
        'action': '{{ route("admin.faq.destroy", ":id") }}'.replace(':id', id)
    });

    let token = $('<input>', {
        'type': 'hidden',
        'name': '_token',
        'value': '{{ csrf_token() }}'
    });

    let hiddenMethod = $('<input>', {
        'type': 'hidden',
        'name': '_method',
        'value': 'DELETE'
    });

    form.append(token, hiddenMethod).appendTo('body').submit();
});
</script>

@endsection