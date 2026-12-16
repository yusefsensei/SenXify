import { call } from '../api.js?v=0.0.53';
import { escapeHtml } from '../utils.js?v=0.0.52';
import { fmtFa } from '../v2/service-meta.js?v=1';

const TABS = [
    { key: 'all', label: 'همه' },
    { key: 'deposit', label: 'واریز' },
    { key: 'purchase', label: 'خرید' },
    { key: 'renewal', label: 'تمدید' },
];

function tabClass(active) {
    return active
        ? 'tx-tab py-gutter-sm px-gutter-xs rounded-sm bg-primary text-on-primary font-label text-label-md'
        : 'tx-tab py-gutter-sm px-gutter-xs rounded-sm text-on-surface hover:bg-surface-container-high font-label text-label-md';
}

function faAmount(n) {
    return String(fmtFa(Math.abs(Number(n) || 0))).replace(/٬/g, ',');
}

function faDateTime(raw) {
    const value = String(raw || '').trim();
    if (!value) return '';
    const m = value.match(/^(\d{4})[-/](\d{2})[-/](\d{2})[ T](\d{2}):(\d{2}):(\d{2})/);
    let d;
    if (m) {
        d = new Date(Number(m[1]), Number(m[2]) - 1, Number(m[3]), Number(m[4]), Number(m[5]), Number(m[6]));
    } else {
        d = new Date(value);
    }
    if (!d || Number.isNaN(d.getTime())) return value;
    const date = d.toLocaleDateString('fa-IR', { day: 'numeric', month: 'long', year: 'numeric' });
    const time = d.toLocaleTimeString('fa-IR', { hour: '2-digit', minute: '2-digit', hour12: false });
    return `${date} • ${time}`;
}

function isFailed(item) {
    const text = `${item.status || ''} ${item.description || ''}`;
    return /ناموفق|fail/i.test(text);
}

function mapLedger(item) {
    const credit = String(item.direction || '') === 'credit';
    const category = String(item.category || '');
    const desc = String(item.description || '').trim();
    const label = String(item.category_label || '').trim();
    const renewal = !credit && (category === 'service_action' || /تمدید/.test(`${desc} ${label}`));
    const kind = credit ? 'deposit' : renewal ? 'renewal' : 'purchase';

    let title;
    if (credit) {
        title = category.startsWith('topup_') || category === 'admin_credit' ? 'شارژ کیف پول' : (label || 'شارژ کیف پول');
    } else if (renewal) {
        title = desc || label || 'تمدید سرویس';
    } else if (category === 'purchase') {
        title = desc ? (/^خرید/.test(desc) ? desc : `خرید ${desc}`) : 'خرید سرویس';
    } else {
        title = desc ? (/^خرید/.test(desc) ? desc : (label || desc)) : (label || 'خرید سرویس');
    }

    const failed = isFailed(item);
    if (failed) title = credit ? 'تلاش ناموفق شارژ' : (desc || 'خرید ناموفق');

    return {
        kind,
        credit,
        failed,
        pending: false,
        title,
        date: faDateTime(item.created_at),
        amount: Math.abs(Number(item.amount) || 0),
        orderId: item.order_id || '',
    };
}

function mapPending(p) {
    return {
        kind: 'deposit',
        credit: true,
        failed: false,
        pending: true,
        title: 'شارژ کیف پول',
        date: faDateTime(p.created_at),
        amount: Number(p.amount) || 0,
        orderId: p.order_id || '',
    };
}

function rowHtml(r) {
    const iconWrap = r.failed
        ? 'bg-error-container text-on-error-container'
        : r.pending
            ? 'bg-warning-container text-on-warning-container'
            : r.credit
                ? 'bg-success-container text-on-success-container'
                : 'bg-primary-container text-on-primary-container';
    const icon = r.failed ? 'error' : r.pending ? 'schedule' : r.credit ? 'arrow_downward' : r.kind === 'renewal' ? 'refresh' : 'shopping_bag';
    const border = r.pending ? 'border border-warning/40' : 'border border-outline-variant';
    const dateTone = r.pending || r.failed ? 'text-on-surface-variant' : 'text-on-surface';
    const amountTone = r.failed || r.pending ? (r.failed ? 'text-on-surface-variant' : 'text-on-surface') : r.credit ? 'text-on-success-container' : 'text-on-surface';
    const sign = r.failed || r.pending ? '' : (r.credit ? '+' : '-');
    const badge = r.failed
        ? { text: 'ناموفق', cls: 'bg-error-container text-on-error-container' }
        : r.pending
            ? { text: 'در انتظار', cls: 'bg-warning-container text-on-warning-container' }
            : { text: 'موفق', cls: 'bg-success-container text-on-success-container' };

    return `
        <article data-kind="${r.kind}" data-status="${r.failed ? 'failed' : r.pending ? 'pending' : 'success'}" class="tx-row bg-surface-container ${border} rounded-xl p-gutter-md flex items-center justify-between gap-gutter-md">
            <div class="flex items-center gap-gutter-md">
                <div class="w-10 h-10 rounded-full ${iconWrap} flex items-center justify-center">
                    <span class="material-symbols-outlined text-title-md">${icon}</span>
                </div>
                <div class="flex flex-col">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">${escapeHtml(r.title)}</h2>
                    <span data-design-text-token="body-sm" class="font-body text-body-sm ${dateTone} tabular-nums">${escapeHtml(r.date)}</span>
                </div>
            </div>
            <div class="flex flex-col items-end gap-1">
                <span data-design-text-token="label-lg" class="font-label text-label-lg ${amountTone} tabular-nums whitespace-nowrap">${sign}${escapeHtml(faAmount(r.amount))} تومان</span>
                <span class="px-gutter-sm py-0.5 rounded-full ${badge.cls} font-label text-label-md whitespace-nowrap">${badge.text}</span>
            </div>
        </article>
    `;
}

