<script src="{{ asset('frontend/js/jquery.maskedinput.min8bcf.js?id=30') }}"></script>
<script src="{{ asset('frontend/js/sweetalert.min8bcf.js?id=30') }}"></script>
<script src="{{ asset('frontend/js/slick.min8bcf.js?id=30') }}"></script>
<script src="{{ asset('frontend/js/jquery.nice-select.min.js') }}"></script>
<script src="{{ asset('frontend/js/core8bcf.js?id=30') }}"></script>
<script src="{{ asset('frontend/js/common8bcf.js') }}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/ekko-lightbox/5.3.0/ekko-lightbox.js"></script>
<script src="{{ asset('frontend/js/bootstrap.min.js') }}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/js/all.min.js"></script>
<script src="{{ asset('frontend/js/toaster.min.js') }}"></script>

<script type="text/javascript" src="https://maps.googleapis.com/maps/api/js?key=AIzaSyB8QkOt74HuPCD8N6m1OfwSzyb0NWnjorg&v=weekly&libraries=places"></script>
<script>

$(".carousel-fullscreen").click(function () {
	var id = $(this).attr("href");
	$(id).find(".active").ekkoLightbox({
		type: "image"
	});
});

if ($("[id^=carousel-thumbs] .carousel-item").length < 2) {
	$("#carousel-thumbs [class^=carousel-control-]").remove();
	$("#carousel-thumbs").css("padding", "0 5px");
}
$("#carousel").on("slide.bs.carousel", function (e) {
	var id = parseInt($(e.relatedTarget).attr("data-slide-number"));
	var thumbNum = parseInt(
		$("[id=carousel-selector-" + id + "]")
			.parent()
			.parent()
			.attr("data-slide-number")
	);
	$("[id^=carousel-selector-]").removeClass("selected");
	$("[id=carousel-selector-" + id + "]").addClass("selected");
	$("#carousel-thumbs").carousel(thumbNum);
});

    toastr.options = {
        "closeButton": false,
        "debug": false,
        "newestOnTop": false,
        "progressBar": false,
        "rtl": false,
        "positionClass": "toast-top-right",
        "preventDuplicates": false,
        "onclick": null,
        "showDuration": 300,
        "hideDuration": 1000,
        "timeOut": 2000,
        "extendedTimeOut": 1000,
        "showEasing": "swing",
        "hideEasing": "linear",
        "showMethod": "fadeIn",
        "hideMethod": "fadeOut"
    }

    $(document).ready(function() {
        @if (\Session::has('error') && \Session::get('error') != null)
            toastr.error("{{ \Session::get('error') }}", 'Error');
        @endif
        @if (session('message') && session('message') != null)
            toastr.success("{{ session('message') }}", 'Success');
        @endif
        @if (\Session::has('success') && \Session::get('success') != null)
            toastr.success("{{ \Session::get('success') }}", 'Success');
        @endif
        $('.card-link').click(function() {
            $(this).parent().toggleClass('active');
        });
    });

    $(document).on('change','.head_nav',function(e){
        var link=$(this).val();
        if(link=="logout"){
            $('#logout').submit();
        }else{
        $('.nice-select').val('');
        $('.nice-select').niceSelect('update'); 
        window.location = link;
        }
    });
    function clearResetForm() {
        $('.email_error').html('');
        $('.mobile_error').html('');
        $('.reset_password_error').html('');
        $('.email_error').html('');
        $('.login_error').html('');

    }
    function submitResetForm() {
        clearResetForm();
        let email = $('#user_email').val();
        let password = $('#reset_password').val();
        let reset_token = $('#reset_token').val();
        let password_confirmation = $('#pass_confirmation').val();

        if (password == "" || password == undefined) {
            $('.reset_password_error').html('Please enter your password.');
            // alert('Enter Password');
            $('#reset_password').focus();
            return;
        } else if (password_confirmation == "" || password_confirmation == undefined) {
            $('.password_confirmation_error').html('Please re-enter password');
            // alert('Re Enter Password');
            $('#pass_confirmation').focus();
            return;
        }
        if (password != password_confirmation) {
            $('.password_confirmation_error').html('Please Enter Same Password in Confirm Password.');
            // alert('Re Enter Password');
            $('#pass_confirmation').focus();
            return;
        }
        // var strongRegex = new RegExp("^(?=.*[!@#\$%\^&\*])(?=.{8,})");
        // if(password.length < 8  || strongRegex.test(password) == false){
        //     $('.reset_password_error').html("Password must be minimum 8 characters with 1 Special character.");
        //     $('#reset_password').focus();
        //     return;
        // }
        $.ajax({
            type: 'POST',
            url: "{{ route('frontend.reset_password') }}",
            data: {
                _token: '{{ csrf_token() }}',
                email: email,
                password: password,
                password_confirmation: password_confirmation,
                reset_token: reset_token,
            },
            success: function(response) {
                if (response.IsValid == true) {
                    toastr.success('Reset successfully', 'Success');
                    window.location.assign("{{ route('home') }}");
                } else {
                    toastr.error(response.Message, 'Error');
                }

            }
        });
    }

    var map;
    var usermarker;
    var geocoder;
    var currentLat =$('#latitude').val();//25.204819;
    var currentLong =$('#longitude').val();// 55.270931;
    $("#location").val(currentLat+","+currentLong);

    currentlocation = {
        "lat": parseFloat(currentLat),
        "lng": parseFloat(currentLong),
    };

    function initMap2() {
        console.log("init map 2")
        map2 = new google.maps.Map(document.getElementById('map_canvas_branch'), {
            center: {
                lat: currentlocation.lat,
                lng: currentlocation.lng
            },
            zoom: 14,
            gestureHandling: 'greedy',
            mapTypeControl: false,
            mapTypeControlOptions: {
                style: google.maps.MapTypeControlStyle.DROPDOWN_MENU
            },
            streetViewControlOptions: {
                position: google.maps.ControlPosition.LEFT_BOTTOM
            },
        });

        geocoder = new google.maps.Geocoder();

        // geocoder2 = new google.maps.Geocoder;
        usermarker = new google.maps.Marker({
            position: {
                lat: currentlocation.lat,
                lng: currentlocation.lng
            },
            map: map2,
            draggable: true,

            animation: google.maps.Animation.BOUNCE
        });

    }
    if (typeof currentLat !== "undefined" && typeof currentLong !== "undefined") {
    initMap2();
    }
    
   function fixSidebarOnScroll() {
        var $sidebar = $('#sidebar-filter');
        var sidebarTop = $sidebar.position().top+500;
        var blogHeight = $('#real-es').outerHeight() + 170;
        var windowScrollTop = $(window).scrollTop();
        if (windowScrollTop >= blogHeight) {
            $sidebar.removeClass('sticky',2000);
        }
        else if (windowScrollTop >= sidebarTop) {
                $sidebar.addClass('sticky', 2000);
        }
    }
    $(window).scroll(function() {    
    var scroll = $(window).scrollTop();
    if (scroll >= 500) {
        $("#sidebar-filter").addClass("sidebar-fix");
    }
     else {
        $("#sidebar-filter").removeClass("sidebar-fix");
    }
});
$(document).ready(function(){
$('.filter-form-design .form-grouph>div .list-items').click(function(){
$(this).parents('.collapse').removeClass('show');
});
});
$(document).ready(function() {                      
    $('body').addClass('link-active');  
    setTimeout(function() {
        $('body').removeClass('link-active');
    }, 4000)
});
</script>
