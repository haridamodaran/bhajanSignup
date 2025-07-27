document.addEventListener('DOMContentLoaded', function() {
  var dateInput = document.querySelector('input[type="date"][name="date"]');
  if (!dateInput) return;

  // Dates with signups, passed from Rails as a data attribute
  var boldDates = (dateInput.dataset.boldDates || '').split(',').filter(Boolean);

  flatpickr(dateInput, {
    dateFormat: 'Y-m-d',
    disable: [],
    onDayCreate: function(dObj, dStr, fp, dayElem) {
      var date = dayElem.dateObj;
      var ymd = date.toISOString().slice(0, 10);
      if (boldDates.includes(ymd)) {
        dayElem.innerHTML = '<strong>' + dayElem.innerHTML + '</strong>';
      }
    }
  });
});
