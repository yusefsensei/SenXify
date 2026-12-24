import { call } from '../api.js?v=0.0.53';
import { escapeHtml, toast, copyToClipboard, fmtPrice } from '../utils.js?v=0.0.52';
import { setUser } from '../state.js';
import { hapticImpact, showConfirm, getBotUsername } from '../telegram.js?v=0.0.52';
import { methodLabel } from '../payment-ui.js?v=0.0.77';
import { cancelVerifyPayment } from '../card-verify.js?v=0.0.8';
import { walletCardHtml, bindWalletCard, updateWalletCard } from '../v2/wallet-card.js?v=12';
import { productTitleHtml } from '../v2/flags.js?v=1';
import { invoiceStats, serviceStatus, fmtFa, fmtDateFa, fmtMysqlDateFa } from '../v2/service-meta.js?v=1';
import { displayName, initials } from '../v2/profile.js?v=2';
import { openThemeSheet } from '../v2/theme-sheet.js?v=13';

function shortFaDate(unixSeconds) {
    const sec = Number(unixSeconds);
    if (!Number.isFinite(sec) || sec <= 0) return '';
    return new Date(sec * 1000).toLocaleDateString('fa-IR', { month: 'long', day: 'numeric' });
}

function shortMysqlFa(raw) {
    const m = String(raw || '').match(/^(\d{4})[-/](\d{2})[-/](\d{2})[ T](\d{2}):(\d{2}):(\d{2})/);
    if (!m) return fmtMysqlDateFa(raw);
    const d = new Date(Number(m[1]), Number(m[2]) - 1, Number(m[3]), Number(m[4]), Number(m[5]), Number(m[6]));
    if (Number.isNaN(d.getTime())) return fmtMysqlDateFa(raw);
    return d.toLocaleDateString('fa-IR', { month: 'long', day: 'numeric' });
}

function faPercent(value) {
    const n = Math.max(0, Math.min(100, Number(value) || 0));
    return `${Math.round(n)}%`;
}

