// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

import "trix"
import "@rails/actiontext"
import 'jquery'
import 'jquery_ujs'

document.addEventListener('turbo:load', () => {

  const elements = document.querySelectorAll('.choicesSelect');
  elements.forEach(element => {
    new Choices(element);
  });

  document.addEventListener("keydown", function (event) {
    // Detect Cmd + K on Mac or Ctrl + K on Windows/Linux
    if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k") {
      event.preventDefault(); // Prevent default browser behavior

      let searchField = document.querySelector("#searchInput"); // Update with your actual search input ID
      if (searchField) {
        searchField.focus();
        searchField.select(); // Highlights existing text
      }
    }

    if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "d") {
      event.preventDefault(); // Prevent default browser behavior (bookmarking)

      let downloadButton = document.querySelector("#downloadButton"); // Update with your actual button ID
      if (downloadButton) {
        downloadButton.click(); // Simulate a button click
      }
    }

    // Detect Cmd + → (Mac) or Ctrl + → (Windows/Linux)
    if ((event.metaKey || event.ctrlKey) && event.key === "ArrowRight") {
      event.preventDefault(); // Prevent default browser behavior (e.g., navigating history)

      let nextButton = document.querySelector(".pagination li:last-child a"); // Update the selector if needed
      if (nextButton) {
        nextButton.click(); // Trigger a click on the next button
      }
    }

    // Detect Cmd + ← (Mac) or Ctrl + ← (Windows/Linux)
    if ((event.metaKey || event.ctrlKey) && event.key === "ArrowLeft") {
      event.preventDefault(); // Prevent default browser behavior (e.g., navigating history)

      let prevButton = document.querySelector(".pagination li:first-child a"); // Update the selector if needed
      if (prevButton) {
        prevButton.click(); // Trigger a click on the previous button
      }
    }
  });

  let elementsWithCommand = document.querySelectorAll("[title*='⌘']"); // Find all elements with ⌘ in title
  let shortcutMenu        = document.getElementById("keyboardShortcutMenu");
  let dropdownMenu        = document.querySelector("#keyboardShortcutMenu .dropdown-menu"); // Get the dropdown menu
  
  if (elementsWithCommand.length > 0 && dropdownMenu) {
    elementsWithCommand.forEach(el => {
      let listItem = document.createElement("li");
      let shortcutTitle = el.getAttribute("title");

      listItem.innerHTML = `<div class="px-3 mb-2">${shortcutTitle}</div>`;
      dropdownMenu.appendChild(listItem);
    });
  } else if (shortcutMenu) {
    shortcutMenu.remove(); // Remove the shortcut menu if there are no elements with ⌘
  }
})
