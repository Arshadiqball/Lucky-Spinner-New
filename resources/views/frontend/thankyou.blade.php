@extends('frontend.layouts.app')
@section('content')
<main>
    <section id="ploicies-sec" class="thanku-page" style="background-image: url(images/details-bg.png);">
        <div class="bg-wrapper-row">
            <div class="section-frame">
                <div class="row align-items-center">
                    <div class="col-sm-12">
                        <div class="thankyou-text-design">
                            <div class="thank-you-icon"><i class="fas fa-check"></i></div>
                            <h2>Thank you for your Order. </h2>
                            <p>Order ID: {{ $booking_code }}</p>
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
