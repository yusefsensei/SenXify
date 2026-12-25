import { call } from '../api.js?v=0.0.53';
import { escapeHtml, toast } from '../utils.js?v=0.0.52';
import { walletCardHtml, bindWalletCard, updateWalletCard } from '../v2/wallet-card.js?v=13';
import { tomanFa, fmtMysqlDateFa } from '../v2/service-meta.js?v=1';

function shortFaDate(raw) {
    const m = String(raw || '').match(/^(\d{4})[-/](\d{2})[-/](\d{2})[ T](\d{2}):(\d{2}):(\d{2})/);
    if (!m) return fmtMysqlDateFa(raw);
    const date = new Date(Number(m[1]), Number(m[2]) - 1, Number(m[3]), Number(m[4]), Number(m[5]), Number(m[6]));
    if (Number.isNaN(date.getTime())) return fmtMysqlDateFa(raw);
    return date.toLocaleDateString('fa-IR', { month: 'long', day: 'numeric' });
}

function faNum(value) {
    return Math.max(0, Math.round(Number(value) || 0)).toLocaleString('fa-IR');
}

const MIN_TOPUP = 1000;
const MAX_TOPUP = 1000000;

function parseWalletHashParams() {
    const raw = String((typeof location !== 'undefined' && location.hash) || '');
    const idx = raw.indexOf('?');
    return new URLSearchParams(idx >= 0 ? raw.slice(idx + 1) : '');
}