export async function home(view) {
    let inviteCode = '';
    let isAdmin = false;

    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[525px] mx-auto bg-gradient-to-b from-primary-container/35 via-background to-background px-page-margin pt-gutter-lg pb-28 flex flex-col gap-gutter-lg">

            <header class="sx-home-header flex items-center justify-between gap-gutter-sm">
                <div class="flex items-center gap-gutter-md">
                    <div class="relative sx-avatar-wrap">
                        <div class="sx-avatar-orb w-11 h-11 rounded-full bg-primary-container border border-primary/50 flex items-center justify-center text-on-primary-container font-headline text-title-md">
                            ${escapeHtml(initials() || 'S')}
                        </div>
                        <span class="sx-live-dot absolute bottom-0 right-0 w-3 h-3 rounded-full bg-success border-2 border-background" aria-label="آنلاین"></span>
                    </div>
                    <div class="flex flex-col">
                        <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">سلام، خوش آمدی</span>
                        <div class="flex items-center gap-gutter-xs">
                            <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">${escapeHtml(displayName())}</h1>
                            <span id="home-member-badge" class="sx-member-pill px-gutter-sm py-0.5 rounded-full bg-surface-container-high text-on-surface-variant font-label text-label-md">…</span>
                        </div>
                    </div>
                </div>

                <div class="flex items-center gap-gutter-sm">
                    <button type="button" id="home-theme-btn" aria-label="تغییر ظاهر برنامه" class="sx-icon-orb inline-flex items-center justify-center w-10 h-10 rounded-full bg-surface-container border border-outline-variant text-on-surface hover:bg-surface-container-high active:scale-95 transition-transform duration-state-change">
                        <span class="material-symbols-outlined text-title-md" aria-hidden="true">palette</span>
                    </button>
                    <a href="#/guide" aria-label="پشتیبانی" class="sx-icon-orb inline-flex items-center justify-center w-10 h-10 rounded-full bg-surface-container border border-outline-variant text-on-surface hover:bg-surface-container-high active:scale-95 transition-transform duration-state-change">
                        <span class="material-symbols-outlined text-title-md" aria-hidden="true">support_agent</span>
                    </a>
                </div>
            </header>

            <div id="home-pending-host" class="empty:hidden flex flex-col gap-gutter-sm"></div>

            <section aria-label="کارت کیف پول" class="wallet-perspective">
                ${walletCardHtml()}
            </section>

            <section aria-label="عملیات کیف پول" class="grid grid-cols-2 gap-gutter-md">
                <a href="#/wallet" class="inline-flex items-center justify-center gap-gutter-sm py-gutter-md px-gutter-md rounded-md bg-primary text-on-primary shadow-lg shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change">
                    <span class="material-symbols-outlined text-title-md" aria-hidden="true">add</span>
                    <span data-design-text-token="label-lg" class="font-label text-label-lg">افزایش موجودی</span>
                </a>

                <button type="button" id="inviteBtn" class="inline-flex items-center justify-center gap-gutter-sm py-gutter-md px-gutter-md rounded-md bg-surface-container border border-outline-variant text-on-surface hover:bg-surface-container-high active:scale-95 transition-transform duration-state-change">
                    <span class="material-symbols-outlined text-title-md text-secondary" aria-hidden="true">group_add</span>
                    <span data-design-text-token="label-lg" class="font-label text-label-lg">دعوت دوستان</span>
                </button>
            </section>

            <section aria-label="اشتراک فعال" class="flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">اشتراک فعال</h2>
                    <a href="#/services" data-design-text-token="label-md" class="font-label text-label-md text-secondary hover:underline">مشاهده همه</a>
                </div>
                <div id="home-active-host">
                    <div class="bg-surface-container border border-outline-variant rounded-lg p-gutter-lg">
                        <span class="font-body text-body-sm text-on-surface-variant">در حال بارگذاری…</span>
                    </div>
                </div>
            </section>

            <section aria-label="دسترسی سریع" class="flex flex-col gap-gutter-sm">
                <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">دسترسی سریع</h2>
                <div class="grid grid-cols-3 gap-gutter-sm">
                    <a href="#/buy" class="sx-quick-tile sx-quick-buy bg-surface-container border border-outline-variant hover:border-primary/60 rounded-lg p-gutter-md flex flex-col items-center justify-center gap-gutter-sm text-center transition-colors duration-state-change">
                        <div class="sx-tile-medallion w-10 h-10 rounded-md bg-primary-container text-on-primary-container flex items-center justify-center">
                            <span class="material-symbols-outlined text-title-md">shopping_bag</span>
                        </div>
                        <span data-design-text-token="label-md" class="font-label text-label-md text-on-surface">خرید اشتراک</span>
                    </a>
                    <a href="#/services" class="sx-quick-tile sx-quick-services bg-surface-container border border-outline-variant hover:border-primary/60 rounded-lg p-gutter-md flex flex-col items-center justify-center gap-gutter-sm text-center transition-colors duration-state-change">
                        <div class="sx-tile-medallion w-10 h-10 rounded-md bg-surface-container-high text-secondary flex items-center justify-center">
                            <span class="material-symbols-outlined text-title-md">dns</span>
                        </div>
                        <span data-design-text-token="label-md" class="font-label text-label-md text-on-surface">سرویس‌های من</span>
                    </a>
                    <a href="#/guide" class="sx-quick-tile sx-quick-guide bg-surface-container border border-outline-variant hover:border-primary/60 rounded-lg p-gutter-md flex flex-col items-center justify-center gap-gutter-sm text-center transition-colors duration-state-change">
                        <div class="sx-tile-medallion w-10 h-10 rounded-md bg-surface-container-high text-secondary flex items-center justify-center">
                            <span class="material-symbols-outlined text-title-md">menu_book</span>
                        </div>
                        <span data-design-text-token="label-md" class="font-label text-label-md text-on-surface">راهنمای اتصال</span>
                    </a>
                </div>
            </section>

            <section aria-label="آخرین فعالیت حساب" class="flex flex-col gap-gutter-sm">
                <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">آخرین فعالیت</h2>
                <div id="home-activity-host">
                    <div class="bg-surface-container border border-outline-variant rounded-lg px-gutter-lg py-gutter-md">
                        <span class="font-body text-body-sm text-on-surface-variant">در حال بارگذاری…</span>
                    </div>
                </div>
            </section>

            <div id="referralToast" hidden class="fixed bottom-24 inset-x-4 max-w-[493px] mx-auto z-50 bg-surface-container-highest border border-primary/40 rounded-lg px-gutter-md py-gutter-sm flex items-center justify-between shadow-xl">
                <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface">لینک دعوت کپی شد.</span>
                <span class="material-symbols-outlined text-title-sm text-secondary">check_circle</span>
            </div>

        </div>
    `;

    bindWalletCard(view);

    view.querySelector('#home-theme-btn')?.addEventListener('click', () => {
        hapticImpact('light');
        openThemeSheet({ isAdmin });
    });

    const referralToast = view.querySelector('#referralToast');
    let referralTimer = null;
    view.querySelector('#inviteBtn')?.addEventListener('click', async () => {
        hapticImpact('light');
        if (!inviteCode) {
            toast('کد دعوت در دسترس نیست', 'error');
            return;
        }
        let text = inviteCode;
        const bot = getBotUsername();
        if (bot) text = `https://t.me/${bot}?start=ref_${inviteCode}`;
        const ok = await copyToClipboard(text);
        if (!ok) {
            toast('کپی لینک دعوت ممکن نشد', 'error');
            return;
        }
        if (referralToast) {
            referralToast.hidden = false;
            if (referralTimer) clearTimeout(referralTimer);
            referralTimer = setTimeout(() => { referralToast.hidden = true; }, 2400);
        }
        try { window.Telegram?.WebApp?.HapticFeedback?.notificationOccurred?.('success'); } catch (_) { }
    });

    loadUser(view, (code, admin) => { inviteCode = code; isAdmin = admin; });
    loadActiveServices(view);
    loadLatestActivity(view);

    const pendingCleanup = await loadPendingBanner(view).catch(() => () => { });
    return () => {
        try { pendingCleanup && pendingCleanup(); } catch (_) { }
        if (referralTimer) clearTimeout(referralTimer);
    };
}

