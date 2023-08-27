const jQueryBridget = require('jquery-bridget');
const Flickity = require('flickity');
// make Flickity a jQuery plugin
jQueryBridget('flickity', Flickity, $);


// import Swiper JS
// import Swiper from 'swiper/swiper-bundle'

// const swiper = new Swiper('.swiper', {
//   speed: 400,
//   loop: true,
//   navigation: {
//     nextEl: '.next',
//     prevEl: '.prev',
//   },
//   pagination: {
//     el: ".swiper-pagination",
//     clickable: false,
//     renderBullet: function (index, className) {
//       return '<span class="' + className + '">' + (index + 1) + "</span>";
//     },
//   },
// })