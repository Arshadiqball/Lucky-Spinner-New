@extends('frontend.layouts.app')
@section('content')
<main>
    <section id="ploicies-sec" style="background-image: url(images/details-bg.png);">
        <div class="bg-wrapper-row">
            <div class="section-frame">
                <div class="row align-items-center">
                    <div class="col-sm-12">
                        <div class="heading-paragraph-line-design">
                            <h2>{{ $title }}</h2>
                            <p>{!! $data !!}</p>
                            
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
