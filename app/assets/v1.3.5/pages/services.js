import { call } from '../api.js?v=0.0.53';
import { escapeHtml } from '../utils.js?v=0.0.52';
import { invoiceStats, fmtFa, fmtDateFa } from '../v2/service-meta.js?v=1';
import { productTitleHtml } from '../v2/flags.js?v=1';

const EXPIRED_KEYS = new Set(['end_of_time', 'end_of_volume', 'disabled', 'disablebyadmin', 'disabledn', 'deactivev', 'expired', 'limited']);

function normalizeStatus(raw) {
    return String(raw ?? '').trim().toLowerCase();
}

function productSlug(it) {
    const raw = [it?.name_product, it?.description, it?.Service_location, it?.location, it?.panel_name]
        .filter((v) => typeof v === 'string' && v.trim() !== '')
        .join(' ')
        .toLowerCase();
    if (raw.includes('mtproto')) return 'mtproto';
    if (/tunnel\s*7|tunnel7|7\s*(?:tunnel|location|locations|لوکیشن)/.test(raw)) return 'tunnel7';
    const flags = raw.match(/[\u{1F1E6}-\u{1F1FF}]{2}/gu);
    if (/tunnel/.test(raw) && flags && flags.length >= 7) return 'tunnel7';
    return 'tunnel3';
}

function classify(it) {
    const key = normalizeStatus(it?.status ?? it?.Status ?? '');
    const stats = invoiceStats(it || {});
    if (key === 'send_on_hold' || key === 'on_hold') {
        return { kind: 'pending', key, stats };
    }
    const now = Math.floor(Date.now() / 1000);
    if (EXPIRED_KEYS.has(key) || key.includes('limit') || key.includes('disable') || (stats.expire > 0 && stats.expire <= now)) {
        const volumeExpired = key === 'end_of_volume' || key === 'limited' || key.includes('limit');
        return { kind: 'expired', key, stats, volumeExpired };
    }
    const remainPercent = stats.totalGb !== null && stats.totalGb > 0
        ? Math.max(0, 100 - stats.percent)
        : 100;
    const expiring = key === 'sendedwarn'
        || (stats.days !== null && stats.days <= 3)
        || (stats.totalGb !== null && stats.totalGb > 0 && remainPercent <= 15);
    return { kind: expiring ? 'expiring' : 'active', key, stats };
}

function totalGbOf(it, stats) {
    if (stats.totalGb !== null) return stats.totalGb;
    const volume = Number(it?.Volume ?? it?.volume ?? it?.total_traffic_gb);
    return Number.isFinite(volume) && volume > 0 ? volume : null;
}

function packageDuration(it) {
    const days = Number(it?.Service_time ?? it?.service_time ?? it?.service_time_days ?? 0);
    if (!Number.isFinite(days) || days <= 0) return null;
    if (days === 30) return 'یک‌ماهه';
    if (days === 60) return 'دوماهه';
    if (days === 90) return 'سه‌ماهه';
    if (days === 180) return 'شش‌ماهه';
    if (days === 365) return 'یک‌ساله';
    return `${fmtFa(days)} روزه`;
}