export async function wallet(view) {
    const params = parseWalletHashParams();
    const rawAmountParam = Math.round(Number(params.get('amount')) || 0);
    const rawNeedParam = Math.round(Number(params.get('need')) || 0);
    const hasSuggested = rawAmountParam >= MIN_TOPUP && rawAmountParam <= MAX_TOPUP;
    const initialAmount = hasSuggested ? rawAmountParam : 200000;
    const needNoticeHtml = rawNeedParam > 0
        ? `<div id="walletShortfallHint" class="sx-glass-notice rounded-lg bg-primary-container/60 border border-primary/40 px-gutter-md py-gutter-sm flex items-start gap-gutter-sm">
                <span class="material-symbols-outlined text-title-sm text-secondary shrink-0" aria-hidden="true">info</span>
                <p class="font-body text-body-sm text-on-surface leading-6">برای تکمیل خرید حداقل <strong class="tabular-nums">${faNum(rawNeedParam)} تومان</strong> کسری دارید. مبلغ دلخواه خود را (بین ۱,۰۰۰ تا ۱,۰۰۰,۰۰۰ تومان) انتخاب و شارژ کنید.</p>
           </div>`
        : '';

    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[525px] mx-auto bg-gradient-to-b from-primary-container/35 via-background to-background px-page-margin pt-gutter-lg pb-28 flex flex-col gap-gutter-lg">

            <header class="flex items-center justify-between gap-gutter-sm">
                <h1 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">کیف پول</h1>
                <a href="#/history" class="inline-flex items-center gap-gutter-xs px-gutter-md py-gutter-xs rounded-full bg-surface-container border border-outline-variant text-on-surface hover:border-primary/60 font-label text-label-md transition-colors duration-state-change">
                    <span class="material-symbols-outlined text-title-sm text-secondary" aria-hidden="true">receipt_long</span>
                    <span>تاریخچه تراکنش‌ها</span>
                </a>
            </header>

            <section aria-label="کارت کیف پول" class="wallet-perspective">
                ${walletCardHtml()}
                <div id="wallet-last-deposit" class="flex items-center justify-between mt-gutter-xs px-gutter-xs">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">در حال بررسی آخرین شارژ…</span>
                </div>
            </section>

            <section aria-label="افزایش موجودی" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <div class="flex items-center justify-between gap-gutter-sm">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">مبلغ شارژ</h2>
                    <span class="font-body text-body-sm text-on-surface-variant tabular-nums">۱,۰۰۰ تا ۱,۰۰۰,۰۰۰ تومان</span>
                </div>

                ${needNoticeHtml}

                <div class="grid grid-cols-3 gap-gutter-sm">
                    <button type="button" data-amt="50000" class="amt-chip py-gutter-sm px-gutter-xs rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md tabular-nums">۵۰ هزار</button>
                    <button type="button" data-amt="75000" class="amt-chip py-gutter-sm px-gutter-xs rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md tabular-nums">۷۵ هزار</button>
                    <button type="button" data-amt="100000" class="amt-chip py-gutter-sm px-gutter-xs rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md tabular-nums">۱۰۰ هزار</button>
                    <button type="button" data-amt="150000" class="amt-chip py-gutter-sm px-gutter-xs rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md tabular-nums">۱۵۰ هزار</button>
                    <button type="button" data-amt="200000" class="amt-chip py-gutter-sm px-gutter-xs rounded-md bg-primary-container border border-primary text-on-primary-container font-label text-label-md tabular-nums">۲۰۰ هزار</button>
                    <button type="button" data-amt="250000" class="amt-chip py-gutter-sm px-gutter-xs rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md tabular-nums">۲۵۰ هزار</button>
                </div>

                <label class="flex flex-col gap-gutter-xs">
                    <span data-design-text-token="label-md" class="font-label text-label-md text-on-surface-variant">مبلغ دلخواه (تومان)</span>
                    <input id="customAmountInput" type="number" inputmode="numeric" value="${initialAmount}" min="${MIN_TOPUP}" max="${MAX_TOPUP}" placeholder="مثلاً ۲۵۰,۰۰۰ تومان" class="w-full h-12 px-gutter-md rounded-md bg-surface-container-low border border-outline-variant text-on-surface placeholder:text-on-surface-variant/60 focus:border-primary focus:ring-1 focus:ring-primary font-body text-body-md tabular-nums">
                </label>

                <div id="amountError" hidden class="rounded-md bg-error-container text-on-error-container px-gutter-md py-gutter-xs font-body text-body-sm">
                    مبلغ مجاز برای شارژ کیف پول بین ۱,۰۰۰ تا ۱,۰۰۰,۰۰۰ تومان است.
                </div>

                <div class="pt-gutter-sm border-t border-outline-variant flex items-center justify-between">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">مبلغ نهایی شارژ</span>
                    <span id="finalTopupAmount" data-design-text-token="title-md" class="font-title text-title-md text-secondary tabular-nums">${faNum(initialAmount)} تومان</span>
                </div>

                <button id="topupSubmitBtn" type="button" class="w-full py-gutter-md px-gutter-lg rounded-md bg-primary text-on-primary font-label text-label-lg shadow-lg shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change">
                    <span data-design-text-token="label-lg">افزایش موجودی</span>
                </button>

                <p class="font-body text-body-sm text-on-surface-variant text-center leading-6">پس از ثبت درخواست، روش پرداخت و اطلاعات واریز نمایش داده می‌شود و موجودی کیف پول افزایش می‌یابد.</p>
            </section>

        </div>
    `;

    bindWalletCard(view);

    const chips = Array.from(view.querySelectorAll('.amt-chip'));
    const input = view.querySelector('#customAmountInput');
    const finalEl = view.querySelector('#finalTopupAmount');
    const errEl = view.querySelector('#amountError');
    const submitBtn = view.querySelector('#topupSubmitBtn');

    function paintChips(activeAmount) {
        chips.forEach((chip) => {
            const active = Number(chip.dataset.amt) === activeAmount;
            chip.className = `amt-chip py-gutter-sm px-gutter-xs rounded-md border font-label text-label-md tabular-nums ${active
                ? 'bg-primary-container border-primary text-on-primary-container'
                : 'bg-surface-container-high border-outline-variant text-on-surface'}`;
            chip.setAttribute('aria-pressed', String(active));
        });
    }

    function validateAmountError(num) {
        if (num < MIN_TOPUP) return `حداقل مبلغ مجاز برای شارژ کیف پول ${faNum(MIN_TOPUP)} تومان است.`;
        if (num > MAX_TOPUP) return `حداکثر مبلغ مجاز برای شارژ کیف پول ${faNum(MAX_TOPUP)} تومان است.`;
        return '';
    }

    function updateAmount(raw, keepChipSelection = false) {
        const num = Math.max(0, Math.floor(Number(raw) || 0));
        if (finalEl) finalEl.textContent = `${faNum(num)} تومان`;
        const errMsg = validateAmountError(num);
        if (errEl) {
            errEl.textContent = errMsg;
            errEl.hidden = !errMsg;
        }
        if (!keepChipSelection) paintChips(num);
        return num;
    }

    chips.forEach((chip) => {
        chip.addEventListener('click', () => {
            const amount = Number(chip.dataset.amt) || 0;
            if (input) input.value = String(amount);
            updateAmount(amount);
            try { window.Telegram?.WebApp?.HapticFeedback?.selectionChanged?.(); } catch (_) { }
        });
    });

    input?.addEventListener('input', () => {
        updateAmount(input.value);
    });
    input?.addEventListener('blur', () => {
        if (input.value !== '' && Number(input.value) < 0) input.value = '0';
    });

    paintChips(initialAmount);

    submitBtn?.addEventListener('click', () => {
        const raw = input ? input.value : String(initialAmount);
        const amount = Number(raw);
        if (!Number.isFinite(amount) || !Number.isInteger(amount) || amount < MIN_TOPUP || amount > MAX_TOPUP) {
            if (errEl) {
                errEl.textContent = validateAmountError(Number.isFinite(amount) ? Math.floor(amount) : 0) || 'مبلغ مجاز برای شارژ کیف پول بین ۱,۰۰۰ تا ۱,۰۰۰,۰۰۰ تومان است.';
                errEl.hidden = false;
            }
            input?.focus();
            return;
        }
        location.hash = `#/recharge?amount=${amount}`;
    });

    try {
        const res = await call('user_info');
        const info = res?.obj || {};
        const card = view.querySelector('.wallet-card-3d');
        if (card) card.dataset.balance = String(Number(info.balance) || 0);
        updateWalletCard({ balance: Number(info.balance) || 0 });
        try { sessionStorage.setItem('faoxima_user_info', JSON.stringify({ balance: Number(info.balance) || 0 })); } catch (_) { }
    } catch (err) {
        toast(err.message || 'دریافت موجودی ممکن نشد', 'error');
    }

    const note = view.querySelector('#wallet-last-deposit');
    try {
        const res = await call('transactions', { params: { page: '1', limit: '10', days: '30' } });
        const items = Array.isArray(res?.obj?.items) ? res.obj.items : [];
        const deposit = items.find((item) => item.direction === 'credit' && String(item.category || '').startsWith('topup_'))
            || items.find((item) => item.direction === 'credit')
            || null;
        if (note) {
            note.innerHTML = deposit
                ? `<span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">آخرین شارژ: ${escapeHtml(tomanFa(Math.abs(Number(deposit.amount) || 0)))}</span>
                   <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${escapeHtml(shortFaDate(deposit.created_at))}</span>`
                : '<span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">هنوز شارژی ثبت نشده است</span>';
        }
    } catch (_) {
        if (note) {
            note.innerHTML = '<span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">وضعیت آخرین شارژ در دسترس نیست</span>';
        }
    }
}