export async function history(view) {
    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">

            <header class="flex items-center justify-between gap-gutter-sm">
                <a href="#/wallet" aria-label="بازگشت به کیف پول" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                    <span class="material-symbols-outlined text-title-md">chevron_right</span>
                </a>
                <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">تاریخچه تراکنش‌ها</h1>
                <div class="w-10"></div>
            </header>

            <div role="tablist" aria-label="فیلتر تراکنش‌ها" class="grid grid-cols-4 gap-gutter-xs p-1 rounded-md bg-surface-container border border-outline-variant">
                ${TABS.map((t, i) => `<button type="button" data-filter="${t.key}" class="${tabClass(i === 0)}">${t.label}</button>`).join('')}
            </div>

            <main id="txList" class="flex flex-col gap-gutter-sm" aria-busy="true">
                <div class="bg-surface-container border border-outline-variant rounded-xl p-gutter-md flex items-center justify-center">
                    <span class="font-body text-body-sm text-on-surface-variant">در حال بارگذاری تراکنش‌ها…</span>
                </div>
            </main>

            <section id="txEmpty" hidden class="bg-surface-container border border-outline-variant rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-md my-gutter-lg">
                <div class="w-14 h-14 rounded-full bg-primary-container text-on-primary-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg">receipt_long</span>
                </div>
                <div class="flex flex-col gap-gutter-xs">
                    <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">تراکنشی ثبت نشده است</h2>
                    <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">پس از اولین شارژ کیف پول یا خرید اشتراک، جزئیات آن اینجا نمایش داده می‌شود.</p>
                </div>
                <a href="#/wallet" class="px-gutter-lg py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-lg">شارژ کیف پول</a>
            </section>

        </div>
    `;

    const list = view.querySelector('#txList');
    const empty = view.querySelector('#txEmpty');
    const tabs = Array.from(view.querySelectorAll('.tx-tab'));
    let rows = [];
    let activeFilter = 'all';
    let errorText = '';

    function applyFilter() {
        tabs.forEach((t) => {
            t.className = tabClass(t.getAttribute('data-filter') === activeFilter);
        });
        const filtered = activeFilter === 'all' ? rows : rows.filter((r) => r.kind === activeFilter);
        if (!filtered.length) {
            list.hidden = true;
            empty.hidden = false;
            return;
        }
        empty.hidden = true;
        list.hidden = false;
        list.innerHTML = filtered.map(rowHtml).join('');
    }

    tabs.forEach((tab) => {
        tab.addEventListener('click', () => {
            activeFilter = tab.getAttribute('data-filter') || 'all';
            applyFilter();
        });
    });

    try {
        const [txRes, pendingRes] = await Promise.allSettled([
            call('transactions', { params: { page: '1', limit: '50', days: '365' } }),
            call('pending_payments'),
        ]);
        if (txRes.status === 'fulfilled') {
            const items = Array.isArray(txRes.value?.obj?.items) ? txRes.value.obj.items : [];
            rows = items.map(mapLedger);
        } else {
            errorText = String(txRes.reason?.message || 'دریافت تراکنش‌ها ممکن نشد.');
        }
        if (pendingRes.status === 'fulfilled') {
            const pending = Array.isArray(pendingRes.value?.obj?.pending) ? pendingRes.value.obj.pending : [];
            const pendingRows = pending.map(mapPending);
            // Pending payment rows match the real awaiting-deposit state; failed rows only appear if the ledger marks them failed.
            rows = pendingRows.concat(rows);
        }
    } catch (_) {
        errorText = 'دریافت تراکنش‌ها ممکن نشد.';
    }

    list.setAttribute('aria-busy', 'false');
    if (!rows.length && errorText) {
        list.hidden = false;
        empty.hidden = true;
        list.innerHTML = `
            <div class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col items-center text-center gap-gutter-sm">
                <span class="material-symbols-outlined text-headline-md text-on-surface-variant">error</span>
                <p class="font-body text-body-sm text-on-surface-variant">${escapeHtml(errorText)}</p>
                <button type="button" id="tx-retry" class="px-gutter-md py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-md">تلاش مجدد</button>
            </div>
        `;
        list.querySelector('#tx-retry')?.addEventListener('click', () => history(view));
        return;
    }
    applyFilter();
}
