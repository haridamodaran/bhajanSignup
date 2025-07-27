// Custom modal support for Finalize and Email List
// This file is included to ensure the modal JS runs even if Turbo is enabled

document.addEventListener('turbo:load', function() {
  var btn = document.getElementById('finalize-email-btn');
  var modal = document.getElementById('finalize-modal');
  var cancel = document.getElementById('modal-cancel');
  var proceed = document.getElementById('modal-proceed');
  var form = document.getElementById('finalize-email-form');
  if (btn && modal && cancel && proceed && form) {
    btn.onclick = function() { modal.style.display = 'block'; };
    cancel.onclick = function() { modal.style.display = 'none'; };
    proceed.onclick = function() { form.submit(); modal.style.display = 'none'; };
  }
});