async function loadUser(view, onLoaded) {
    try {
        const res = await call('user_info');
        const info = res?.obj || null;
        if (!info) return;
        setUser(info);
        try { sessionStorage.setItem('faoxima_user_info', JSON.stringify({ balance: Number(info.balance) || 0 })); } catch (_) { }

        const card = view.querySelector('.wallet-card-3d');
        if (card && info.balance !== undefined) card.dataset.balance = String(Number(info.balance) || 0);
        if (info.balance !== undefined) updateWalletCard({ balance: Number(info.balance) || 0 });

        const badge = view.querySelector('#home-member-badge');
        if (badge) {
            const active = Number(info.count_order) > 0;
            badge.className = active
                ? 'px-gutter-sm py-0.5 rounded-full bg-success-container text-on-success-container font-label text-label-md'
                : 'px-gutter-sm py-0.5 rounded-full bg-surface-container-high text-on-surface-variant font-label text-label-md';
            badge.textContent = active ? 'فعال' : 'تازه‌وارد';
        }
        if (typeof onLoaded === 'function') onLoaded(String(info.codeInvitation || ''), !!info.is_admin);
    } catch (err) {
        toast(err.message || 'خطا در دریافت اطلاعات کاربری', 'error');
    }
}

async function loadActiveServices(view) {
    const host = view.querySelector('#home-active-host');
    if (!host) return;
    try {
        const res = await call('invoices', { params: { page: '1', limit: '3' } });
        const items = Array.isArray(res?.obj?.items) ? res.obj.items : [];
        if (!items.length) {
            host.innerHTML = `
                <div class="bg-surface-container border border-outline-variant rounded-lg p-gutter-lg flex flex-col gap-gutter-md">
                    <div class="flex items-center gap-gutter-md">
                        <div class="w-10 h-10 rounded-md bg-primary-container text-on-primary-container flex items-center justify-center">
                            <span class="material-symbols-outlined text-title-md">bolt</span>
                        </div>
                        <div class="flex flex-col">
                            <h3 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">هنوز اشتراک فعالی نداری</h3>
                            <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">اولین سرویس خود را از فروشگاه انتخاب کن.</p>
                        </div>
                    </div>
                    <a href="#/buy" class="inline-flex items-center justify-center gap-gutter-sm py-gutter-sm px-gutter-md rounded-md bg-primary text-on-primary font-label text-label-md shadow-lg shadow-primary/30">
                        <span class="material-symbols-outlined text-title-sm" aria-hidden="true">shopping_bag</span>
                        <span>مشاهده فروشگاه</span>
                    </a>
                </div>
            `;
            return;
        }
        const priority = (it) => {
            const s = String(it.status || it.Status || '').toLowerCase();
            if (s === 'active') return 0;
            if (s === 'sendedwarn') return 1;
            if (s === 'send_on_hold' || s === 'on_hold') return 2;
            return 3;
        };
        const active = [...items].sort((a, b) => priority(a) - priority(b))[0];
        host.innerHTML = renderActiveService(active);
    } catch (_) {
        host.innerHTML = `
            <div class="bg-surface-container border border-outline-variant rounded-lg p-gutter-lg flex items-center justify-between gap-gutter-sm">
                <span class="font-body text-body-sm text-on-surface-variant">دریافت سرویس‌ها ممکن نشد.</span>
                <button type="button" id="home-services-retry" class="px-gutter-md py-gutter-xs rounded-md bg-surface-container-high border border-outline-variant font-label text-label-md text-on-surface">تلاش مجدد</button>
            </div>
        `;
        host.querySelector('#home-services-retry')?.addEventListener('click', () => loadActiveServices(view));
    }
}

