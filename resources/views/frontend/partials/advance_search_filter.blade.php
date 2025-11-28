@if($list->count() > 0)
	<div class="row">
	    @foreach ($list as $key => $request)
	        @include('frontend.partials.service_box') 
	    @endforeach
	</div>
	<nav class="ls-pagination mb-5">
	    {!! $list->links('frontend.partials.pagination') !!}
	</nav>
@else
	<div class="row">
	   <div class="no-data justify-content-center text-center mx-auto">
	       <img src="{{ asset('frontend/images/NoRecordFound.png')}}" class="img-fluid">
	   </div>
	</div>
@endif