
@php
$round_ratings = round($ratings);
@endphp
<ul class="starts mb-0">
    <li><i class="fa fa-star{{ $round_ratings == 1 ||  $round_ratings == 2 || $round_ratings == 3 || $round_ratings == 4 || $round_ratings == 5 ? '' : '-o'}}"></i>
    </li>
    <li><i class="fa fa-star{{ $round_ratings == 2 || $round_ratings == 3 || $round_ratings == 4 || $round_ratings == 5 ? '' : '-o'}}"></i>
    </li>
    <li><i class="fa fa-star{{ $round_ratings == 3 || $round_ratings == 4 || $round_ratings == 5 ? '' : '-o'}}"></i>
    </li>
    <li><i class="fa fa-star{{ $round_ratings == 4 || $round_ratings == 5? '' : '-o'}}"></i>
    </li>
    <li><i class="fa fa-star{{ $round_ratings == 5 ? '' : '-o'}}"></i>
    </li>
    @if(isset($rating_count))
    <li class="ml-3">({{$rating_count}} Reviews)</li>
    @endif
</ul>