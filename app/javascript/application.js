// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

document.addEventListener("turbo:load", () => {
  const tbody = document.getElementById("products");

  if (!tbody) return;

  let draggingRow = null;

  tbody.querySelectorAll("tr").forEach((row) => {
    row.draggable = true;

    row.addEventListener("dragstart", () => {
      draggingRow = row;
      row.classList.add("dragging");
    });

    row.addEventListener("dragend", () => {
      row.classList.remove("dragging");

      saveOrder();

      draggingRow = null;
    });

    row.addEventListener("dragover", (event) => {
      event.preventDefault();

      if (!draggingRow) return;

      const targetRow = event.currentTarget;

      if (targetRow === draggingRow) return;

      const rect = targetRow.getBoundingClientRect();
      const middle = rect.top + rect.height / 2;

      if (event.clientY < middle) {
        tbody.insertBefore(draggingRow, targetRow);
      } else {
        tbody.insertBefore(draggingRow, targetRow.nextSibling);
      }
    });
  });

  function saveOrder() {
    const ids = [...tbody.querySelectorAll("tr")]
      .map((row) => row.dataset.id);

    fetch(window.productsSortPath, {
  method: "PATCH",
  headers: {
    "Content-Type": "application/json",
    "X-CSRF-Token": document.querySelector(
      'meta[name="csrf-token"]'
    ).content
  },
  body: JSON.stringify({
    ids: ids
  })
})
.then((response) => {
  console.log("並び順保存:", response.status);
})
.catch((error) => {
  console.error("並び順保存エラー:", error);
});
  }
});