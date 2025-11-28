@extends('frontend.layouts.app')
@section('content')
    <main class="product">

        <div class="top-bg">

            <div class="gallery categories-sec">
                <div class="section-frame">

                    <div class="gallery-wrap">
                        <!-- <a href="#" class="gallery-arrow gallery-prev">
                                                    <i class="fa-arrow-prev"></i>
                                                </a> -->
                        <div class="gallery-slider">
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend') }}/images/realestaate-img.png);">
                                    <a class="link" href="{{ route('realestate') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/realestate.png" alt="">
                                        <h4 class="cate-nam">Realestate</h4>
                                    </a>
                                </div>
                            </div>
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend') }}/images/cqr-img.png);">
                                    <a class="link" href="{{ route('cars') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/car.png" alt="">
                                        <h4 class="cate-nam">Cars</h4>
                                    </a>
                                </div>
                            </div>
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend') }}/images/yatch-img.png);">
                                    <a class="link" href="{{ route('yachts') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/yatchs.png" alt="">
                                        <h4 class="cate-nam">Yachts</h4>
                                    </a>
                                </div>
                            </div>
                            <div class="gallery-slide">
                                <div class="background-img-wrap"
                                    style="background: url({{ asset('frontend') }}/images/watchs-img.png);">
                                    <a class="link" href="{{ route('watches') }}#investment">
                                        <img src="{{ asset('frontend') }}/images/watches.png" alt="">
                                        <h4 class="cate-nam">Watches</h4>
                                    </a>
                                </div>
                            </div>
                        </div>
                        <!-- <a href="#" class="gallery-arrow gallery-next">
                                                    <i class="fa-arrow-next"></i>
                                                </a> -->
                    </div>
                </div>
            </div>

        </div>
        <!-- Gateway Section -->



        <!-- End Gateway Section -->


        <div class="investment listing-sidebar-design" id="investment">
            <div class="section-frame">

                <div class="row">
                    <div class="col-xl-3 col-lg-3 col-sm-12 col-md-12" >
                        <div id="sidebar-filter">
                            <div class="sidebar-inner-gredient-border">
                                      <form id="search_filter">
                               @if($type=="car")
                               @include('frontend.partials.car_filter')
                               @elseif($type=="yacht")
                               @include('frontend.partials.yacht_filter')
                               @elseif($type=="watch")
                               @include('frontend.partials.watch_filter')
                               @else
                               @include('frontend.partials.realestate_filter')
                               @endif
                                <div class="form-grouph submit-design">
                                    <button type="button" class="submit-sidebar-btn search_btn" value="search">Search</button>
                                    <a href="javascript:void(0);" class="mt-2 clear_filter" style="float:right"><small>Clear Filter</small></a>
                                </div>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-9 col-lg-9 col-sm-12 col-md-12">
                        <div id="real-es">
                            <div class="bg-col">
                                <div class="section-frame">
                                    <div class="works-title investment-title">
                                        <h2>{{ $title }}</h2>
                                        <span class="sort-by d-lg-flex">
                                            <label for="sort">Sort By:</label>
                                            <select id="sort" class="form-select sort" aria-label="Default select example" onchange="load_page_data(1);">
                                                <option value="">Recommended</option>
                                                <option value="lth">price Low to High</option>
                                                <option value="htl">price High to Low</option>
                                            </select>
                                        </span>
                                    </div>
                                    <div class="list_data"></div>

                                </div>
                            </div>

                        </div>
                    </div>
                </div>



            </div>
        </div>

        </div>
        </div>
    </main>
@endsection
<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.7.1/jquery.min.js" type="text/javascript"></script>
@section('script')
@endsection

<script type="text/javascript">
    $(document).ready(function() {
        load_page_data(1);
        $('.filter-form-design .form-grouph .btn').click(function() {
            $(this).toggleClass('active');
        });
        $('.filter-form-design .list-items').click(function() {
            $(this).toggleClass('active');
            $(this).parent().parent().find('input').val($(this).attr('data-id'));
            if($(this).parent().parent().find('input').attr('name')=="make"){
                getModel($(this).attr('data-id'));
            }
            $(this).nextAll().removeClass('active');
            $(this).prevAll().removeClass('active');
        });


    $(window).scroll(fixSidebarOnScroll);
    
     
});

    function load_page_data(page, link = '') {
        // vehicle_category = $("#vehicle_category").val();
        // make = $("#make").val();
        // model = $("#model").val();
        // year = $("#year").val();
        // doors = $(".doors").val();
        // cylinders = $(".cylinders").val();
        // transmission = $(".transmission").val();
        // features = $(".features").val();
        // extra_features = $(".extra_features").val();
        // colors = $(".colors").val();
        // warranty = $(".warranty").val();
        // fuel_type = $(".fuel_type").val();
         sort = $("#sort option:selected").val();

        _url = "{{ url('get_list') }}";
        if (link) {
            _url = link;
        } else {
            _url = _url + "?page=" + page;
        }
        var form=$('#search_filter').serializeArray();
        form.push({name:'sort',value:sort});
        $.ajax({
            url: _url,
            method: "GET",
            dataType: "html",
            data:form,
            beforeSend: function beforeSend() {
                $('.list_data').html('');
                loader(1);
            },
            complete: function complete() {
                loader(0);
            },
            success: function success(data) {
                loader(1);
                $(".list_data").html(data);
            }
        });
    }

    function loader(status) {
        if (status == 1) {
            $('#preloader').show();
            $('#status').show();
        } else {
            $('#preloader').hide();
            $('#status').hide();
        }

    }
    $(document).on("click", ".pagination a", function(event) {
        event.preventDefault();
        ref = $(this).attr('href');
        page = ref.substring(ref.lastIndexOf("/") + 1, ref.length);
        if (page == '') {
            page = 1;
        }
        load_page_data('', ref);
        $('html, body').animate({
            scrollTop: $('.container').offset().top
        }, 'fast');
    });

    $(document).on("click", ".search_btn", function(event) {
        load_page_data(1);
        $('html, body').animate({
            scrollTop: $('.container').offset().top
        }, 'fast');
    });
    
    $(document).on("click", ".clear_filter", function(event) {
        var type=$('[name="type"]').val();
         $('input[type=hidden]').val('');
         $('[name=type]').val(type);
           $('.form-check-input').prop('checked', false);
            $('.filter-form-design .list-items').removeClass('active');
        load_page_data(1);
        $('html, body').animate({
            scrollTop: $('.container').offset().top
        }, 'fast');
    });
    
    $(document).on("click", ".model_class", function(event) { 
        $('.model_class').removeClass('active'); 
        $('#model').val($(this).attr('data-id'));
        $(this).addClass('active'); 
        
    });
    
    function getModel(make){
            var html = [];
           
            var url = "{{ route('get_model') }}";
            if (make != '') {
                $.ajax({
                    type: "GET",
                    url: url,
                    data: {
                        make: make
                    },
                    dataType: "json",
                    success: function(responce) {
                        if (responce.status == 1) {
                            var data = responce.data;
                              html='';
                            for (var i = 0; i < data.length; i++) {
                                    html+='<li data-id="' + data[i]['model_id'] + '" class="list-items model_class">' + data[i]['title']+'</li>';
                            }
                             
                        }
                        $('.model').html(html);
                    },
                    error: function(error) {
                        console.log(error);
                    }
                });
            }
        }
        
        
        
        
     
</script>