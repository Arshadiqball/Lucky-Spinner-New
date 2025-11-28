@if ($paginator->hasPages())
<ul class="pagination">

    @if ($paginator->onFirstPage())
    <li class="page-item disabled">
        <a class="btn btn-common" href="#"><i class="lni-chevron-left"></i> Previous </a>
    </li>
    @else
    <li class="page-item">
        <a class="btn btn-common" href="{{ $paginator->previousPageUrl() }}"><i class="lni-chevron-left"></i> Previous </a>
    </li>
    @endif

     @foreach ($elements as $element)
           
        @if (is_string($element))
            <li class="page-item disabled">
                {{ $element }}
            </li>
        @endif
       
        @if (is_array($element))
            @foreach ($element as $page => $url)
                @if ($page == $paginator->currentPage())
                     <li class="page-item ">
                        <a class="page-link currentPage" href="#">{{ $page }}</a>
                    </li>
                @else
                    <li class="page-item">
                        <a class="page-link" href="{{ $url }}">{{ $page }}</a>
                    </li>
                @endif
            @endforeach
        @endif
    @endforeach


    @if ($paginator->hasMorePages())
        <li class="page-item">
            <a class="btn btn-common" href="{{ $paginator->nextPageUrl() }}">Next <i class="lni-chevron-right"></i></a>
        </li>
    @else
        <li class="page-item disabled">
            <a class="btn btn-common" href="#">Next <i class="lni-chevron-right"></i></a>
        </li>
    @endif   
</ul>
@endif   