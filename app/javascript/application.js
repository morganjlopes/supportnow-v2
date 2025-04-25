// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

import "trix"
import "@rails/actiontext"
import 'jquery'
import 'jquery_ujs'
import "ahoy"

document.addEventListener('turbo:load', () => {

  ahoy.trackClicks(".ahoyClick");

  const htmlElement = document.documentElement;
  const switchElement = document.getElementById('darkModeSwitch');

  // Set the default theme to dark if no setting is found in local storage
  const currentTheme = localStorage.getItem('bsTheme') || 'dark';
  htmlElement.setAttribute('data-bs-theme', currentTheme);
  switchElement.checked = currentTheme === 'dark';
  
  switchElement.addEventListener('change', function () {
    if (this.checked) {
      htmlElement.setAttribute('data-bs-theme', 'dark');
      localStorage.setItem('bsTheme', 'dark');
    } else {
      htmlElement.setAttribute('data-bs-theme', 'light');
      localStorage.setItem('bsTheme', 'light');
    }
  });
  
  if ($('.datetimePicker').length != 0) {
    flatpickr(".datetimePicker", {
      enableTime: true,
      altInput: true,
      dateFormat: "Y-m-d H:i",
      altFormat: "F j, Y G:i K",
    });
  }

  if ($('.multiDatePicker').length != 0) {
    flatpickr(".multiDatePicker", {
      // enableTime: true,
      altInput: true,
      inline: true,
      dateFormat: "Y-m-d",
      mode: 'multiple',
      altFormat: "F j Y",
      minDate: new Date()
    });
  }

  if ($('.timePicker').length != 0) {
    flatpickr(".timePicker", {
      // enableTime: true,
      enableTime: true,
      noCalendar: true,
      dateFormat: "h:i K",
    });
  }

  const intendedGiftInput = document.querySelector('#intended_gift_in_dollars');
  if (intendedGiftInput) {
    intendedGiftInput.addEventListener('input', () => {
      const dataInsertElements = document.querySelectorAll('.data-insert');
      dataInsertElements.forEach(element => {
        element.classList.remove('active');
      });
    });
  }

  // only allow numbers in intendedGiftInput and add commas where appropriate
  if (intendedGiftInput) {
    intendedGiftInput.addEventListener('change', (event) => {
      const value = event.target.value.replace(/[^0-9]/g, ''); // Remove non-numeric characters
      const formattedValue = value.replace(/\B(?=(\d{3})+(?!\d))/g, ','); // Add commas
      event.target.value = formattedValue; // Set the formatted value back to the input
      const dataInsertElements = document.querySelectorAll('.data-insert');
      dataInsertElements.forEach(element => {
        element.classList.remove('active');
      });
    });
  }
  
  // when a link with class 'data-insert' is clicked, insert data-content from the link into data-target
  document.querySelectorAll('.data-insert').forEach(link => {
    link.addEventListener('click', (event) => {
      event.preventDefault()
      const target = document.querySelector(link.getAttribute('data-target'));
      const content = link.getAttribute('data-content');

      link.classList.add('active');

      link.parentElement.querySelectorAll('.data-insert').forEach(sibling => {
        if (sibling !== link) {
          sibling.classList.remove('active');
        }
      });

      if (target && content) {
        if (target.tagName === 'INPUT' || target.tagName === 'TEXTAREA') {
          target.value = content;
        } else {
          target.innerHTML += content;
        }
      }
    })
  })

  document.querySelectorAll('.targetValueChange').forEach(link => {
    link.addEventListener('click', (event) => {
      event.preventDefault()

      const target = document.querySelector(link.getAttribute('data-target'));
      target.value = link.getAttribute('data-value');
    })
  })

  const choices_elements = document.querySelectorAll('.choicesSelect');
  choices_elements.forEach(element => {
    new Choices(element, {
      removeItemButton: true,
      removeItems: true,
    });
  });

  const choice_input_elements = document.querySelectorAll('.choicesInput');
  choice_input_elements.forEach(element => {
    new Choices(element, {
      addItems: true,
      removeItems: true,
      removeItemButton: true,
      duplicateItemsAllowed: false,
    });
  });

  // when .btn-check.data-toggle is clicked, I want to toggle the visibility of the elements .data-toggle-target AND hide the data-toggle-target of the sibling
  document.querySelectorAll('.btn-check[data-toggle-target]').forEach(button => {
    button.addEventListener('click', () => {
      const targetSelector = button.dataset.toggleTarget;
      const targetElement = document.querySelector(targetSelector);
  
      if (!targetElement) return;
  
      // Find all toggle buttons in the same group
      const buttonGroup = button.closest('.btn-group');
      const allButtons = buttonGroup.querySelectorAll('.btn-check[data-toggle-target]');
  
      allButtons.forEach(btn => {
        const selector = btn.dataset.toggleTarget;
        const element = document.querySelector(selector);
        if (!element) return;
        
        btn.classList.remove('active');
        
        if (btn === button) {
          element.classList.remove('d-none');
        } else {
          element.classList.add('d-none');
        }
      });
    });
  });

  // make .flash-alerts slide up after 5 seconds
  const flashAlerts = document.querySelectorAll('.flash-alert');
  flashAlerts.forEach(alert => {
    setTimeout(() => {
      alert.classList.add('d-none');
    }, 5000);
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
    let nextButton = document.querySelector(".pagination li:last-child a"); // Update the selector if needed
    if (nextButton && (event.metaKey || event.ctrlKey) && event.key === "ArrowRight") {
      event.preventDefault(); // Prevent default browser behavior (e.g., navigating history)

      nextButton.click(); // Trigger a click on the next button
    }

    // Detect Cmd + ← (Mac) or Ctrl + ← (Windows/Linux)
    let prevButton = document.querySelector(".pagination li:first-child a"); // Update the selector if needed
    if (prevButton && (event.metaKey || event.ctrlKey) && event.key === "ArrowLeft") {
      event.preventDefault(); // Prevent default browser behavior (e.g., navigating history)

      prevButton.click(); // Trigger a click on the previous button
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

  const form = document.querySelector('form');

  // Run only if the form contains add_fields or remove_fields buttons
  if (form && (document.querySelector('.add_fields') || document.querySelector('.remove_fields'))) {
    form.addEventListener('click', function (event) {
      if (event.target.classList.contains('add_fields')) {
        event.preventDefault();

        let time = new Date().getTime();
        let id = event.target.dataset.id;
        let fields = event.target.dataset.fields;

        if (id && fields) {
          let regex = new RegExp(id, 'g');
          let newFields = fields.replace(regex, time);
          event.target.insertAdjacentHTML('beforebegin', newFields);
        }
      }

      if (event.target.classList.contains('remove_fields')) {
        event.preventDefault();

        let hiddenInput = event.target.previousElementSibling;
        if (hiddenInput && hiddenInput.type === 'hidden') {
          hiddenInput.value = '1';
        }

        let fieldset = event.target.closest('fieldset');
        if (fieldset) {
          fieldset.style.display = 'none';
        }
      }
    });
  }

  const cardElementDiv = document.getElementById("card-element");
  const checkoutForm  = document.getElementById("donationPaymentMethod");
  const submitButton  = document.getElementById("submit-button");
  const errorDisplay  = document.getElementById("card-errors");

  if (!cardElementDiv) return; // Exit if not on payment page

  const publicKey    = cardElementDiv.dataset.publicKey;
  const intentSecret = cardElementDiv.dataset.intentSecret;
  const returnUrl    = cardElementDiv.dataset.returnUrl || "/thank_you";
  
  const appearance = {
    variables: {
      colorPrimary:     '#3fa9f5',
      colorPrimaryText: '#3fa9f5'
    },
    rules: {
      '.AccordionItem': {
        borderRadius: '1rem',
        borderColor:  '#0000002d',
      },
    }
  };

  const options = {
    layout: {
      type:                'accordion',
      defaultCollapsed:    false,
      radios:             false,
      spacedAccordionItems: true
    }
  };

  const stripe         = Stripe(publicKey);
  const elements       = stripe.elements({ clientSecret: intentSecret, appearance });
  const paymentElement = elements.create('payment', options);

  paymentElement.mount("#card-element");

  paymentElement.on("change", (event) => {
    if (errorDisplay) {
      errorDisplay.textContent = event.error ? event.error.message : "";
    }
  });

  checkoutForm.addEventListener("submit", async (e) => {
    e.preventDefault();
    
    // Disable form submission to prevent double charges
    submitButton.disabled = true;
    if (errorDisplay) {
      errorDisplay.textContent = "";
    }

    try {
      const { error } = await stripe.confirmPayment({
        elements,
        confirmParams: {
          return_url: returnUrl,
        },
        redirect:  'if_required',
      });

      if (error) {
        if (errorDisplay) {
          errorDisplay.textContent = error.message || "An unexpected error occurred.";
        }
        console.error("Payment failed:", error);
        submitButton.disabled = false;
      } else {
        // allow the form to submit
        checkoutForm.submit();
      }
    } catch (err) {
      console.error("Payment error:", err);
      if (errorDisplay) {
        errorDisplay.textContent = "An unexpected error occurred. Please try again.";
      }
      submitButton.disabled = false;
    }
  });
})
