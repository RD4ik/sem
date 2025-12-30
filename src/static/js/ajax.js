document.addEventListener("DOMContentLoaded", () => {
  const PAGE_SIZE = 15;

  const tourItems = [...document.querySelectorAll(".js-tour")];
  const loadBtn = document.getElementById("loadMoreBtn");

  let offset = 0;

  const hideAll = () => {
    tourItems.forEach(el => el.style.display = "none");
  };

  const renderChunk = () => {
    const nextItems = tourItems.slice(offset, offset + PAGE_SIZE);

    nextItems.forEach(el => {
      el.style.display = "flex";
    });

    offset += PAGE_SIZE;

    if (offset >= tourItems.length && loadBtn) {
      loadBtn.style.display = "none";
    }
  };

  hideAll();
  renderChunk();

  loadBtn?.addEventListener("click", renderChunk);
});
