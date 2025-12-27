(function () {
  var storageKey = 'portal_engagement_v1';

  function readCounts() {
    try {
      return JSON.parse(localStorage.getItem(storageKey)) || {};
    } catch (error) {
      return {};
    }
  }

  function writeCounts(counts) {
    localStorage.setItem(storageKey, JSON.stringify(counts));
  }

  function increment(category) {
    var counts = readCounts();
    counts[category] = (counts[category] || 0) + 1;
    writeCounts(counts);
  }

  document.addEventListener('click', function (event) {
    var target = event.target.closest('[data-track-category]');
    if (!target) {
      return;
    }
    increment(target.getAttribute('data-track-category'));
  });
})();