function activeCardHtml(it, expiring) {
    const username = String(it?.username || '');
    const title = String(it?.name_product || it?.product_name || '—');
    const stats = invoiceStats(it || {});
    const total = totalGbOf(it, stats);
    const used = stats.usedGb;
    const remain = total === null ? null : Math.max(0, stats.remainGb !== null ? stats.remainGb : total - used);
    const remainPercent = total !== null && total > 0
        ? Math.min(100, Math.max(0, (Number(remain) / total) * 100))
        : (total === null ? 100 : 0);
    const daysText = stats.days !== null ? fmtFa(stats.days) : '—';
    const expireText = stats.expire > 0 ? fmtDateFa(stats.expire) : '';
    const subtitle = `${daysText} روز باقی‌مانده${expireText ? ` • انقضا ${expireText}` : ''}`;
    const usedText = `مصرف شده: ${fmtFa(used, 1)} گیگابایت`;
    const remainText = total === null
        ? 'نامحدود'
        : `${fmtFa(remain, 1)} از ${fmtFa(total, 1)} گیگابایت`;
    const product = productSlug(it);
    const hrefDetail = `#/services/${escapeHtml(encodeURIComponent(username))}`;
    const hrefRenew = `#/buy/config?product=${product}`;

    if (expiring) {
        return `
            <article data-status="active" class="service-card bg-surface-container border border-warning/50 rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <header class="flex items-start justify-between gap-gutter-sm">
                    <div class="flex items-center gap-gutter-md">
                        <div class="w-10 h-10 rounded-md bg-secondary-container text-on-secondary-container flex items-center justify-center">
                            <span class="material-symbols-outlined text-title-md">send</span>
                        </div>
                        <div>
                            <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">${escapeHtml(title)}</h2>
                            <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant tabular-nums">${escapeHtml(subtitle)}</p>
                        </div>
                    </div>
                    <span class="inline-flex items-center gap-gutter-xs px-gutter-sm py-gutter-xs rounded-full bg-warning-container text-on-warning-container font-label text-label-md">رو به اتمام</span>
                </header>

                <div class="flex flex-col gap-gutter-xs">
                    <div class="flex items-center justify-between text-body-sm">
                        <span class="text-on-surface-variant">${escapeHtml(usedText)}</span>
                        <span class="text-on-surface font-label text-label-md tabular-nums">${escapeHtml(remainText)}</span>
                    </div>
                    <div class="w-full h-2 rounded-full bg-surface-container-highest overflow-hidden">
                        <div class="h-full rounded-full bg-warning" style="width:${remainPercent.toFixed(1)}%"></div>
                    </div>
                </div>

                <footer class="flex items-center gap-gutter-sm pt-gutter-xs">
                    <a href="${hrefDetail}" class="flex-1 py-gutter-sm px-gutter-md rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md">مشاهده</a>
                    <a href="${hrefRenew}" class="flex-1 py-gutter-sm px-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-md">تمدید فوری</a>
                </footer>
            </article>
        `;
    }

    return `
        <article data-status="active" class="service-card bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
            <header class="flex items-start justify-between gap-gutter-sm">
                <div class="flex items-center gap-gutter-md">
                    <div class="w-10 h-10 rounded-md bg-primary-container text-on-primary-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-title-md">bolt</span>
                    </div>
                    <div>
                        <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface flex items-center gap-1.5 flex-wrap">${productTitleHtml(title)}</h2>
                        <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant tabular-nums">${escapeHtml(subtitle)}</p>
                    </div>
                </div>
                <span class="inline-flex items-center gap-gutter-xs px-gutter-sm py-gutter-xs rounded-full bg-success-container text-on-success-container font-label text-label-md">فعال</span>
            </header>

            <div class="flex flex-col gap-gutter-xs">
                <div class="flex items-center justify-between text-body-sm">
                    <span class="text-on-surface-variant">${escapeHtml(usedText)}</span>
                    <span class="text-on-surface font-label text-label-md tabular-nums">${escapeHtml(remainText)}</span>
                </div>
                <div class="w-full h-2 rounded-full bg-surface-container-highest overflow-hidden">
                    <div class="h-full rounded-full bg-primary" style="width:${remainPercent.toFixed(1)}%"></div>
                </div>
            </div>

            <footer class="flex items-center gap-gutter-sm pt-gutter-xs">
                <a href="${hrefDetail}" class="flex-1 py-gutter-sm px-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-md">جزئیات و اتصال</a>
                <a href="${hrefRenew}" class="py-gutter-sm px-gutter-md rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md">تمدید</a>
            </footer>
        </article>
    `;
}

function pendingCardHtml(it, kind) {
    const title = String(it?.name_product || it?.product_name || '—');
    const stats = kind.stats;
    const total = totalGbOf(it, stats);
    const duration = packageDuration(it);
    const trafficText = total === null
        ? '—'
        : (total === 0 ? 'نامحدود' : `${fmtFa(total, 1)} گیگابایت`);
    const subtitle = `بسته${duration ? ` ${duration}` : ''} • ${trafficText}`;

    return `
        <article data-status="pending" class="service-card bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-sm">
            <header class="flex items-start justify-between gap-gutter-sm">
                <div class="flex items-center gap-gutter-md">
                    <div class="w-10 h-10 rounded-md bg-surface-container-high text-on-surface-variant flex items-center justify-center">
                        <span class="material-symbols-outlined text-title-md">public</span>
                    </div>
                    <div>
                        <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface flex items-center gap-1.5 flex-wrap">${productTitleHtml(title)}</h2>
                        <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${escapeHtml(subtitle)}</p>
                    </div>
                </div>
                <span class="inline-flex items-center gap-gutter-xs px-gutter-sm py-gutter-xs rounded-full bg-warning-container text-on-warning-container font-label text-label-md">در انتظار</span>
            </header>
            <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">سرویس در حال آماده‌سازی خودکار روی سرورهای مقصد است.</p>
        </article>
    `;
}

