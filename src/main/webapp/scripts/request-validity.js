const deadlines = document.querySelectorAll('[data-valid-until]');

function updateRemainingValidity() {
    const now = Date.now();
    for (const deadline of deadlines) {
        const remaining = Date.parse(deadline.dateTime) - now;
        if (!Number.isFinite(remaining)) continue;

        const minutes = Math.floor(remaining / 60_000);
        if (remaining <= 0) {
            deadline.textContent = 'Срок истёк';
        } else if (minutes === 0) {
            deadline.textContent = 'Актуален ещё меньше минуты';
        } else {
            deadline.textContent = `Актуален ещё ${Math.floor(minutes / 60)} ч ${minutes % 60} мин`;
        }
    }
}

if (deadlines.length > 0) {
    updateRemainingValidity();
    setInterval(updateRemainingValidity, 15_000);
}
