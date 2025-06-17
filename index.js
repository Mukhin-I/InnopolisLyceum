document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('.has-submenu').forEach(item => {
    const submenu = item.querySelector('.submenu');

    item.addEventListener('mouseenter', () => {
      submenu.classList.add('visible');
    });
    item.addEventListener('mouseleave', () => {
      submenu.classList.remove('visible');
    });
  });
});


document.addEventListener('DOMContentLoaded', () => {
  const container = document.getElementById('videoContainer');
  const video     = document.getElementById('heroVideo');
  const overlay   = document.getElementById('playOverlay');

  container.addEventListener('click', () => {
    if (video.paused) {
      video.play();
      overlay.classList.add('hidden');
    } else {
      video.pause();
      overlay.classList.remove('hidden');
    }
  });
});