function expiredCardHtml(it, kind) {
    const title = String(it?.name_product || it?.product_name || '—');
    const stats = kind.stats;
    const total = totalGbOf(it, stats);
    const dateText = stats.expire > 0 ? fmtDateFa(stats.expire) : '—';
    const trafficText = total === null ? '—' : fmtFa(total, 1);
    const subtitle = `منقضی شده در ${dateText} • ${trafficText} گیگابایت`;
    const badgeClass = kind.volumeExpired
        ? 'bg-warning-container text-on-warning-container'
        : 'bg-error-container text-on-error-container';
    const product = productSlug(it);

    return `
        <article data-status="expired" class="service-card bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md opacity-85">
            <header class="flex items-start justify-between gap-gutter-sm">
                <div class="flex items-center gap-gutter-md">
                    <div class="w-10 h-10 rounded-md bg-surface-container-high text-on-surface-variant flex items-center justify-center">
                        <span class="material-symbols-outlined text-title-md">history</span>
                    </div>
                    <div>
                        <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface flex items-center gap-1.5 flex-wrap">${productTitleHtml(title)}</h2>
                        <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant tabular-nums">${escapeHtml(subtitle)}</p>
                    </div>
                </div>
                <span class="inline-flex items-center gap-gutter-xs px-gutter-sm py-gutter-xs rounded-full ${badgeClass} font-label text-label-md">منقضی شده</span>
            </header>
            <footer class="flex items-center justify-end">
                <a href="#/buy/config?product=${product}" class="w-full py-gutter-sm px-gutter-md rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md hover:border-primary/60">خرید مجدد این بسته</a>
            </footer>
        </article>
    `;
}

function renderCard(it) {
    const kind = classify(it);
    if (kind.kind === 'pending') return pendingCardHtml(it, kind);
    if (kind.kind === 'expired') return expiredCardHtml(it, kind);
    return activeCardHtml(it, kind.kind === 'expiring');
}

function skeletonCardHtml() {
    return `
        <div class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md" aria-hidden="true">
            <div class="flex items-center gap-gutter-md">
                <div class="w-10 h-10 rounded-md skeleton"></div>
                <div class="flex-1 flex flex-col gap-gutter-xs">
                    <div class="h-3.5 w-full rounded-full skeleton"></div>
                    <div class="h-3 w-full rounded-full skeleton" style="max-width:60%"></div>
                </div>
            </div>
            <div class="h-2 w-full rounded-full skeleton"></div>
        </div>
    `;
}

function skeletonCardsHtml() {
    return Array.from({ length: 3 }, skeletonCardHtml).join('');
}

function errorCardHtml(err) {
    const message = (err && err.message) ? String(err.message) : 'اتصال به سرور برقرار نشد.';
    return `
        <article class="bg-surface-container border border-error/50 rounded-xl p-gutter-lg flex flex-col items-center text-center gap-gutter-md" role="alert">
            <div class="w-12 h-12 rounded-full bg-error-container text-on-error-container flex items-center justify-center">
                <span class="material-symbols-outlined text-headline-md">error</span>
            </div>
            <div class="flex flex-col gap-gutter-xs">
                <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">دریافت سرویس‌ها با خطا روبرو شد</h2>
                <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${escapeHtml(message)}</p>
            </div>
            <button type="button" id="servicesRetry" class="px-gutter-lg py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-lg">تلاش مجدد</button>
        </article>
    `;
}

