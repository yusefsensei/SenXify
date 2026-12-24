import { call, callForm } from '../api.js?v=0.0.53';
import { escapeHtml, copyToClipboard, toast, blobToDataUrl } from '../utils.js?v=0.0.53';
import { hapticImpact, hapticNotify, openLink } from '../telegram.js?v=0.0.52';
import { startUrlGatewayFlow, startTonpayCustomFlow, startAtlaspayCustomFlow, stripEmoji } from '../payment-ui.js?v=0.0.77';
import { cancelVerifyPayment } from '../card-verify.js?v=0.0.8';
import { getToken } from '../state.js';

const MIN_TOPUP = 1000;
const MAX_TOPUP = 1000000;
const POLL_MS = 6000;

function faNum(value) {
    return Math.max(0, Math.round(Number(value) || 0)).toLocaleString('fa-IR');
}

function faTime(totalSec) {
    const s = Math.max(0, Math.floor(Number(totalSec) || 0));
    const m = Math.floor(s / 60);
    const r = s % 60;
    const toFa = (v) => String(v).padStart(2, '0').replace(/\d/g, (d) => '۰۱۲۳۴۵۶۷۸۹'[d]);
    return `${toFa(m)}:${toFa(r)}`;
}

function formatCard(rawNumber, last4) {
    const digits = String(rawNumber || '').replace(/\D/g, '');
    if (digits) return digits.replace(/(\d{4})(?=\d)/g, '$1 ');
    const tail = String(last4 || '').replace(/\D/g, '').slice(-4);
    return tail ? `**** **** **** ${tail}` : '—';
}

function cardCopyValue(rawNumber, last4) {
    return String(rawNumber || '').replace(/\s+/g, '') || String(last4 || '').replace(/\s+/g, '');
}

function parseHashParams() {
    const raw = String((typeof location !== 'undefined' && location.hash) || '');
    const idx = raw.indexOf('?');
    return new URLSearchParams(idx >= 0 ? raw.slice(idx + 1) : '');
}

function normalizeMethodId(raw) {
    const value = String(raw || '').trim().toLowerCase();
    if (value.startsWith('carttocart') || value === 'cart to cart') return 'carttocart';
    return value;
}

function isCartMethod(method) {
    return normalizeMethodId(method && method.id) === 'carttocart';
}

function isCryptoMethod(method) {
    const id = normalizeMethodId(method && method.id);
    return (method && method.kind === 'crypto_offline') || id === 'digitaltron' || id === 'crypto_offline';
}

function isVerifyData(data) {
    return !!(data && data.verify && typeof data.verify === 'object' && Number(data.verify.payable_rial) > 0);
}

