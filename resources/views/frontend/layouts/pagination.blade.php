@if ($paginator->hasPages())

<nav aria-label="..." class="pt-33">
    <ul class="pagination">
    @if ($paginator->onFirstPage())
    <li class="page-item  disabled"><a href="javascript:;" class="page-link" ><i class="fa fa-caret-left"></i></a> </li>
        @else
        <li class="page-item"><a href="{{ $paginator->previousPageUrl() }}" class="page-link"><i class="fa fa-caret-left"></i></a> </li>
        @endif

        @foreach ($elements as $element)
           
            @if (is_string($element))
            <li class="page-item">
                <li class="page-item"><a href="#" class="page-link" class="disabled">{{ $element }}</a> </li>
            </li>
            @endif
            @if (is_array($element))
                @foreach ($element as $page => $url)
                    @if ($page == $paginator->currentPage())
                    <li class="page-item active"><a href="#" class="page-link" >{{ $page }} <span class="sr-only">(current)</span></a> </li>
                    @else
                    <li class="page-item"><a class="page-link" href="{{ $url }}">{{ $page }}</a> </li>
                    @endif
                @endforeach
            @endif
        @endforeach
        @if ($paginator->hasMorePages())
        <li class="page-item"><a href="{{ $paginator->nextPageUrl() }}" class="nextposts-link"><i class="fa fa-caret-right"></i></a> </li>
    @else
    <li class="page-item"><a href="javascript:;" class="prevposts-link disabled"><i class="fa fa-caret-right"></i></a> </li>
    @endif
    </ul>
</nav>
@endif 