function renderActiveService(it) {
    const stats = invoiceStats(it);
    const rawStatus = String(it.status || it.Status || '').toLowerCase();
    const status = serviceStatus(rawStatus);
    const username = String(it.username || '');
    const title = it.name_product || 'سرویس';
    const isPending = rawStatus === 'send_on_hold' || rawStatus === 'on_hold';
    const subtitle = isPending
        ? 'در حال آماده‌سازی سرویس'
        : `${fmtFa(stats.days ?? 0)} روز باقی‌مانده${stats.expire ? ` • انقضا ${shortFaDate(stats.expire)}` : ''}`;
    const remain = stats.unlimited
        ? 'نامحدود'
        : `${fmtFa(stats.remainGb, 1)} از ${fmtFa(stats.totalGb)} گیگابایت`;
    const remainPct = stats.unlimited || !stats.totalGb
        ? 0
        : Math.max(0, Math.min(100, ((stats.remainGb ?? 0) / stats.totalGb) * 100));
    const tone = rawStatus === 'active' ? 'bg-success-container text-on-success-container'
        : rawStatus === 'sendedwarn' ? 'bg-warning-container text-on-warning-container'
            : rawStatus === 'send_on_hold' || rawStatus === 'on_hold' ? 'bg-warning-container text-on-warning-container'
                : 'bg-error-container text-on-error-container';
    const dotTone = rawStatus === 'active' ? 'bg-on-success-container'
        : rawStatus === 'sendedwarn' || rawStatus === 'send_on_hold' || rawStatus === 'on_hold' ? 'bg-on-warning-container'
            : 'bg-on-error-container';
    const barTone = rawStatus === 'active' ? 'bg-primary' : 'bg-warning';
    const badgeLabel = rawStatus === 'sendedwarn' ? 'رو به اتمام' : (isPending ? 'در انتظار' : status.label);
    const href = username ? `#/services/${encodeURIComponent(username)}` : '#/services';

    return `
        <a href="${href}" class="sx-active-card bg-surface-container border border-outline-variant hover:border-primary/60 rounded-lg p-gutter-lg flex flex-col gap-gutter-md transition-colors duration-state-change">
            <header class="flex items-center justify-between gap-gutter-sm">
                <div class="flex items-center gap-gutter-md">
                    <div class="sx-service-orb w-10 h-10 rounded-md bg-primary-container text-on-primary-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-title-md">bolt</span>
                    </div>
                    <div class="flex flex-col">
                        <h3 data-design-text-token="title-md" class="font-title text-title-md text-on-surface flex items-center gap-1.5 flex-wrap">${productTitleHtml(title)}</h3>
                        <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant tabular-nums">${escapeHtml(subtitle)}</p>
                    </div>
                </div>
                <span class="sx-status-pill inline-flex items-center gap-gutter-xs px-gutter-sm py-gutter-xs rounded-full ${tone} font-label text-label-md">
                    <span class="sx-status-dot w-1.5 h-1.5 rounded-full ${dotTone}"></span>
                    ${escapeHtml(badgeLabel)}
                </span>
            </header>

            <div class="flex flex-col gap-gutter-xs">
                <div class="flex items-center justify-between text-body-sm">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">حجم باقی‌مانده</span>
                    <span data-design-text-token="label-md" class="font-label text-label-md text-on-surface tabular-nums">${escapeHtml(remain)}</span>
                </div>
                <div class="sx-plasma-track w-full h-2 rounded-full bg-surface-container-highest overflow-hidden">
                    <div class="sx-plasma-fill h-full rounded-full ${barTone}" style="width:${faPercent(remainPct)}"></div>
                </div>
            </div>
        </a>
    `;
}