export async function services(view) {
    let items = [];
    let activeFilter = 'all';
    let loading = true;
    let loadError = false;
    let requestSeq = 0;
    let disposed = false;

    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/35 via-background to-background px-page-margin pt-gutter-lg pb-28 flex flex-col gap-gutter-lg">
            <header class="flex items-center justify-between gap-gutter-sm">
                <div>
                    <h1 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">سرویس‌های من</h1>
                    <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">مدیریت و تمدید اشتراک‌های فعال</p>
                </div>
                <span data-component-id="badge-numeric" data-component-type="badge" data-component-variant="numeric" id="servicesActiveBadge" class="inline-flex items-center px-gutter-md py-gutter-xs rounded-full bg-success-container text-on-success-container font-label text-label-md tabular-nums">۰ سرویس فعال</span>
            </header>

            <section aria-label="خلاصه سرویس‌ها" class="grid grid-cols-3 gap-gutter-sm">
                <div class="bg-surface-container border border-outline-variant rounded-lg p-gutter-md flex flex-col gap-0.5">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">فعال</span>
                    <span data-design-text-token="title-md" id="metricActive" class="font-title text-title-md text-on-success-container tabular-nums">۰</span>
                </div>
                <div class="bg-surface-container border border-outline-variant rounded-lg p-gutter-md flex flex-col gap-0.5">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">در انتظار</span>
                    <span data-design-text-token="title-md" id="metricPending" class="font-title text-title-md text-on-warning-container tabular-nums">۰</span>
                </div>
                <div class="bg-surface-container border border-outline-variant rounded-lg p-gutter-md flex flex-col gap-0.5">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">منقضی</span>
                    <span data-design-text-token="title-md" id="metricExpired" class="font-title text-title-md text-on-error-container tabular-nums">۰</span>
                </div>
            </section>

            <div role="tablist" aria-label="فیلتر سرویس‌ها" class="grid grid-cols-4 gap-gutter-xs p-1 rounded-md bg-surface-container border border-outline-variant">
                <button type="button" data-filter="all" class="filter-tab py-gutter-sm px-gutter-xs rounded-sm bg-primary text-on-primary font-label text-label-md">همه</button>
                <button type="button" data-filter="active" class="filter-tab py-gutter-sm px-gutter-xs rounded-sm text-on-surface hover:bg-surface-container-high font-label text-label-md">فعال</button>
                <button type="button" data-filter="pending" class="filter-tab py-gutter-sm px-gutter-xs rounded-sm text-on-surface hover:bg-surface-container-high font-label text-label-md">در انتظار</button>
                <button type="button" data-filter="expired" class="filter-tab py-gutter-sm px-gutter-xs rounded-sm text-on-surface hover:bg-surface-container-high font-label text-label-md">منقضی</button>
            </div>

            <main id="servicesList" class="flex flex-col gap-gutter-md" aria-busy="true">${skeletonCardsHtml()}</main>

            <section id="emptyServices" hidden class="bg-surface-container border border-outline-variant rounded-xl p-gutter-xl flex flex-col items-center text-center gap-gutter-md my-gutter-lg">
                <div class="w-14 h-14 rounded-full bg-primary-container text-on-primary-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg">dns</span>
                </div>
                <div class="flex flex-col gap-gutter-xs">
                    <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">هنوز اشتراکی ندارید</h2>
                    <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">برای شروع اتصال امن، یکی از سرویس‌های فروشگاه را انتخاب کنید.</p>
                </div>
                <a href="#/buy" class="px-gutter-lg py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-lg">مشاهده فروشگاه</a>
            </section>
        </div>
    `;

    const $list = view.querySelector('#servicesList');
    const $empty = view.querySelector('#emptyServices');
    const $badge = view.querySelector('#servicesActiveBadge');
    const $metricActive = view.querySelector('#metricActive');
    const $metricPending = view.querySelector('#metricPending');
    const $metricExpired = view.querySelector('#metricExpired');
    const $tabs = [...view.querySelectorAll('.filter-tab')];

    function setTabVisual(activeTab) {
        $tabs.forEach((tab) => {
            const active = tab === activeTab;
            tab.className = active
                ? 'filter-tab py-gutter-sm px-gutter-xs rounded-sm bg-primary text-on-primary font-label text-label-md'
                : 'filter-tab py-gutter-sm px-gutter-xs rounded-sm text-on-surface hover:bg-surface-container-high font-label text-label-md';
        });
    }

    function applyFilter() {
        if (loadError) {
            $list.hidden = false;
            $empty.hidden = true;
            return;
        }
        if (items.length === 0) {
            $list.hidden = true;
            $empty.hidden = false;
            return;
        }
        $list.hidden = false;
        $empty.hidden = true;
        $list.querySelectorAll('.service-card').forEach((card) => {
            card.hidden = activeFilter !== 'all' && card.dataset.status !== activeFilter;
        });
    }

    function renderStats() {
        let active = 0;
        let pending = 0;
        let expired = 0;
        items.forEach((it) => {
            const kind = classify(it).kind;
            if (kind === 'pending') pending += 1;
            else if (kind === 'expired') expired += 1;
            else active += 1;
        });
        $badge.textContent = `${fmtFa(active)} سرویس فعال`;
        $metricActive.textContent = fmtFa(active);
        $metricPending.textContent = fmtFa(pending);
        $metricExpired.textContent = fmtFa(expired);
    }

    $tabs.forEach((tab) => {
        tab.addEventListener('click', () => {
            if (loading) return;
            activeFilter = tab.dataset.filter || 'all';
            setTabVisual(tab);
            applyFilter();
        });
    });

    async function load() {
        const seq = ++requestSeq;
        loading = true;
        loadError = false;
        $list.hidden = false;
        $empty.hidden = true;
        $list.setAttribute('aria-busy', 'true');
        $list.innerHTML = skeletonCardsHtml();

        try {
            const res = await call('invoices', { params: { page: '1', limit: '10' } });
            if (disposed || seq !== requestSeq) return;
            const rawItems = Array.isArray(res?.obj?.items) ? res.obj.items : [];
            items = rawItems.filter((it) => it && typeof it === 'object');
            loading = false;
            renderStats();
            $list.innerHTML = items.map(renderCard).join('');
            $list.setAttribute('aria-busy', 'false');
            applyFilter();
        } catch (err) {
            if (disposed || seq !== requestSeq) return;
            loading = false;
            loadError = true;
            items = [];
            renderStats();
            $list.setAttribute('aria-busy', 'false');
            $list.hidden = false;
            $empty.hidden = true;
            $list.innerHTML = errorCardHtml(err);
            $list.querySelector('#servicesRetry')?.addEventListener('click', load);
        }
    }

    load();
    return () => {
        disposed = true;
        ++requestSeq;
    };
}
