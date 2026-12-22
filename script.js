// Arrow buttons for the photo carousels. They loop at both ends.
document.querySelectorAll('.carousel').forEach(function (carousel) {
  var track = carousel.querySelector('.track');
  function move(step) {
    var count = track.children.length;
    var now = Math.round(track.scrollLeft / track.clientWidth);
    track.scrollTo({ left: ((now + step + count) % count) * track.clientWidth, behavior: 'smooth' });
  }
  var prev = carousel.querySelector('.prev');
  if (!prev) return;
  prev.addEventListener('click', function () { move(-1); });
  carousel.querySelector('.next').addEventListener('click', function () { move(1); });
});