export async function recharge(view) {
    const params = parseHashParams();
    const amountParam = Math.round(Number(params.get('amount')) || 0);
    const checkoutId = String(params.get('checkout_id') || '');
    const purchaseUsername = String(params.get('purchase_username') || params.get('username') || '');
    const renewUsername = String(params.get('renew_username') || '');
    const resumeOrderId = String(params.get('order_id') || '');
    const isCheckout = !!(checkoutId || purchaseUsername || renewUsername);
    let baseAmount = amountParam > 0 && (isCheckout || (amountParam >= MIN_TOPUP && amountParam <= MAX_TOPUP)) ? amountParam : 100000;

    const state = {
        methods: [],
        methodsData: {},
        selectedMethod: null,
        currentData: null,
        extraFields: {},
        orderId: '',
        verify: null,
        receiptFile: null,
        receiptSubmitted: false,
        busy: false,
        finished: false,
        pollTimer: null,
        clockTimer: null,
        polling: false,
        stopLeaveReset: null,
        realPanel: 'waiting',
    };

    view.innerHTML = shellHtml();

    const $waitBody = view.querySelector('#payWaitBody');
    const $tabs = Array.from(view.querySelectorAll('.pay-tab'));
    const $panels = Array.from(view.querySelectorAll('.pay-panel'));
    const $copyToast = view.querySelector('#copyToast');
    const $copyToastText = view.querySelector('#copyToastText');
    let copyToastTimer = null;

    function showCopy(message) {
        if (!$copyToast || !$copyToastText) return;
        $copyToastText.textContent = message;
        $copyToast.hidden = false;
        if (copyToastTimer) clearTimeout(copyToastTimer);
        copyToastTimer = setTimeout(() => { $copyToast.hidden = true; }, 2200);
    }

    function paintTabs(activeKey) {
        $tabs.forEach((tab) => {
            const active = tab.dataset.pstate === activeKey;
            tab.className = `pay-tab py-1.5 px-1 rounded-sm font-label text-label-md ${active ? 'bg-primary text-on-primary' : 'text-on-surface'}`;
        });
    }

    function setPanel(key) {
        state.realPanel = key;
        paintTabs(key);
        $panels.forEach((panel) => {
            panel.hidden = panel.id !== `payPanel-${key}`;
        });
    }

    function stopTimers() {
        if (state.pollTimer) clearInterval(state.pollTimer);
        if (state.clockTimer) clearInterval(state.clockTimer);
        state.pollTimer = null;
        state.clockTimer = null;
    }

    function survive() {
        if (!view.isConnected) {
            stopTimers();
            return false;
        }
        return true;
    }

    function paintMethodRow() {
        const row = view.querySelector('#payMethodRow');
        if (!row) return;
        const list = state.methods;
        if (list.length < 2) {
            row.hidden = true;
            return;
        }
        row.hidden = false;
        row.innerHTML = `
            <span class="font-label text-label-md text-on-surface-variant">روش پرداخت</span>
            <div class="flex flex-wrap gap-gutter-xs">
                ${list.map((m) => {
                    const active = state.selectedMethod && state.selectedMethod.id === m.id;
                    return `<button type="button" data-pay-method="${escapeHtml(String(m.id))}" class="px-gutter-md py-gutter-xs rounded-full border font-label text-label-md transition-colors duration-state-change ${active ? 'bg-primary-container border-primary text-on-primary-container' : 'bg-surface-container border-outline-variant text-on-surface'}">${escapeHtml(stripEmoji(m.label || m.id))}</button>`;
                }).join('')}
            </div>
        `;
        row.querySelectorAll('[data-pay-method]').forEach((btn) => {
            btn.addEventListener('click', () => {
                const id = btn.getAttribute('data-pay-method');
                const method = state.methods.find((m) => String(m.id) === String(id));
                if (method) selectMethod(method);
            });
        });
    }

    function renderLoading(message = 'در حال آماده‌سازی پرداخت…') {
        $waitBody.innerHTML = `
            <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex items-center justify-center">
                <span class="font-body text-body-sm text-on-surface-variant">${escapeHtml(message)}</span>
            </section>
        `;
    }

    function renderError(message, retry = true) {
        stopTimers();
        $waitBody.innerHTML = `
            <section class="bg-surface-container border border-error/50 rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-md">
                <div class="w-14 h-14 rounded-full bg-error-container text-on-error-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg">error</span>
                </div>
                <h2 class="font-headline text-headline-md text-on-surface">پرداخت آماده نشد</h2>
                <p class="font-body text-body-sm text-on-surface-variant">${escapeHtml(message)}</p>
                ${retry ? '<button id="payRetryBtn" type="button" class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg">تلاش مجدد</button>' : ''}
                <a href="#/wallet" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">بازگشت به کیف پول</a>
            </section>
        `;
        setPanel('waiting');
        const retryBtn = $waitBody.querySelector('#payRetryBtn');
        if (retryBtn) retryBtn.addEventListener('click', () => { initPayment(state.selectedMethod); });
    }

    function renderPending(data, message) {
        stopTimers();
        const left = Math.max(0, Number(data.remaining_sec) || 0);
        $waitBody.innerHTML = `
            <section class="bg-surface-container border border-warning/50 rounded-xl p-gutter-xl flex flex-col gap-gutter-lg">
                <div class="flex flex-col items-center text-center gap-gutter-sm">
                    <div class="w-14 h-14 rounded-full bg-warning-container text-on-warning-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-headline-lg">hourglass_top</span>
                    </div>
                    <h2 class="font-headline text-headline-md text-on-surface">یک پرداخت ناتمام دارید</h2>
                    <p class="font-body text-body-sm text-on-surface-variant">${escapeHtml(message || 'برای ایجاد پرداخت جدید، ابتدا پرداخت قبلی را تکمیل یا لغو کنید.')}</p>
                </div>
                <div class="bg-surface-container-low border border-outline-variant rounded-lg p-gutter-md flex flex-col gap-gutter-sm text-body-sm">
                    <div class="flex justify-between"><span class="text-on-surface-variant">مبلغ قابل واریز</span><span class="text-secondary font-title text-title-sm tabular-nums">${escapeHtml(faNum(data.payable_toman || data.amount || 0))} تومان</span></div>
                    <div class="flex justify-between"><span class="text-on-surface-variant">باقی‌مانده</span><span class="text-on-surface tabular-nums">${left > 0 ? faTime(left) : '—'}</span></div>
                    <div class="flex justify-between"><span class="text-on-surface-variant">کد پیگیری</span><span class="text-on-surface font-mono text-mono-sm" dir="ltr">${escapeHtml(String(data.order_id || ''))}</span></div>
                </div>
                <a href="#/watch/${encodeURIComponent(String(data.order_id || ''))}" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg">ادامه پرداخت قبلی</a>
                <button id="cancelPendingBtn" type="button" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface font-label text-label-md">لغو پرداخت قبلی</button>
            </section>
        `;
        setPanel('waiting');
        const cancelBtn = $waitBody.querySelector('#cancelPendingBtn');
        if (cancelBtn) {
            cancelBtn.addEventListener('click', async () => {
                cancelBtn.disabled = true;
                try {
                    await cancelVerifyPayment(data.order_id);
                    hapticNotify('success');
                    toast('پرداخت قبلی لغو شد. پرداخت جدید در حال آماده‌سازی است.', 'success', 4000);
                    await initPayment(state.selectedMethod);
                } catch (err) {
                    hapticNotify('error');
                    toast(err.message || 'لغو پرداخت انجام نشد', 'error', 5000);
                    cancelBtn.disabled = false;
                }
            });
        }
    }

    function renderMethodPay(method) {
        stopTimers();
        const id = normalizeMethodId(method && method.id);
        const label = stripEmoji((method && method.label) || (method && method.id) || 'پرداخت');
        const hint = id === 'crypto_offline' || id === 'digitaltron'
            ? 'مبلغ شارژ را با ارز دیجیتال پرداخت می‌کنی. ادامه را بزن تا ارز و شبکه را انتخاب کنی.'
            : 'با ادامه، به درگاه پرداخت این روش منتقل می‌شوی. پس از تایید، مبلغ به کیف پول اضافه می‌شود.';
        $waitBody.innerHTML = `
            <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <div class="flex items-center justify-between">
                    <div class="flex flex-col">
                        <span class="font-body text-body-sm text-on-surface-variant">روش پرداخت انتخابی</span>
                        <h2 class="font-title text-title-md text-on-surface">${escapeHtml(label)}</h2>
                    </div>
                    <span class="material-symbols-outlined text-headline-md text-secondary">credit_card</span>
                </div>
                <div class="pt-gutter-sm border-t border-outline-variant flex items-center justify-between">
                    <span class="font-body text-body-sm text-on-surface-variant">مبلغ شارژ کیف پول</span>
                    <span class="font-title text-title-md text-secondary tabular-nums">${escapeHtml(faNum(baseAmount))} تومان</span>
                </div>
                <p class="font-body text-body-sm text-on-surface-variant">${escapeHtml(hint)}</p>
                <button id="payStartBtn" type="button" class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg shadow-lg shadow-primary/30">پرداخت و ادامه</button>
            </section>
        `;
        setPanel('waiting');
        const startBtn = $waitBody.querySelector('#payStartBtn');
        if (startBtn) {
            startBtn.addEventListener('click', async () => {
                if (isCryptoMethod(method)) {
                    await openCryptoOffline();
                    return;
                }
                if (method && method.kind === 'url' && method.url) {
                    openLink(String(method.url));
                    return;
                }
                await initPayment(method);
            });
        }
    }

    async function openCryptoOffline() {
        try {
            const mod = await import('./crypto-offline.js?v=4');
            if (mod && typeof mod.renderCryptoOffline === 'function') {
                mod.renderCryptoOffline(view, {
                    amount: baseAmount,
                    checkoutId,
                    purchaseUsername: purchaseUsername || null,
                    onBack: () => recharge(view),
                });
                return;
            }
        } catch (_) { }
        toast('پرداخت ارز آفلاین در دسترس نیست', 'error', 4000);
    }

    function renderWaiting(data, extraFields = {}) {
        state.currentData = data;
        state.extraFields = extraFields || {};
        state.orderId = String(data.order_id || '');
        const verify = isVerifyData(data) ? data.verify : null;
        state.verify = verify;
        const payableToman = Number(verify ? verify.payable_toman : (data.amount || baseAmount)) || 0;
        const payableRial = Number(verify ? verify.payable_rial : (data.amount_rial || payableToman * 10)) || 0;
        const creditedToman = Number(data.credited_toman || baseAmount) || payableToman;
        const cards = (Array.isArray(data.cards) && data.cards.length ? data.cards : [{
            number: data.card_number,
            last4: data.card_number_last4,
            name: data.name_card,
        }]).filter((card) => card && (card.number || card.last4));
        const primary = cards[0] || { number: '', last4: '', name: '' };
        const primaryNumber = formatCard(primary.number, primary.last4);
        const primaryCopy = cardCopyValue(primary.number, primary.last4);
        const extraCards = cards.slice(1);

        $waitBody.innerHTML = `
            <section aria-label="مبلغ قابل واریز" class="pay-ticket relative overflow-hidden rounded-2xl flex flex-col gap-gutter-md">
                <div class="pay-ticket-head">
                    <span class="pay-ticket-icon material-symbols-outlined" aria-hidden="true">receipt_long</span>
                    <span class="pay-ticket-eyebrow">مبلغ قابل واریز</span>
                    <span class="pay-ticket-badge">دقیق</span>
                </div>
                <div class="pay-ticket-amount">
                    <span id="payAmountToman" class="pay-ticket-value tabular-nums">${escapeHtml(faNum(payableToman))}</span>
                    <span class="pay-ticket-unit">تومان</span>
                </div>
                <p class="pay-ticket-sub">دقیقاً همین مبلغ را واریز کن · معادل <b class="tabular-nums">${escapeHtml(faNum(payableRial))}</b> ریال</p>
                <div class="pay-ticket-rule" aria-hidden="true"></div>
                <div class="pay-ticket-actions">
                    <button id="copyTomanBtn" type="button" class="pay-ticket-copy">
                        <span class="material-symbols-outlined" aria-hidden="true">content_copy</span>
                        <span>کپی تومان</span>
                    </button>
                    <button id="copyRialBtn" type="button" class="pay-ticket-copy">
                        <span class="material-symbols-outlined" aria-hidden="true">content_copy</span>
                        <span>کپی ریال</span>
                    </button>
                </div>
            </section>

            <section aria-label="توضیحات مبلغ" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-md flex flex-col gap-1">
                <p class="font-body text-body-sm text-on-surface-variant text-balance">
                    <strong class="text-on-surface font-title">چرا عدد رُند نیست؟</strong>
                    این عدد مخصوص توست تا واریزت خودکار شناخته شود.
                </p>
                <p class="font-body text-body-sm text-on-surface-variant tabular-nums">
                    کیف پولت کامل <strong id="creditedAmountText" class="text-on-surface font-title">${escapeHtml(faNum(creditedToman))} تومان</strong> شارژ می‌شود.
                </p>
            </section>

            <section aria-label="شماره کارت مقصد" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <div class="flex items-center justify-between">
                    <span class="font-body text-body-sm text-on-surface-variant">شماره کارت</span>
                    <span class="material-symbols-outlined text-title-md text-secondary">credit_card</span>
                </div>
                <div class="flex flex-col items-center gap-gutter-xs py-gutter-xs">
                    <span id="destCardNumber" dir="ltr" class="font-mono text-headline-md text-on-surface tracking-widest tabular-nums">${escapeHtml(primaryNumber)}</span>
                    <span class="font-body text-body-sm text-on-surface-variant">
                        به نام <strong id="destAccountHolder" class="text-on-surface font-title">${escapeHtml(primary.name || '—')}</strong>
                    </span>
                </div>
                <button id="copyCardBtn" type="button" class="pay-copy w-full py-gutter-md px-gutter-lg rounded-md bg-gradient-to-r from-primary to-primary-container text-on-primary font-label text-label-lg shadow-lg shadow-primary/30 flex items-center justify-center gap-gutter-sm hover:opacity-95 active:scale-95 transition-transform duration-state-change">
                    <span class="material-symbols-outlined text-title-md">content_copy</span>
                    <span>کپی شماره کارت</span>
                </button>
                ${extraCards.length ? `
                <div class="pt-gutter-sm border-t border-outline-variant flex flex-col gap-gutter-sm">
                    ${extraCards.map((card, idx) => {
                        const num = formatCard(card.number, card.last4);
                        const copy = cardCopyValue(card.number, card.last4);
                        return `<div class="flex items-center justify-between gap-gutter-sm">
                            <div class="flex flex-col">
                                <span class="font-body text-body-sm text-on-surface-variant">کارت مقصد ${escapeHtml(faNum(idx + 2))}</span>
                                <span dir="ltr" class="font-mono text-title-sm text-on-surface tracking-widest">${escapeHtml(num)}</span>
                                <span class="font-body text-body-sm text-on-surface-variant">به نام ${escapeHtml(card.name || '—')}</span>
                            </div>
                            <button type="button" data-copy-card="${escapeHtml(copy)}" class="w-9 h-9 rounded-full bg-surface-container-high text-on-surface flex items-center justify-center" aria-label="کپی شماره کارت">
                                <span class="material-symbols-outlined text-title-sm">content_copy</span>
                            </button>
                        </div>`;
                    }).join('')}
                </div>` : ''}
            </section>

            <section aria-label="وضعیت بررسی واریز" class="bg-primary-container/40 border border-primary/40 rounded-xl p-gutter-md flex items-center justify-between gap-gutter-md">
                <div class="flex flex-col gap-0.5">
                    <h2 class="font-title text-title-sm text-on-surface">${verify ? 'منتظر واریز تو هستیم...' : 'پس از واریز، رسید را ارسال کن'}</h2>
                    <p class="font-body text-body-sm text-on-surface-variant">
                        ${verify ? 'لازم نیست کاری بکنی؛ معمولاً چند دقیقه بعد از واریز، موجودی همین‌جا اضافه می‌شود.' : 'پس از واریز مبلغ به کارت مقصد، تصویر رسید را همین‌جا بفرست تا بررسی شود.'}
                    </p>
                </div>
                <div class="shrink-0 w-9 h-9 rounded-full bg-primary/25 border border-primary/40 flex items-center justify-center" aria-hidden="true">
                    <span class="w-3.5 h-3.5 rounded-full bg-secondary"></span>
                </div>
            </section>

            <section aria-label="ارسال رسید" class="flex flex-col gap-gutter-sm">
                <div id="countdownSection" ${verify ? '' : 'hidden'} class="bg-surface-container border border-outline-variant rounded-xl px-gutter-md py-gutter-sm text-center">
                    <p class="font-body text-body-sm text-on-surface-variant tabular-nums text-balance">
                        اگر تا <strong id="countdownTimer" class="text-on-surface font-title">${escapeHtml(verify ? faTime(verify.remaining_sec) : '—')}</strong> دیگر خودکار تایید نشد، می‌توانی عکس رسید را همین‌جا بفرستی.
                    </p>
                </div>

                <input id="receiptFileInput" type="file" accept="image/*" hidden>

                <div id="receiptPreviewBox" hidden class="bg-surface-container border border-primary/50 rounded-xl p-gutter-md flex flex-col gap-gutter-sm">
                    <div class="flex items-center justify-between gap-gutter-sm">
                        <div class="flex items-center gap-gutter-sm">
                            <div class="w-10 h-10 rounded-md bg-primary-container text-on-primary-container flex items-center justify-center">
                                <span class="material-symbols-outlined text-title-md">image</span>
                            </div>
                            <div class="flex flex-col">
                                <span id="receiptFileName" class="font-title text-title-sm text-on-surface">receipt.jpg</span>
                                <span class="font-body text-body-sm text-on-surface-variant">آماده ارسال برای بررسی</span>
                            </div>
                        </div>
                        <button id="replaceReceiptBtn" type="button" class="px-gutter-sm py-gutter-xs rounded-sm bg-surface-container-high text-on-surface font-label text-label-md">تغییر تصویر</button>
                    </div>
                    <button id="submitReceiptBtn" type="button" class="w-full py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-lg">ارسال نهایی رسید</button>
                </div>

                <button id="uploadReceiptBtn" type="button" class="w-full py-gutter-md px-gutter-lg rounded-xl bg-surface-container border border-outline-variant text-on-surface font-label text-label-lg flex items-center justify-center gap-gutter-sm hover:border-primary/60 active:scale-95 transition-transform duration-state-change">
                    <span class="material-symbols-outlined text-title-md text-secondary">photo_camera</span>
                    <span>ارسال عکس رسید</span>
                </button>
            </section>
        `;
        setPanel('waiting');
        wireWaiting(payableToman, payableRial, primaryCopy, verify);
        if (verify) startClock(verify);
        startPolling();
        wireLeaveReset();
    }

    function wireWaiting(payableToman, payableRial, primaryCopy, verify) {
        const $file = view.querySelector('#receiptFileInput');
        const $preview = view.querySelector('#receiptPreviewBox');
        const $name = view.querySelector('#receiptFileName');
        const $upload = view.querySelector('#uploadReceiptBtn');
        const $replace = view.querySelector('#replaceReceiptBtn');
        const $submit = view.querySelector('#submitReceiptBtn');

        view.querySelector('#copyTomanBtn')?.addEventListener('click', async () => {
            const ok = await copyToClipboard(String(payableToman));
            showCopy(ok ? `مبلغ ${faNum(payableToman)} تومان کپی شد.` : 'کپی انجام نشد.');
            hapticImpact('light');
        });
        view.querySelector('#copyRialBtn')?.addEventListener('click', async () => {
            const ok = await copyToClipboard(String(payableRial));
            showCopy(ok ? `مبلغ ${faNum(payableRial)} ریال کپی شد.` : 'کپی انجام نشد.');
            hapticImpact('light');
        });
        view.querySelector('#copyCardBtn')?.addEventListener('click', async () => {
            const ok = await copyToClipboard(primaryCopy);
            showCopy(ok ? 'شماره کارت مقصد کپی شد.' : 'کپی انجام نشد.');
            hapticImpact('light');
        });
        view.querySelectorAll('[data-copy-card]').forEach((btn) => {
            btn.addEventListener('click', async () => {
                const ok = await copyToClipboard(btn.getAttribute('data-copy-card') || '');
                showCopy(ok ? 'شماره کارت مقصد کپی شد.' : 'کپی انجام نشد.');
                hapticImpact('light');
            });
        });

        if (!$file || !$preview || !$upload || !$submit) return;

        const pick = () => $file.click();
        $upload.addEventListener('click', pick);
        $replace?.addEventListener('click', pick);

        $file.addEventListener('change', async () => {
            const file = $file.files && $file.files[0];
            if (!file) return;
            if (file.size > 8 * 1024 * 1024) {
                toast('حجم فایل نباید بیشتر از ۸ مگابایت باشد', 'error', 4000);
                $file.value = '';
                return;
            }
            state.receiptFile = file;
            if ($name) $name.textContent = file.name;
            $preview.hidden = false;
            $upload.hidden = true;
            try {
                state.receiptPreview = await blobToDataUrl(file);
            } catch (_) { }
            hapticImpact('light');
        });

        $submit.addEventListener('click', async () => {
            await submitReceipt($submit);
        });
    }

    async function submitReceipt($submit) {
        if (state.busy) return;
        if (!state.receiptFile) {
            toast('ابتدا عکس رسید را انتخاب کنید', 'warn');
            return;
        }
        if (!state.orderId) {
            toast('کد پرداخت در دسترس نیست. لطفاً صفحه را دوباره باز کنید.', 'error', 5000);
            return;
        }
        state.busy = true;
        const oldText = $submit ? $submit.textContent : '';
        if ($submit) {
            $submit.disabled = true;
            $submit.textContent = 'در حال ارسال…';
        }
        try {
            const fd = new FormData();
            fd.append('order_id', state.orderId);
            fd.append('photo', state.receiptFile);
            if (state.extraFields.cardPhoto) fd.append('card_photo', state.extraFields.cardPhoto);
            if (state.extraFields.cardLast4) fd.append('card_last4', String(state.extraFields.cardLast4));
            const apiUrl = (window.__APP_CONFIG__ || {}).apiUrl || '';
            const res = await fetch(`${apiUrl}/miniapp.php?actions=payment_receipt`, {
                method: 'POST',
                headers: { 'Authorization': 'Bearer ' + (getToken() || '') },
                body: fd,
            });
            let envelope = null;
            try { envelope = await res.json(); } catch (_) { }
            if (!res.ok || !envelope || !envelope.status) {
                throw new Error((envelope && envelope.msg) || `ارسال رسید ناموفق بود (${res.status})`);
            }
            state.receiptSubmitted = true;
            if (state.stopLeaveReset) state.stopLeaveReset();
            const message = (envelope.obj && envelope.obj.message) || 'تصویر رسید شما ثبت شد. نتیجه تایید به صورت خودکار در کیف پول و تاریخچه تراکنش‌ها نمایش داده می‌شود.';
            const $submittedMessage = view.querySelector('#submittedMessage');
            if ($submittedMessage) $submittedMessage.textContent = message;
            hapticNotify('success');
            setPanel('submitted');
            startPolling();
        } catch (err) {
            hapticNotify('error');
            toast(err.message || 'خطا در ارسال رسید', 'error', 5000);
            if ($submit) {
                $submit.disabled = false;
                $submit.textContent = oldText;
            }
        } finally {
            state.busy = false;
        }
    }

    function startClock(verify) {
        if (state.clockTimer) clearInterval(state.clockTimer);
        const serverNow = Number(verify.server_now || 0);
        const skew = serverNow > 0 ? serverNow - Math.floor(Date.now() / 1000) : 0;
        const tick = () => {
            if (!survive()) return;
            const el = view.querySelector('#countdownTimer');
            if (!el) {
                clearInterval(state.clockTimer);
                state.clockTimer = null;
                return;
            }
            const left = Number(verify.expires_at || 0) - (Math.floor(Date.now() / 1000) + skew);
            el.textContent = faTime(left);
            if (left <= 0) {
                clearInterval(state.clockTimer);
                state.clockTimer = null;
            }
        };
        tick();
        state.clockTimer = setInterval(tick, 1000);
    }

    function startPolling() {
        if (!state.orderId || state.pollTimer) return;
        state.pollTimer = setInterval(async () => {
            if (!survive()) return;
            if (state.polling || state.finished) return;
            state.polling = true;
            try {
                const res = await call('payment_status', { params: { order_id: state.orderId } });
                const statusObj = res?.obj || {};
                applyStatus(statusObj);
            } catch (_) { }
            finally {
                state.polling = false;
            }
        }, POLL_MS);
    }

    function applyStatus(statusObj) {
        if (!statusObj || !survive()) return;
        const paymentStatus = String(statusObj.payment_status || '').toLowerCase();
        const flow = String(statusObj.flow || (purchaseUsername ? 'direct_buy' : 'recharge'));
        const outcome = statusObj.fulfillment && statusObj.fulfillment.outcome ? String(statusObj.fulfillment.outcome) : '';
        const verifyStatus = statusObj.verify && statusObj.verify.verify_status ? String(statusObj.verify.verify_status) : '';
        const service = statusObj.service || null;
        const serviceReady = !!statusObj.is_service_ready && !!service;

        if (paymentStatus === 'paid' || outcome === 'completed') {
            if (flow === 'direct_buy') {
                if (serviceReady) {
                    finishSuccess(statusObj, service);
                } else if (state.realPanel !== 'submitted') {
                    const $msg = view.querySelector('#submittedMessage');
                    if ($msg) $msg.textContent = 'پرداخت تایید شد و سرویس شما در حال آماده‌سازی است. نتیجه نهایی به‌صورت خودکار نمایش داده می‌شود.';
                    setPanel('submitted');
                }
                return;
            }
            finishSuccess(statusObj, service);
            return;
        }

        if (outcome === 'refunded' || outcome === 'wallet_credit' || outcome === 'failed') {
            finishFailure(
                outcome === 'refunded'
                    ? 'پرداخت شما دریافت شد اما سفارش تکمیل نشد و مبلغ به کیف پول بازگردانده شد.'
                    : 'پرداخت شما دریافت شد اما سفارش به‌صورت خودکار تکمیل نشد. لطفاً با کد پیگیری با پشتیبانی تماس بگیرید.'
            );
            return;
        }

        if (paymentStatus === 'reject' || paymentStatus === 'cancelled' || paymentStatus === 'expire' || outcome === 'closed') {
            if (paymentStatus === 'expire' || verifyStatus === 'expired') {
                finishExpired();
            } else {
                finishFailure(
                    String(statusObj.reason || '')
                        || (paymentStatus === 'cancelled'
                            ? 'این پرداخت لغو شد. برای پرداخت مجدد یک درخواست تازه ثبت کنید.'
                            : 'مبلغ واریزی با رقم دقیق سفارش مطابقت نداشت یا رسید خوانا نبود. لطفاً دوباره بررسی کنید.')
                );
            }
            return;
        }

        if (verifyStatus === 'detected' || outcome === 'processing' || paymentStatus === 'processing' || paymentStatus === 'reconciling') {
            if (!state.receiptSubmitted && state.realPanel !== 'waiting') return;
            const $msg = view.querySelector('#submittedMessage');
            if ($msg && !state.receiptSubmitted) $msg.textContent = 'واریز شناسایی شد و در حال بررسی است. نتیجه تایید به صورت خودکار نمایش داده می‌شود.';
            if (state.realPanel !== 'submitted') setPanel('submitted');
            return;
        }

        if ((paymentStatus === 'waiting' || paymentStatus === 'pending') && state.receiptSubmitted) {
            if (state.realPanel !== 'submitted') setPanel('submitted');
        }
    }

    function finishSuccess(statusObj, service) {
        state.finished = true;
        stopTimers();
        hapticNotify('success');
        const flow = String(statusObj.flow || (purchaseUsername ? 'direct_buy' : 'recharge'));
        const amount = Number(state.currentData?.credited_toman || statusObj.credited_toman || statusObj.amount || (state.verify ? state.verify.payable_toman : 0)) || 0;
        const $message = view.querySelector('#confirmedMessage');
        const $primary = view.querySelector('#confirmedPrimaryLink');
        const $secondary = view.querySelector('#confirmedSecondaryLink');
        if (flow === 'direct_buy') {
            const username = service && service.username ? String(service.username) : '';
            if ($message) {
                $message.textContent = username
                    ? 'پرداخت شما تایید شد و سرویس آماده اتصال است.'
                    : 'پرداخت شما تایید شد و سفارش در حال آماده‌سازی است.';
            }
            if ($primary) {
                $primary.href = username ? `#/services/${encodeURIComponent(username)}` : '#/services';
                $primary.textContent = username ? 'مشاهده سرویس و اتصال' : 'مشاهده سرویس‌های من';
            }
            if ($secondary) $secondary.textContent = 'بازگشت به فروشگاه';
        } else {
            if ($message) {
                $message.textContent = amount > 0
                    ? `مبلغ ${faNum(amount)} تومان به موجودی کیف پول شما اضافه شد و می‌توانید اشتراک خود را فعال کنید.`
                    : 'مبلغ کامل به موجودی کیف پول شما اضافه شد و می‌توانید اشتراک خود را فعال کنید.';
            }
            if ($primary) {
                $primary.href = '#/buy';
                $primary.textContent = 'ادامه خرید اشتراک';
            }
            if ($secondary) $secondary.textContent = 'بازگشت به کیف پول';
        }
        setPanel('confirmed');
    }

    function finishFailure(message) {
        state.finished = true;
        stopTimers();
        hapticNotify('error');
        const $message = view.querySelector('#rejectedMessage');
        if ($message) $message.textContent = message;
        setPanel('rejected');
    }

    function finishExpired() {
        state.finished = true;
        stopTimers();
        setPanel('expired');
    }

    async function resetCurrentCartPayment() {
        if (!state.orderId || state.verify || state.receiptSubmitted) return;
        try {
            await callForm('payment_reset', { order_id: state.orderId });
        } catch (_) { }
    }

    function wireLeaveReset() {
        if (state.stopLeaveReset) state.stopLeaveReset();
        if (!state.orderId || state.verify) return;
        if (state.receiptSubmitted) return;
        let shouldReset = true;
        let resetPromise = null;
        const runReset = () => {
            if (!shouldReset || resetPromise) return;
            resetPromise = resetCurrentCartPayment().catch(() => null).finally(() => { resetPromise = null; });
        };
        const onLeave = () => { void runReset(); };
        window.addEventListener('hashchange', onLeave);
        window.addEventListener('pagehide', onLeave);
        state.stopLeaveReset = () => {
            shouldReset = false;
            window.removeEventListener('hashchange', onLeave);
            window.removeEventListener('pagehide', onLeave);
            state.stopLeaveReset = null;
        };
    }

    async function selectMethod(method) {
        if (!method || state.busy) return;
        if (state.selectedMethod && state.selectedMethod.id === method.id && state.currentData) return;
        await resetCurrentCartPayment();
        stopTimers();
        state.selectedMethod = method;
        state.currentData = null;
        state.verify = null;
        state.orderId = '';
        state.receiptFile = null;
        state.receiptSubmitted = false;
        state.extraFields = {};
        state.finished = false;
        paintMethodRow();
        if (isCartMethod(method)) {
            renderLoading();
            await initPayment(method);
        } else {
            renderMethodPay(method);
        }
    }

    async function initPayment(method) {
        if (state.busy) return;
        if (!method) {
            renderError('هیچ روش پرداختی انتخاب نشده است.');
            return;
        }
        if (isCryptoMethod(method)) {
            await openCryptoOffline();
            return;
        }
        if (method.kind === 'url' && method.url) {
            openLink(String(method.url));
            return;
        }
        state.busy = true;
        renderLoading();
        try {
            const body = { method: String(method.id), amount: baseAmount };
            if (checkoutId) body.checkout_id = checkoutId;
            if (purchaseUsername) body.purchase_username = purchaseUsername;
            if (renewUsername) body.renew_username = renewUsername;
            if (resumeOrderId && !checkoutId && !purchaseUsername && !renewUsername && normalizeMethodId(method.id) === 'carttocart') body.resume_order_id = resumeOrderId;
            const res = await call('payment_init', { method: 'POST', body });
            const obj = res?.obj || {};
            handleInit(obj, method);
        } catch (err) {
            const payload = err && err.data && err.data.obj ? err.data.obj : null;
            const pending = payload && payload.code === 'verify_pending' && payload.pending ? payload.pending : null;
            if (pending) {
                renderPending(pending, err.message);
            } else {
                hapticNotify('error');
                renderError(String(err.message || 'ایجاد پرداخت ناموفق بود. لطفاً دوباره تلاش کنید.'));
            }
        } finally {
            state.busy = false;
        }
    }

    function handleInit(obj, method) {
        if (!obj || typeof obj !== 'object') {
            renderError('پاسخ نامعتبر از سرور دریافت شد.');
            return;
        }
        if (obj.kind === 'carttocart') {
            if (obj.card_verify_required) {
                renderCardVerification(obj, method);
                return;
            }
            renderWaiting(obj);
            return;
        }
        handleNonCartInit(obj, method);
    }

    function handleNonCartInit(obj, method) {
        const opts = {
            purchaseUsername,
            successHref: purchaseUsername ? '#/services' : '#/wallet',
            successLabel: purchaseUsername ? 'سرویس‌های من' : 'بازگشت به کیف پول',
        };
        if (obj.kind === 'url') {
            startUrlGatewayFlow(view, String(method.id), obj, opts);
            return;
        }
        if (obj.kind === 'tonpay_custom') {
            startTonpayCustomFlow(view, obj, opts);
            return;
        }
        if (obj.kind === 'atlaspay_custom') {
            startAtlaspayCustomFlow(view, obj, opts);
            return;
        }
        if (obj.kind === 'active_invoice') {
            renderStandaloneResult({
                symbol: 'hourglass_top',
                title: 'فاکتور فعال پرداخت',
                text: obj.message || 'شما یک پرداخت فعال دارید. برای ادامه یا انصراف وارد صفحه پرداخت شوید.',
                orderId: obj.order_id || '',
                actions: [
                    { href: `#/watch/${encodeURIComponent(String(obj.order_id || ''))}`, label: 'ادامه یا انصراف از پرداخت قبلی', primary: true },
                    { href: '#/wallet', label: 'بازگشت به کیف پول' },
                ],
            });
            return;
        }
        if (obj.kind === 'manual') {
            renderStandaloneResult({
                symbol: 'check_circle',
                title: 'درخواست شما ثبت شد',
                text: obj.message || 'ادمین پس از بررسی، حساب شما را شارژ می‌کند.',
                orderId: obj.order_id || '',
                actions: [
                    { href: '#/wallet', label: 'بازگشت به کیف پول', primary: true },
                    { href: '#/', label: 'خانه' },
                ],
            });
            return;
        }
        renderStandaloneResult({
            symbol: 'info',
            title: 'پرداخت ثبت شد',
            text: obj.message || 'وضعیت پرداخت در بخش تاریخچه تراکنش‌ها قابل پیگیری است.',
            orderId: obj.order_id || '',
            actions: [
                { href: '#/history', label: 'مشاهده تاریخچه تراکنش‌ها', primary: true },
                { href: '#/wallet', label: 'بازگشت به کیف پول' },
            ],
        });
    }

    function renderStandaloneResult({ symbol = 'info', title, text, orderId = '', actions = [] }) {
        stopTimers();
        const links = actions.map((action) => `<a href="${escapeHtml(action.href)}" class="w-full py-${action.primary ? 'gutter-md' : 'gutter-sm'} rounded-md ${action.primary ? 'bg-primary text-on-primary' : 'bg-surface-container-high text-on-surface'} text-center font-label ${action.primary ? 'text-label-lg' : 'text-label-md'}">${escapeHtml(action.label)}</a>`).join('');
        view.innerHTML = `
            <div class="relative min-h-[884px] max-w-[525px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">
                <header class="flex items-center justify-between gap-gutter-sm">
                    <div class="flex items-center gap-gutter-sm">
                        <a href="#/wallet" aria-label="بازگشت" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high transition-colors duration-state-change">
                            <span class="material-symbols-outlined text-title-md">chevron_right</span>
                        </a>
                        <h1 class="font-title text-title-md text-on-surface">پرداخت</h1>
                    </div>
                    <a href="#/wallet" class="font-label text-label-lg text-secondary hover:text-on-surface px-gutter-sm py-gutter-xs transition-colors duration-state-change">انصراف</a>
                </header>
                <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-md">
                    <div class="w-14 h-14 rounded-full bg-primary-container text-on-primary-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-headline-lg">${escapeHtml(symbol)}</span>
                    </div>
                    <h2 class="font-headline text-headline-md text-on-surface">${escapeHtml(title)}</h2>
                    <p class="font-body text-body-sm text-on-surface-variant">${escapeHtml(text)}</p>
                    ${orderId ? `<p class="font-mono text-mono-sm text-on-surface-variant" dir="ltr">${escapeHtml(orderId)}</p>` : ''}
                    <div class="w-full flex flex-col gap-gutter-sm">${links}</div>
                </section>
            </div>
        `;
    }

    function renderCardVerification(data, method) {
        state.currentData = data;
        state.orderId = String(data.order_id || '');
        state.verify = isVerifyData(data) ? data.verify : null;
        const cards = Array.isArray(data.verified_cards) ? data.verified_cards.filter(Boolean) : [];
        if (cards.length) {
            renderCardSelection(data, method, cards);
        } else {
            renderNewCardVerification(data, method);
        }
    }

    function renderCardSelection(data, method, cards) {
        $waitBody.innerHTML = `
            <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <div class="flex flex-col gap-gutter-xs">
                    <h2 class="font-title text-title-md text-on-surface">با کدام کارت پرداخت می‌کنی؟</h2>
                    <p class="font-body text-body-sm text-on-surface-variant">یکی از کارت‌های تأییدشدهٔ خود را انتخاب کنید یا کارت جدید را تأیید کنید.</p>
                </div>
                <div class="flex flex-col gap-gutter-sm">
                    ${cards.map((last4) => `
                        <button type="button" data-verified-card="${escapeHtml(String(last4))}" class="w-full flex items-center justify-between px-gutter-md py-gutter-sm rounded-lg border border-outline-variant bg-surface-container-high text-on-surface font-body text-body-sm">
                            <span dir="ltr" class="font-mono tracking-widest">**** **** **** ${escapeHtml(String(last4))}</span>
                            <span class="material-symbols-outlined text-title-sm text-on-surface-variant">radio_button_unchecked</span>
                        </button>
                    `).join('')}
                </div>
                <button id="cardSelectContinueBtn" type="button" disabled class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg opacity-50">ادامه با کارت انتخابی</button>
                <button id="newCardBtn" type="button" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface font-label text-label-md">تأیید کارت جدید</button>
            </section>
        `;
        setPanel('waiting');
        let selected = '';
        const continueBtn = $waitBody.querySelector('#cardSelectContinueBtn');
        $waitBody.querySelectorAll('[data-verified-card]').forEach((btn) => {
            btn.addEventListener('click', () => {
                selected = btn.getAttribute('data-verified-card') || '';
                $waitBody.querySelectorAll('[data-verified-card]').forEach((other) => {
                    const active = other === btn;
                    other.className = `w-full flex items-center justify-between px-gutter-md py-gutter-sm rounded-lg border font-body text-body-sm ${active ? 'bg-primary-container border-primary text-on-primary-container' : 'bg-surface-container-high border-outline-variant text-on-surface'}`;
                    const mark = other.querySelector('.material-symbols-outlined');
                    if (mark) {
                        mark.textContent = active ? 'radio_button_checked' : 'radio_button_unchecked';
                        mark.className = `material-symbols-outlined text-title-sm ${active ? 'text-secondary' : 'text-on-surface-variant'}`;
                    }
                });
                if (continueBtn) {
                    continueBtn.disabled = false;
                    continueBtn.classList.remove('opacity-50');
                }
                hapticImpact('light');
            });
        });
        if (continueBtn) {
            continueBtn.addEventListener('click', async () => {
                if (!selected || state.busy) return;
                state.busy = true;
                continueBtn.disabled = true;
                continueBtn.textContent = 'در حال پردازش…';
                try {
                    const res = await callForm('card_select', { order_id: state.orderId, last4: selected });
                    const obj = res?.obj || {};
                    const merged = { ...data, ...obj, card_verify_required: false };
                    hapticNotify('success');
                    renderWaiting(merged, { card_last4: selected });
                } catch (err) {
                    hapticNotify('error');
                    toast(err.message || 'خطا در انتخاب کارت', 'error', 5000);
                    continueBtn.disabled = false;
                    continueBtn.textContent = 'ادامه با کارت انتخابی';
                } finally {
                    state.busy = false;
                }
            });
        }
        $waitBody.querySelector('#newCardBtn')?.addEventListener('click', () => renderNewCardVerification(data, method));
    }

    function renderNewCardVerification(data, method) {
        $waitBody.innerHTML = `
            <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <div class="flex flex-col gap-gutter-xs">
                    <h2 class="font-title text-title-md text-on-surface">تأیید کارت پرداخت</h2>
                    <p class="font-body text-body-sm text-on-surface-variant">برای ادامه، تصویر کارت بانکی‌ای را که با آن واریز می‌کنی انتخاب کن و ۴ رقم آخر آن را وارد کن.</p>
                </div>
                <input id="cardPhotoInput" type="file" accept="image/*" hidden>
                <button id="cardPhotoPick" type="button" class="w-full p-gutter-lg rounded-xl border border-primary text-on-surface font-label text-label-md flex flex-col items-center gap-gutter-xs bg-surface-container-high" style="border-style: dashed;">
                    <span class="material-symbols-outlined text-headline-md text-secondary">add_a_photo</span>
                    <span id="cardPhotoLabel">انتخاب تصویر کارت بانکی</span>
                </button>
                <label class="flex flex-col gap-gutter-xs">
                    <span class="font-body text-body-sm text-on-surface-variant">۴ رقم آخر کارت پرداخت</span>
                    <input id="cardLast4Input" type="tel" inputmode="numeric" maxlength="4" pattern="\\d{4}" placeholder="مثال: ۱۲۳۴" class="w-full px-gutter-md py-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-mono text-headline-md text-center tracking-widest">
                </label>
                <button id="cardVerifyContinueBtn" type="button" disabled class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg opacity-50">ادامه و مشاهده اطلاعات واریز</button>
                <p class="font-body text-body-sm text-on-surface-variant">برای حفظ حریم خصوصی می‌توانی به جز نام و ۴ رقم آخر کارت، باقی اطلاعات را بپوشانی.</p>
            </section>
        `;
        setPanel('waiting');
        const $file = $waitBody.querySelector('#cardPhotoInput');
        const $pick = $waitBody.querySelector('#cardPhotoPick');
        const $last4 = $waitBody.querySelector('#cardLast4Input');
        const $continue = $waitBody.querySelector('#cardVerifyContinueBtn');
        const $label = $waitBody.querySelector('#cardPhotoLabel');
        let photo = null;
        const refresh = () => {
            const ready = !!photo && /^\d{4}$/.test(String($last4?.value || '').trim());
            if ($continue) {
                $continue.disabled = !ready;
                $continue.classList.toggle('opacity-50', !ready);
            }
        };
        $pick?.addEventListener('click', () => $file?.click());
        $file?.addEventListener('change', () => {
            const file = $file.files && $file.files[0];
            if (!file) return;
            if (file.size > 8 * 1024 * 1024) {
                toast('حجم فایل نباید بیشتر از ۸ مگابایت باشد', 'error', 4000);
                $file.value = '';
                return;
            }
            photo = file;
            if ($label) $label.textContent = file.name;
            $pick?.classList.remove('border-dashed');
            if ($pick) $pick.style.borderStyle = 'solid';
            refresh();
        });
        $last4?.addEventListener('input', refresh);
        $continue?.addEventListener('click', () => {
            if (!photo || !/^\d{4}$/.test(String($last4?.value || '').trim())) return;
            renderWaiting(data, { cardPhoto: photo, cardLast4: String($last4.value).trim() });
        });
    }

    async function loadMethods() {
        renderLoading('در حال دریافت روش‌های پرداخت…');
        try {
            const res = await call('payment_methods');
            state.methodsData = res?.obj || {};
            state.methods = Array.isArray(state.methodsData.methods) ? state.methodsData.methods : [];
            if (!state.methods.length) {
                renderError('روش پرداختی فعال نیست. برای فعال‌سازی روش‌های پرداخت از پنل مدیریت ربات اقدام کنید.', false);
                return;
            }
            const requested = normalizeMethodId(params.get('method') || '');
            let method = requested
                ? state.methods.find((m) => normalizeMethodId(m.id) === requested || String(m.id).toLowerCase() === requested)
                : null;
            if (!method) method = state.methods.find((m) => isCartMethod(m)) || state.methods[0];
            state.selectedMethod = method;
            paintMethodRow();
            if (resumeOrderId) {
                renderLoading('در حال بازیابی پرداخت قبلی…');
                try {
                    const statusRes = await call('payment_status', { params: { order_id: resumeOrderId } });
                    const statusObj = statusRes?.obj || {};
                    const statusMethod = normalizeMethodId(statusObj.method || '');
                    if (statusMethod) {
                        const matched = state.methods.find((m) => normalizeMethodId(m.id) === statusMethod);
                        if (matched) {
                            state.selectedMethod = matched;
                            paintMethodRow();
                        }
                    }
                    if (['paid', 'reject', 'cancelled', 'expire'].includes(String(statusObj.payment_status || '').toLowerCase())) {
                        applyStatus(statusObj);
                        return;
                    }
                    if (isCartMethod(state.selectedMethod)) {
                        await initPayment(state.selectedMethod);
                    } else {
                        renderMethodPay(state.selectedMethod);
                    }
                    return;
                } catch (_) {
                    /* Fall through to a fresh payment attempt. */
                }
            }
            if (isCartMethod(method)) {
                await initPayment(method);
            } else {
                renderMethodPay(method);
            }
        } catch (err) {
            renderError(String(err.message || 'دریافت روش‌های پرداخت ناموفق بود.'));
        }
    }

    $tabs.forEach((tab) => {
        tab.addEventListener('click', () => {
            hapticImpact('light');
            setPanel(tab.dataset.pstate || 'waiting');
        });
    });

    view.querySelector('#confirmedPrimaryLink')?.addEventListener('click', () => {
        if (state.stopLeaveReset) state.stopLeaveReset();
    });
    view.querySelector('#confirmedSecondaryLink')?.addEventListener('click', () => {
        if (state.stopLeaveReset) state.stopLeaveReset();
    });
    view.querySelector('#rejectedRetryBtn')?.addEventListener('click', () => {
        if (!state.finished) {
            setPanel('waiting');
            return;
        }
        const next = `#/recharge?amount=${encodeURIComponent(String(baseAmount))}`;
        window.location.hash = next;
    });

    window.addEventListener('hashchange', () => {
        stopTimers();
        if (state.stopLeaveReset) state.stopLeaveReset();
    }, { once: true });

    await loadMethods();
}

