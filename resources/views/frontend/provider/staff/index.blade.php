@extends('frontend.layouts.app') 
@section('content')

<section class="user-page section-padding">
    <div class="container-fluid">
        <div class="row">
            
            @include('frontend.partials.user_side_bar')
            <div class="col-lg-9 col-md-12 col-xs-12  user-dash2">
               @include('frontend.partials.user_mobile_side_bar')
                 
                  <div class="my-properties">
                    <div class="widget-boxed-header">
                        <h4>Staff List
                            <a href="{{ route('provider.staff.create')}}" class="btn btn-button-7" style="float: right;">+ Add New</a>
                        </h4>
                    </div>
                    @if($all_staff )
                    <table class="table-responsive">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Icon</th>
                                <th>Name</th>
                                <th>Mobile</th>
                                <th>Email</th>
                                <th>Status</th>
                                <th>Created At</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($all_staff as $key => $row)
                                <tr>
                                    <td>{{ $key+1 }}</td>
                                    <td>
                                        @if ($row->image != null)
                                        <img id="image-preview" style="width: 100px; height: 90px;" class="img-responsive mb-2" data-image="{{public_url()}}{{ $row->image }}" src="{{public_url()}}{{ $row->image }}" />
                                        @endif
                                    </td>
                                    <td>{{ $row->name }}</td>
                                    <td>{{ $row->phone_number }}</td>
                                    <td>{{ $row->email }}</td>
                                    <td>
                                        <div class="custom-control custom-checkbox checkbox-info mt-3">
                                            <input type="checkbox" class="custom-control-input check" id="gridCheck-{{$key}}" value="{{$row->id}}" {{$row->status == 1 ? 'checked' : ''}}>
                                            <label class="custom-control-label" for="gridCheck-{{$key}}">
                                                @if($row->status == 0) In Active @else Active @endif
                                            </label>
                                        </div>
                                    </td>
                                    <td>{{ date('d-m-Y ',strtotime($row->created_at)) }}</td>
                                    <td>
                                        <a href="{{ route('provider.staff.edit',['id'=>$row->id] )}}">Edit</a>
                                        <br>
                                        <a href="javascript:;" onclick="showDeleteModal('{{ $row->id }}')">Delete</a>
                                    </td>
                                </tr>
                            @endforeach
                            
                        </tbody>
                    </table>
                    @else
                    No record Found
                    @endif
                    <div class="pagination-container">
                        
                    </div>
                </div>
                @include('frontend.partials.user_footer')
            </div>
        </div>
    </div>
</section>


@endsection 

@section('script')
@endsection