async function loadLatestActivity(view) {
    const host = view.querySelector('#home-activity-host');
    if (!host) return;
    try {
        const res = await call('transactions', { params: { page: '1', limit: '1', days: '30' } });
        const item = (Array.isArray(res?.obj?.items) ? res.obj.items : [])[0];
        if (!item) {
            host.innerHTML = `
                <div class="bg-surface-container border border-outline-variant rounded-lg px-gutter-lg py-gutter-md">
                    <span class="font-body text-body-sm text-on-surface-variant">هنوز تراکنشی ثبت نشده است. با شارژ کیف پول شروع کن.</span>
                </div>
            `;
            return;
        }
        const credit = String(item.direction || '') === 'credit';
        const cats = String(item.category_label || item.category || '');
        const title = credit
            ? (String(item.category || '').startsWith('topup_') ? 'شارژ کیف پول' : (item.category_label || 'شارژ کیف پول'))
            : (cats.includes('خرید') ? cats : `خرید ${item.description || cats || 'اشتراک'}`);
        const amount = Math.abs(Number(item.amount) || 0);
        const sign = credit ? '+' : '-';
        host.innerHTML = `
            <a href="#/history" class="bg-surface-container border border-outline-variant rounded-lg px-gutter-lg py-gutter-md flex items-center justify-between gap-gutter-md">
                <div class="flex items-center gap-gutter-md">
                    <div class="w-9 h-9 rounded-full ${credit ? 'bg-success-container text-on-success-container' : 'bg-primary-container text-on-primary-container'} flex items-center justify-center">
                        <span class="material-symbols-outlined text-title-sm">${credit ? 'arrow_downward' : 'shopping_bag'}</span>
                    </div>
                    <div class="flex flex-col">
                        <span data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">${escapeHtml(title)}</span>
                        <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${escapeHtml(shortMysqlFa(item.created_at))} • تایید شده</span>
                    </div>
                </div>
                <span data-design-text-token="label-lg" class="font-label text-label-lg ${credit ? 'text-on-success-container' : 'text-on-surface'} tabular-nums">${sign}${escapeHtml(fmtFa(amount))} تومان</span>
            </a>
        `;
    } catch (_) {
        host.innerHTML = `
            <div class="bg-surface-container border border-outline-variant rounded-lg px-gutter-lg py-gutter-md">
                <span class="font-body text-body-sm text-on-surface-variant">تاریخچه تراکنش‌ها در دسترس نیست.</span>
            </div>
        `;
    }
}

