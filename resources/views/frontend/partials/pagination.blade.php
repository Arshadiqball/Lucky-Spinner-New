

@if ($paginator->hasPages())
<ul >
       
        @if ($paginator->onFirstPage())
            <li class="prev disabled">
                <a href="#"  data-dt-idx="0" tabindex="0" ><i class="fa fa-arrow-left"></i></a>
            </li>
        @else
            <li class="prev" id="">
                <a href="{{ $paginator->previousPageUrl() }}"  data-dt-idx="0" tabindex="0" ><i class="fa fa-arrow-left"></i></a>
            </li>
        @endif


      
        @foreach ($elements as $element)
           
            @if (is_string($element))
                <li class="disabled"><span>{{ $element }}</span></li>
            @endif


           
            @if (is_array($element))
                @foreach ($element as $page => $url)
                    @if ($page == $paginator->currentPage())
                        <li >
                            <a href="#"  data-dt-idx="{{ $page }}" class="current-page" tabindex="0" >{{ $page }}</a>
                        </li>
                    @else
                        <li class="">
                            <a href="{{ $url }}"  data-dt-idx="{{ $page }}" tabindex="0" >{{ $page }}</a>
                        </li>
                    @endif
                @endforeach
            @endif
        @endforeach


        
        @if ($paginator->hasMorePages())
            <li class="next" >
                <a href="{{ $paginator->nextPageUrl() }}"   ><i class="fa fa-arrow-right"></i></a>
            </li>
        @else
            <li class="disabled" >
                <a href="#"   ><i class="fa fa-arrow-right"></i></a>
            </li>
        @endif
    </ul>
@endif 