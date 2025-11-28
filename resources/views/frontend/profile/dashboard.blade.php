@extends('frontend.layouts.app')
@section('content')
    <main>
        <div class="top-bg">
            <div class="section-frame pad-marg">
                <div class="acc-content">
                    <div class="acc-info">
                        <div class="acc-title">
                            <h1>{{ $title }}</h1>

                        </div>
                        <!-- <a href="#" class="acc-btn">Know More</a> -->
                    </div>


                </div>
                <div class="breadcrumbs_panel">
                    <div>
                        <div class="row">
                            <div class="col-sm-12">
                                <ul class="breadcrumb">
                                    <li><a href="{{ route('home') }}">Home </a></li>

                                    <li class="active">{{ $title }}</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="section-frame row">
                @include('frontend.profile.profile_menu')
                @if($active=="profile")
                @include('frontend.profile.profile')
                @elseif($active=="wishlist")
                @include('frontend.profile.wishlist')
                @elseif($active=="purchase")
                @include('frontend.profile.purchase') 
                @elseif($active=="transaction")
                @include('frontend.profile.transaction')
                @elseif($active=="purchase_details")
                @include('frontend.profile.purchase_details')
                @endif
              


            </div>
        </div>
        </div>
    </main>
@endsection

@section('script')
@endsection