async function loadPendingBanner(view) {
    const host = view.querySelector('#home-pending-host');
    if (!host) return () => { };

    let pending = [];
    try {
        const res = await call('pending_payments');
        const all = Array.isArray(res?.obj?.pending) ? res.obj.pending : [];
        pending = all.filter((p) => (p.method !== 'cart to cart' && p.method !== 'carttocart_pv') || p.verify);
    } catch (_) { return () => { }; }
    if (!pending.length) return () => { };

    const externalGatewayPending = pending.find((p) => ['iranpay2', 'tonpay', 'rialit', 'tetraminator', 'cubepay', 'blupal', 'variza', 'abangateway', 'atlaspay'].includes(String(p.method || '').toLowerCase()));
    if (externalGatewayPending) {
        const autoJumpKey = 'faoxima_extgw_autojump_' + externalGatewayPending.order_id;
        let alreadyJumped = false;
        try { alreadyJumped = sessionStorage.getItem(autoJumpKey) === '1'; } catch (_) { }
        if (!alreadyJumped) {
            try { sessionStorage.setItem(autoJumpKey, '1'); } catch (_) { }
            window.location.hash = '#/watch/' + encodeURIComponent(externalGatewayPending.order_id);
            return () => { };
        }
    }

    host.innerHTML = pending.map(renderPendingCard).join('');

    host.querySelectorAll('[data-resume]').forEach((btn) => {
        btn.addEventListener('click', () => {
            hapticImpact('light');
            const order = btn.getAttribute('data-resume');
            if (order) window.location.hash = '#/watch/' + encodeURIComponent(order);
        });
    });

    host.querySelectorAll('[data-cancel]').forEach((btn) => {
        btn.addEventListener('click', async () => {
            hapticImpact('light');
            const order = btn.getAttribute('data-cancel');
            if (!order) return;
            const method = btn.getAttribute('data-method') || '';
            const ok = await showConfirm(method === 'rialit'
                ? 'از این پرداخت انصراف می‌دهید؟ می‌توانید پرداخت جدید بسازید. لینک قبلی در ریالیت باطل نمی‌شود؛ اگر بعداً تأیید شود، مبلغ سفارش به کیف پول اضافه می‌شود.'
                : (method === 'tetraminator'
                    ? 'از این پرداخت انصراف می‌دهید؟ می‌توانید پرداخت جدید بسازید. لینک قبلی در تترامیناتور باطل نمی‌شود؛ اگر بعداً تأیید شود، مبلغ سفارش به کیف پول اضافه می‌شود.'
                    : 'این فاکتور لغو شود؟'));
            if (!ok) return;
            try {
                if (btn.getAttribute('data-verify') === '1') {
                    await cancelVerifyPayment(order);
                } else {
                    await call('crypto_cancel_invoice', { method: 'POST', body: { order_id: order } });
                }
                toast('فاکتور لغو شد', 'success', 2500);
                await home(view);
            } catch (err) {
                toast(err.message || 'خطا در لغو فاکتور', 'error', 4000);
            }
        });
    });

    return startPendingTicker(host);
}

function fmtRemainMmSs(remainSec) {
    const s = Math.max(0, Math.floor(remainSec));
    if (s <= 0) return 'منقضی';
    const mm = Math.floor(s / 60);
    const ss = s % 60;
    return (mm < 10 ? '0' + mm : '' + mm) + ':' + (ss < 10 ? '0' + ss : '' + ss);
}

function fmtRemainHhMmSs(remainSec) {
    const s = Math.max(0, Math.floor(remainSec));
    if (s <= 0) return 'منقضی';
    const pad2 = (n) => n < 10 ? '0' + n : String(n);
    const hh = Math.floor(s / 3600);
    const mm = Math.floor((s % 3600) / 60);
    const ss = s % 60;
    return pad2(hh) + ':' + pad2(mm) + ':' + pad2(ss);
}

function startPendingTicker(host) {
    const nodes = host.querySelectorAll('.pending-remaining[data-expires-at]');
    if (!nodes.length) return () => { };
    function tick() {
        const nowSec = Math.floor(Date.now() / 1000);
        nodes.forEach((el) => {
            const exp = Number(el.getAttribute('data-expires-at')) || 0;
            if (exp <= 0) return;
            const method = String(el.getAttribute('data-method') || '');
            const fmt = method === 'tonpay' ? fmtRemainHhMmSs : fmtRemainMmSs;
            if ((method === 'rialit' || method === 'tetraminator') && (exp - nowSec) <= 0) {
                el.textContent = 'در انتظار نتیجه';
                return;
            }
            el.textContent = fmt(exp - nowSec);
        });
    }
    tick();
    const t = setInterval(tick, 1000);
    return () => clearInterval(t);
}