function shellHtml() {
    return `
        <div class="relative min-h-[884px] max-w-[525px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-md">

            <header class="flex items-center justify-between gap-gutter-sm">
                <div class="flex items-center gap-gutter-sm">
                    <a href="#/wallet" aria-label="بازگشت" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high transition-colors duration-state-change">
                        <span class="material-symbols-outlined text-title-md">chevron_right</span>
                    </a>
                    <h1 class="font-title text-title-md text-on-surface">پرداخت</h1>
                </div>
                <a href="#/wallet" class="font-label text-label-lg text-secondary hover:text-on-surface px-gutter-sm py-gutter-xs transition-colors duration-state-change">انصراف</a>
            </header>

            <div id="payMethodRow" hidden class="flex flex-col gap-gutter-xs"></div>

            <div role="tablist" aria-label="وضعیت‌های پرداخت" class="grid grid-cols-5 gap-1 p-1 rounded-md bg-surface-container border border-outline-variant">
                <button type="button" data-pstate="waiting" class="pay-tab py-1.5 px-1 rounded-sm bg-primary text-on-primary font-label text-label-md">در انتظار</button>
                <button type="button" data-pstate="submitted" class="pay-tab py-1.5 px-1 rounded-sm text-on-surface font-label text-label-md">ارسال شد</button>
                <button type="button" data-pstate="confirmed" class="pay-tab py-1.5 px-1 rounded-sm text-on-surface font-label text-label-md">تایید</button>
                <button type="button" data-pstate="rejected" class="pay-tab py-1.5 px-1 rounded-sm text-on-surface font-label text-label-md">رد شده</button>
                <button type="button" data-pstate="expired" class="pay-tab py-1.5 px-1 rounded-sm text-on-surface font-label text-label-md">منقضی</button>
            </div>

            <main id="payPanel-waiting" class="pay-panel flex flex-col gap-gutter-md">
                <div id="payWaitBody" class="flex flex-col gap-gutter-md">
                    <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex items-center justify-center">
                        <span class="font-body text-body-sm text-on-surface-variant">در حال آماده‌سازی پرداخت…</span>
                    </section>
                </div>
            </main>

            <section id="payPanel-submitted" hidden class="pay-panel bg-surface-container border border-primary/40 rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-lg">
                <div class="w-14 h-14 rounded-full bg-primary-container text-on-primary-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg">mark_email_read</span>
                </div>
                <div class="flex flex-col gap-gutter-xs">
                    <h2 class="font-headline text-headline-md text-on-surface">رسید ارسال شد و در حال بررسی است</h2>
                    <p id="submittedMessage" class="font-body text-body-sm text-on-surface-variant">تصویر رسید شما ثبت شد. نتیجه تایید به صورت خودکار در کیف پول و تاریخچه تراکنش‌ها نمایش داده می‌شود.</p>
                </div>
                <a href="#/history" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg">مشاهده تاریخچه تراکنش‌ها</a>
            </section>

            <section id="payPanel-confirmed" hidden class="pay-panel bg-surface-container border border-success/50 rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-lg">
                <div class="w-14 h-14 rounded-full bg-success-container text-on-success-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg" style="font-variation-settings: 'FILL' 1;">check_circle</span>
                </div>
                <div class="flex flex-col gap-gutter-xs">
                    <h2 class="font-headline text-headline-md text-on-surface">پرداخت با موفقیت تایید شد</h2>
                    <p id="confirmedMessage" class="font-body text-body-sm text-on-surface-variant tabular-nums">مبلغ کامل به موجودی کیف پول شما اضافه شد و می‌توانید اشتراک خود را فعال کنید.</p>
                </div>
                <div class="w-full flex flex-col gap-gutter-sm">
                    <a id="confirmedPrimaryLink" href="#/buy" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg">ادامه خرید اشتراک</a>
                    <a id="confirmedSecondaryLink" href="#/wallet" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">بازگشت به کیف پول</a>
                </div>
            </section>

            <section id="payPanel-rejected" hidden class="pay-panel bg-surface-container border border-error/50 rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-lg">
                <div class="w-14 h-14 rounded-full bg-error-container text-on-error-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg">cancel</span>
                </div>
                <div class="flex flex-col gap-gutter-xs">
                    <h2 class="font-headline text-headline-md text-on-surface">پرداخت تایید نشد</h2>
                    <p id="rejectedMessage" class="font-body text-body-sm text-on-surface-variant">مبلغ واریزی با رقم دقیق سفارش مطابقت نداشت یا رسید خوانا نبود. لطفاً دوباره بررسی کنید.</p>
                </div>
                <div class="w-full flex flex-col gap-gutter-sm">
                    <button id="rejectedRetryBtn" type="button" class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg">ارسال مجدد رسید</button>
                    <a href="#/guide" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">ارتباط با پشتیبانی</a>
                </div>
            </section>

            <section id="payPanel-expired" hidden class="pay-panel bg-surface-container border border-warning/50 rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-lg">
                <div class="w-14 h-14 rounded-full bg-warning-container text-on-warning-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg">timer_off</span>
                </div>
                <div class="flex flex-col gap-gutter-xs">
                    <h2 class="font-headline text-headline-md text-on-surface">مهلت پرداخت به پایان رسید</h2>
                    <p class="font-body text-body-sm text-on-surface-variant">کد واریز قبلی منقضی شده است. برای دریافت مبلغ و شناسه جدید، سفارش را دوباره ثبت کنید.</p>
                </div>
                <a href="#/wallet" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg">ثبت درخواست شارژ جدید</a>
            </section>

            <div id="copyToast" hidden class="fixed bottom-6 inset-x-4 max-w-[493px] mx-auto z-50 bg-surface-container-highest border border-primary/50 rounded-lg px-gutter-md py-gutter-sm flex items-center justify-between shadow-xl">
                <span id="copyToastText" class="font-body text-body-sm text-on-surface">کپی شد.</span>
                <span class="material-symbols-outlined text-title-sm text-secondary">check_circle</span>
            </div>

        </div>
    `;
}
