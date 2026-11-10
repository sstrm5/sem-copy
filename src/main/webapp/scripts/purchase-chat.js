const historyPanel = document.querySelector('[data-chat-url]');
const chatStatus = document.querySelector('[data-chat-status]');

if (historyPanel && chatStatus) {
    historyPanel.scrollTop = historyPanel.scrollHeight;
    let previousResponse;

    async function refreshChat() {
        if (!document.hidden) {
            try {
                const response = await fetch(historyPanel.dataset.chatUrl, {
                    redirect: 'manual',
                    signal: AbortSignal.timeout(8_000)
                });
                if (response.type === 'opaqueredirect' || response.status === 404) {
                    historyPanel.replaceChildren();
                    chatStatus.textContent = 'Чат недоступен. Обновите страницу.';
                    chatStatus.hidden = false;
                    return;
                }
                if (!response.ok) throw new Error('Chat unavailable');

                const markup = await response.text();
                if (markup !== previousResponse) {
                    const nearBottom = historyPanel.scrollHeight - historyPanel.scrollTop
                        - historyPanel.clientHeight < 32;
                    historyPanel.innerHTML = markup;
                    if (nearBottom) historyPanel.scrollTop = historyPanel.scrollHeight;
                    previousResponse = markup;
                }
                chatStatus.hidden = true;
            } catch {
                chatStatus.textContent = 'Не удалось обновить чат. Повторяем попытку.';
                chatStatus.hidden = false;
            }
        }
        setTimeout(refreshChat, 5_000);
    }

    setTimeout(refreshChat, 5_000);
}
