document.addEventListener("DOMContentLoaded", () => {
  const minRange = document.getElementById("priceMinRange");
  const maxRange = document.getElementById("priceMaxRange");
  const minInput = document.getElementById("priceMinInput");
  const maxInput = document.getElementById("priceMaxInput");
  const track = document.querySelector(".price-track");

  const MIN = 0;
  const MAX = 3000000;
  const GAP = 10000;

  const params = new URLSearchParams(window.location.search);

  let minVal = Number(params.get("priceMin")) || MIN;
  let maxVal = Number(params.get("priceMax")) || MAX;

  function updateTrack() {
    const percentMin = (minVal / MAX) * 100;
    const percentMax = (maxVal / MAX) * 100;

    track.style.left = percentMin + "%";
    track.style.width = (percentMax - percentMin) + "%";
  }

  function sync(from) {
    if (maxVal - minVal < GAP) {
      if (from === "min") minVal = maxVal - GAP;
      else maxVal = minVal + GAP;
    }

    minRange.value = minVal;
    maxRange.value = maxVal;
    minInput.value = minVal;
    maxInput.value = maxVal;

    updateTrack();
  }

  minRange.value = minVal;
  maxRange.value = maxVal;
  minInput.value = minVal;
  maxInput.value = maxVal;

  updateTrack();

  minRange.addEventListener("input", e => {
    minVal = +e.target.value;
    sync("min");
  });

  maxRange.addEventListener("input", e => {
    maxVal = +e.target.value;
    sync("max");
  });

  minInput.addEventListener("change", e => {
    minVal = +e.target.value || MIN;
    sync("min");
  });

  maxInput.addEventListener("change", e => {
    maxVal = +e.target.value || MAX;
    sync("max");
  });
});
