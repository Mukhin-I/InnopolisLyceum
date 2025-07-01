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

  document.addEventListener("DOMContentLoaded", function () {
    const cards = document.querySelectorAll(".card_progress");

    cards.forEach(card => {
      const dataBlock = card.querySelector(".how_much_gathered");
      const progressBar = card.querySelector(".gathered_underscore_fill");

      const gathered = parseInt(dataBlock.dataset.gathered, 10);
      const goal = parseInt(dataBlock.dataset.goal, 10);

      if (goal > 0) {
        const percent = Math.min(100, Math.round((gathered / goal) * 100));
        progressBar.style.width = percent + "%";
      }
    });
  });

