$(window).scroll(function() {
    if($(window).scrollTop() > 0) {
        $('.header').addClass('header-scroll');
    } else {
        $('.header').removeClass('header-scroll');
    }
}); 

$('.burger').click(function() {
    $('.header-nav').slideToggle();
});



$('.gallery-slider').slick({
	infinite: true,
	slidesToShow: 3,
	prevArrow: '.gallery-prev',
	nextArrow: '.gallery-next',
	responsive: [

    {
      breakpoint: 981,
      settings: {
        slidesToShow: 2,
      }
    },
    {
      breakpoint: 700,
      settings: {
        slidesToShow: 1,
        infinite: false,
        centerMode: true,
	      centerPadding: '30px',
        arrows: false,
      }
    },
  ]

});


if($(window).width() < 700) {

  $('.features-slider').slick({
    infinite: true,
    slidesToShow: 1,
    arrows: false,
    dots: true,
    appendDots: '.features-dots',
    adaptiveHeight: true,
  });
}
//new SimpleBar($('.works-content')[0], { autoHide: false });