function renderPendingCard(p) {
    const expiresAt = Number(p.expires_at) || 0;
    const method = String(p.method || '').toLowerCase();
    const isTonpay = method === 'tonpay';
    const isRialit = method === 'rialit' || method === 'tetraminator';
    const linkPending = method === 'tetraminator' ? p.tetraminator : p.rialit;
    const cancelAllowed = p.cancel_eligible === true
        || (p.cancel_eligible !== false && (!p.verify || p.cancellable));
    const fmtRemain = isTonpay ? fmtRemainHhMmSs : fmtRemainMmSs;
    const rialitAwaitingResult = isRialit && ((linkPending && linkPending.awaiting_result) || (expiresAt > 0 && expiresAt <= Math.floor(Date.now() / 1000)));
    const initialRemain = rialitAwaitingResult
        ? 'در انتظار نتیجه'
        : (expiresAt > 0 ? fmtRemain(expiresAt - Math.floor(Date.now() / 1000)) : fmtRemain(p.remaining_sec || 0));
    const methodFa = p.method_label || methodLabel(p.method);
    const cur = p.currency_code ? ` (${escapeHtml(p.currency_code)})` : '';
    const canResume = !p.verify || p.resumable || p.status !== 'Unpaid';
    const resumeLabel = p.verify && p.resumable ? 'ادامه پرداخت' : 'ادامه پیگیری';
    return `
        <div class="pending-banner bg-surface-container border border-warning/50 rounded-lg p-gutter-md flex flex-col gap-gutter-sm">
            <div class="flex items-center gap-gutter-sm">
                <span class="material-symbols-outlined text-title-md text-warning" aria-hidden="true">hourglass_top</span>
                <div class="flex flex-col">
                    <span class="font-body text-body-sm text-on-surface-variant">پرداخت در انتظار تأیید</span>
                    <strong class="font-title text-title-sm text-on-surface">${escapeHtml(methodFa)}${cur}</strong>
                </div>
            </div>
            <div class="grid grid-cols-3 gap-gutter-sm">
                <div class="flex flex-col">
                    <span class="font-body text-body-sm text-on-surface-variant">کد فاکتور</span>
                    <span class="font-mono text-mono-sm text-on-surface break-all">${escapeHtml(p.order_id)}</span>
                </div>
                <div class="flex flex-col">
                    <span class="font-body text-body-sm text-on-surface-variant">مبلغ</span>
                    <span class="font-label text-label-md text-secondary tabular-nums">${escapeHtml(fmtPrice(p.amount))}</span>
                </div>
                <div class="flex flex-col">
                    <span class="font-body text-body-sm text-on-surface-variant">زمان باقی‌مانده</span>
                    <span class="font-mono text-mono-sm text-on-surface pending-remaining" data-expires-at="${expiresAt}" data-method="${escapeHtml(p.method || '')}">${escapeHtml(initialRemain)}</span>
                </div>
            </div>
            ${isRialit ? `<p class="pending-banner-note font-body text-body-sm text-on-surface-variant">${rialitAwaitingResult ? 'مهلت ورود به پرداخت تمام شده؛ در انتظار نتیجه' : ''}</p>` : ''}
            <div class="flex flex-col gap-gutter-sm">
                ${canResume ? `<button type="button" class="inline-flex items-center justify-center gap-gutter-sm py-gutter-sm px-gutter-md rounded-md bg-primary text-on-primary font-label text-label-md shadow-lg shadow-primary/30" data-resume="${escapeHtml(p.order_id)}">
                    <span class="material-symbols-outlined text-title-sm" aria-hidden="true">arrow_forward</span>
                    <span>${resumeLabel}</span>
                </button>` : ''}
                ${cancelAllowed ? `<button type="button" class="inline-flex items-center justify-center gap-gutter-sm py-gutter-sm px-gutter-md rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md" data-cancel="${escapeHtml(p.order_id)}" data-method="${escapeHtml(p.method || '')}" data-verify="${p.verify ? '1' : '0'}">
                    <span class="material-symbols-outlined text-title-sm" aria-hidden="true">close</span>
                    <span>${isRialit ? 'انصراف و پرداخت جدید' : 'انصراف'}</span>
                </button>` : ''}
            </div>
        </div>
    `;
}
