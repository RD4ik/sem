document.addEventListener("DOMContentLoaded", () => {
  const params = new URLSearchParams(window.location.search);

  // ===== TEXT / NUMBER =====
  document.querySelectorAll("input[type=text], input[type=number]").forEach(input => {
    if (params.has(input.name)) {
      input.value = params.get(input.name);
    }
  });

  // ===== CHECKBOX =====
  document.querySelectorAll("input[type=checkbox]").forEach(cb => {
    if (params.has(cb.name)) {
      cb.checked = true;
    }
  });

  // ===== RADIO =====
  document.querySelectorAll("input[type=radio]").forEach(radio => {
    if (params.get(radio.name) === radio.value) {
      radio.checked = true;
    }
  });
});
