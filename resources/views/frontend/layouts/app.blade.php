<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
        <meta http-equiv="Pragma" content="no-cache">
        <meta http-equiv="Expires" content="0">
    
    
        <meta charset="UTF-8">
        <title>{{ config('app.name', 'App') }}</title>
        <meta name="viewport" content="width=device-width, maximum-scale=1.0, minimum-scale=1.0">
        <link rel="shortcut icon" href="{{ asset('frontend')}}/images/fav.png" type="image/x-icon">
        <!-- Open Graph -->
        <meta property="og:title" content="Dealz Chain" />
        <meta property="og:description" content="" />
        <meta property="og:url" content="" />
        <meta property="og:image" content="{{ asset('frontend')}}/images/fav.png" />
        <!--<meta name="csrf-token" content="{{ csrf_token() }}" />-->
        <!-- End Open Graph -->
        <link rel="stylesheet" href="{{ asset('frontend/css/all.min.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/css/all-pages.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/bootstrap.min.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/slick8bcf.css?id=30')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/jquery.fancybox.min8bcf.css?id=30')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/simplebar.min8bcf.css?id=30')}}" />
        <!-- <link rel="stylesheet" href="style/style.css"/> -->
        <link href="{{ asset('frontend/css/toaster.min.css') }}" rel="stylesheet" type="text/css" />

        <link rel="stylesheet" href="{{ asset('frontend/css/all.min.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/nice-select.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/main8bcf.css?id=30')}}">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@200;400;500;600;700;800;900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="{{ asset('frontend/style/land.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/custom.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/custom-new.css')}}">
        <link rel="stylesheet" href="{{ asset('frontend/style/acc-ui.css')}}">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/ekko-lightbox/5.3.0/ekko-lightbox.css">
    	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <!--<script src="https//cdn.jsdelivr.net/npm/web3%40latest/dist/web3.min8bcf.js?id=30"></script>-->
        <!--<script src="{{ asset('frontend/js/script8bcf.js?id=30')}}"></script>-->
        <script src="{{ asset('frontend/js/jquery.min8bcf.js?id=30')}}"></script>
        <script src="{{ asset('frontend/js/modal8bcf.js?id=30')}}"></script>
    
    </head>
    <style>
        .validation_error{
            color:red;
        }  
        </style>
<form method="POST" action="{{route('logout')}}" id="logout">
    @csrf
</form>
    <body class="load">

        @include('frontend.layouts.nav_bar')
        @yield('content')
        <div class="mission-bg"></div>
        @include('frontend.layouts.footer')
        @include('frontend.layouts.scripts')
        @include('frontend.layouts.meta_mask')
    
    </body>
 
    
</html>
