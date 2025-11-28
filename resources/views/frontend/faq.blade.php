@extends('frontend.layouts.app')
@section('content')
<main>
    <section id="faq-main-sec" style="background-image: url(images/details-bg.png);">
        <div class="bg-wrapper-row">
            <div class="section-frame">
                <div class="row align-items-center">
                    <div class="col-sm-12">
                        <div class="heading-paragraph-line-design">
                            <h2>{{ $title }}</h2>
                        </div>
                        <div class="accordians-box-desing">
                            <div id="accordion">
                                @foreach($faq as $key=>$row)
                                <div class="card">
                                    <div class="card-header @if($key==0) active @endif">
                                        <a class="@if($key!=0) collapsed @endif card-link" data-toggle="collapse" href="#collapseOne{{ $key }}">
                                            {{ $row->title }}
                                        </a>
                                        <span class="accordian-icon"><i class="fa-solid fa-chevron-right"></i></span>
                                    </div>
                                    <div id="collapseOne{{ $key }}" class="collapse @if($key==0) show @endif" data-parent="#accordion">
                                        <div class="card-body description-tabs">
                                            <p> {!! $row->description !!}</p> </div>
                                    </div>
                                </div>
                                @endforeach
                               
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>
@endsection

@section('script')
@endsection
