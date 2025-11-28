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

$(document).ready(function() {
  $('.form-select').niceSelect();
});


$('.gallery-slider').slick({
	infinite: true,
	slidesToShow: 4,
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


$('.investment-list-slick').slick({
	infinite: true,
	slidesToShow: 3,
	// prevArrow: '.gallery-prev',
	// nextArrow: '.gallery-next',
  prevArrow: '<img class="slick-prev" src="./images/left-sym.png" alt="">',
  nextArrow: '<img class="slick-next" src="./images/right-sym.png" alt="">',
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
$('.like-slider').slick({
	infinite: true,
	slidesToShow: 5,
  vertical: true,
  prevArrow: '<img class="slick-prev" src="https://jarsite.com/dealz_chain/public/frontend/images/left-sym.png" alt="">',
  nextArrow: '<img class="slick-next" src="https://jarsite.com/dealz_chain/public/frontend/images/right-sym.png" alt="">',
	responsive: [

    {
      breakpoint: 981,
      settings: {
        slidesToShow: 2,
        vertical: false,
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
        vertical: false,
      }
    },
  ]

});

// $('.investment-list').slick({
// 	infinite: true,
// 	slidesToShow: 3,
// 	prevArrow: '.gallery-prev',
// 	nextArrow: '.gallery-next',
// 	responsive: [

//     {
//       breakpoint: 981,
//       settings: {
//         slidesToShow: 2,
//       }
//     },
//     {
//       breakpoint: 700,
//       settings: {
//         slidesToShow: 1,
//         infinite: false,
//         centerMode: true,
// 	      centerPadding: '30px',
//         arrows: false,
//       }
//     },
//   ]

// });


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
