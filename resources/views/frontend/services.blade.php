@extends('frontend.layouts.app')
@section('content')

    <section class="headings">
        <div class="text-heading text-center">
            <div class="container">
                <h1>Our Services</h1>
                <h2><a href="{{ route('home') }}">Home </a> &nbsp;/&nbsp; Services</h2>
            </div>
        </div>
    </section>
    <!-- END SECTION HEADINGS -->

    <!-- START SECTION INFO -->
    <section _ngcontent-bgi-c3="" class="featured-boxes-area bg-white-3 mt-0 pt-5 pb-5">
        <div _ngcontent-bgi-c3="" class="container">
            <div _ngcontent-bgi-c3="" class="featured-boxes-inner">
                @include('frontend.partials.service_list')
            </div>
        </div>
    </section>
    <!-- END SECTION INFO -->


@endsection

@section('script')

@endsection
