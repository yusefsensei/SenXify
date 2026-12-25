import { call } from '../api.js?v=0.0.53';
import { escapeHtml } from '../utils.js?v=0.0.52';
import { hapticImpact, hapticNotify } from '../telegram.js?v=0.0.52';
import { fmtFa } from '../v2/service-meta.js?v=1';
import { flagCodes, flagRow, plainTitle } from '../v2/flags.js?v=1';

function faNum(value) {
    return fmtFa(Number(value) || 0, 0);
}

function parseHashParams() {
    const raw = String((typeof location !== 'undefined' && location.hash) || '');
    const idx = raw.indexOf('?');
    return new URLSearchParams(idx >= 0 ? raw.slice(idx + 1).split('&').slice(0, 16).join('&') : '');
}

function readCachedBalance() {
    try {
        const raw = sessionStorage.getItem('senxify_user_info');
        if (!raw) return null;
        const parsed = JSON.parse(raw);
        const n = Number(parsed && parsed.balance);
        return Number.isFinite(n) ? n : null;
    } catch (_) {
        return null;
    }
}

function cacheBalance(balance) {
    try {
        sessionStorage.setItem('senxify_user_info', JSON.stringify({ balance: Number(balance) || 0 }));
    } catch (_) { }
}

async function fetchBalance() {
    try {
        const res = await call('user_info');
        const info = res?.obj || {};
        if (info.balance !== undefined && info.balance !== null) {
            const balance = Number(info.balance) || 0;
            cacheBalance(balance);
            return balance;
        }
    } catch (_) { }
    return readCachedBalance();
}

function randomOperationId() {
    try {
        const bytes = crypto.getRandomValues(new Uint8Array(16));
        return Array.from(bytes, (b) => b.toString(16).padStart(2, '0')).join('');
    } catch (_) {
        return `${Date.now().toString(16)}${Math.random().toString(16).slice(2)}`.slice(0, 32).padEnd(16, '0');
    }
}

function trafficLabel(gb) {
    const n = Number(gb) || 0;
    return n > 0 ? `${faNum(n)} گیگابایت` : 'حجم نامحدود';
}

function durationLabel(days) {
    const n = Number(days) || 0;
    if (n <= 0) return '';
    if (n === 1) return 'یک‌روزه';
    if (n === 30) return 'یک‌ماهه';
    if (n === 60) return 'دوماهه';
    if (n === 90) return 'سه‌ماهه';
    if (n === 180) return 'شش‌ماهه';
    if (n === 365) return 'یک‌ساله';
    return `${faNum(n)} روزه`;
}

function productSpecs(product) {
    const specs = [];
    if (product && product.traffic_gb !== undefined && product.traffic_gb !== null) specs.push(trafficLabel(product.traffic_gb));
    const duration = durationLabel(product?.time_days);
    if (duration) specs.push(duration);
    const ipLimit = Number(product?.ip_limit) || 0;
    if (ipLimit > 0) specs.push(`${faNum(ipLimit)} کاربر هم‌زمان`);
    return specs;
}

function specText(product) {
    return productSpecs(product).join(' • ') || 'بسته اشتراک';
}

function summarySpecText(product) {
    const parts = [];
    const duration = durationLabel(product?.time_days);
    if (duration) parts.push(duration);
    if (product?.traffic_gb !== undefined && product?.traffic_gb !== null) parts.push(trafficLabel(product.traffic_gb));
    const ipLimit = Number(product?.ip_limit) || 0;
    if (ipLimit > 0) parts.push(`${faNum(ipLimit)} کاربر هم‌زمان`);
    return parts.join(' • ') || specText(product);
}

function panelFlagCodes(panel, products) {
    const codes = [];
    const names = [panel?.name, ...(Array.isArray(products) ? products.map((p) => p?.name) : [])];
    for (const raw of names) {
        const text = String(raw || '');
        if (!/[\u{1F1E6}-\u{1F1FF}]{2}/u.test(text)) continue;
        for (const code of flagCodes(text)) {
            if (!codes.includes(code)) codes.push(code);
        }
    }
    return codes;
}

function panelTitle(panel) {
    return plainTitle(panel?.name) || String(panel?.id || 'پنل');
}

function minPrice(products) {
    const prices = (Array.isArray(products) ? products : [])
        .map((product) => Number(product?.price))
        .filter((price) => Number.isFinite(price) && price >= 0);
    return prices.length ? Math.min(...prices) : 0;
}

function durationGroups(products) {
    const groups = new Map();
    (Array.isArray(products) ? products : []).forEach((product) => {
        const days = Number(product?.time_days) || 0;
        if (!groups.has(days)) {
            groups.set(days, {
                days,
                label: durationLabel(days) || 'بسته',
                items: [],
            });
        }
        groups.get(days).items.push(product);
    });
    return Array.from(groups.values()).sort((a, b) => a.days - b.days);
}

function selectedTitleHtml(panel, product) {
    const flags = panelFlagCodes(panel, [product]);
    return `<span class="inline-flex items-center gap-1 flex-wrap">${escapeHtml(plainTitle(product?.name) || 'بسته اشتراک')}${flags.length ? flagRow(flags, 'w-3.5 h-2.5') : ''}</span>`;
}

async function loadStore() {
    const panelsRes = await call('countries');
    const panels = Array.isArray(panelsRes?.obj) ? panelsRes.obj.filter(Boolean) : [];
    if (!panels.length) return [];
    const groups = await Promise.all(panels.map(async (panel) => {
        try {
            const svcRes = await call('services', { params: { country_id: String(panel.id) } });
            const products = Array.isArray(svcRes?.obj) ? svcRes.obj.filter(Boolean) : [];
            return { panel, products };
        } catch (_) {
            return { panel, products: [] };
        }
    }));
    return groups.filter((group) => group.products.length > 0);
}

function resolveSelection(groups, params) {
    const panelKey = String(params.get('panel') || params.get('country_id') || '');
    const panelNameKey = String(params.get('panel_name') || '');
    const serviceKey = String(params.get('service') || params.get('service_id') || params.get('product') || '');
    const productNameKey = String(params.get('product_name') || '');

    let group = null;
    if (panelKey) group = groups.find((g) => String(g.panel.id) === panelKey) || null;
    if (!group && panelNameKey) group = groups.find((g) => String(g.panel.name) === panelNameKey) || null;
    if (!group && (serviceKey || productNameKey)) {
        group = groups.find((g) => g.products.some((p) => String(p.id) === serviceKey || (productNameKey && String(p.name) === productNameKey))) || null;
    }
    if (!group) group = groups[0];

    let product = null;
    if (serviceKey) product = group.products.find((p) => String(p.id) === serviceKey) || null;
    if (!product && productNameKey) {
        const wanted = plainTitle(productNameKey);
        product = group.products.find((p) => String(p.name) === productNameKey)
            || group.products.find((p) => plainTitle(p.name) === wanted)
            || group.products.find((p) => plainTitle(p.name) && wanted.includes(plainTitle(p.name)))
            || null;
    }
    if (!product) product = group.products[0];

    return { panel: group.panel, product, products: group.products };
}

function purchaseData(res) {
    const envelope = res && typeof res === 'object' ? res : {};
    const obj = envelope.obj && typeof envelope.obj === 'object' ? envelope.obj : {};
    return { ...envelope, ...obj };
}

function walletRedirectHref(shortfall) {
    const need = Math.ceil(Number(shortfall) || 0);
    if (need >= 1000) {
        const clamped = Math.min(1000000, Math.max(1000, need));
        return `#/wallet?amount=${clamped}&need=${need}`;
    }
    return '#/wallet';
}

async function validateDiscountCode(code, panelId, productId, basePrice) {
    const res = await call('discount_validate', {
        method: 'POST',
        body: {
            code,
            context: 'buy',
            product_code: String(productId),
            code_panel: String(panelId),
            base_price: Number(basePrice) || 0,
        },
    });
    const obj = res?.obj || {};
    const validatedPrice = Number(obj.final_price);
    if (!Number.isFinite(validatedPrice) || validatedPrice < 0) {
        throw new Error(String(res?.msg || 'کد تخفیف نامعتبر است.'));
    }
    return {
        code: String(obj.code || code),
        label: String(obj.label || obj.code || code),
        finalPrice: validatedPrice,
        message: String(obj.message || ''),
        panelId: String(panelId),
        productId: String(productId),
    };
}

function storeHeaderHtml(balance) {
    const balanceText = balance !== null && balance !== undefined ? `${faNum(balance)} تومان` : '—';
    return `
        <header class="flex items-center justify-between gap-gutter-sm">
            <div>
                <h1 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">فروشگاه</h1>
                <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">خرید از کیف پول، تحویل فوری</p>
            </div>
            <a href="#/wallet" class="inline-flex items-center gap-gutter-xs px-gutter-md py-gutter-xs rounded-full bg-surface-container border border-outline-variant text-on-surface hover:border-primary/60 transition-colors duration-state-change">
                <span class="material-symbols-outlined text-title-sm text-secondary">account_balance_wallet</span>
                <span id="storeBalance" data-design-text-token="label-md" class="font-label text-label-md tabular-nums">${escapeHtml(balanceText)}</span>
            </a>
        </header>
    `;
}

function storePageHtml(inner) {
    return `
        <div class="relative min-h-[884px] max-w-[525px] mx-auto bg-gradient-to-b from-primary-container/35 via-background to-background px-page-margin pt-gutter-lg pb-28 flex flex-col gap-gutter-lg">
            ${inner}
        </div>
    `;
}

function configHeaderHtml() {
    return `
        <header class="flex items-center justify-between gap-gutter-sm">
            <a href="#/buy" aria-label="بازگشت به فروشگاه" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                <span class="material-symbols-outlined text-title-md">chevron_right</span>
            </a>
            <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">پیکربندی اشتراک</h1>
            <div class="w-10"></div>
        </header>
    `;
}

function configPageHtml(inner) {
    return `
        <div class="relative min-h-[884px] max-w-[525px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">
            ${inner}
        </div>
    `;
}

function loadingCardHtml(text) {
    return `
        <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex items-center justify-center">
            <span class="font-body text-body-sm text-on-surface-variant">${escapeHtml(text)}</span>
        </section>
    `;
}

function errorCardHtml(title, message, retryId) {
    return `
        <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col items-center gap-gutter-md text-center">
            <span class="material-symbols-outlined text-headline-md text-on-surface-variant">cloud_off</span>
            <h2 class="font-title text-title-sm text-on-surface">${escapeHtml(title)}</h2>
            <p class="font-body text-body-sm text-on-surface-variant">${escapeHtml(message)}</p>
            <button type="button" id="${escapeHtml(retryId)}" class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg">تلاش مجدد</button>
        </section>
    `;
}

function emptyStoreCardHtml() {
    return `
        <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col items-center gap-gutter-md text-center">
            <span class="material-symbols-outlined text-headline-md text-on-surface-variant">inventory_2</span>
            <h2 class="font-title text-title-sm text-on-surface">هنوز محصولی برای فروش ثبت نشده است</h2>
            <p class="font-body text-body-sm text-on-surface-variant">در حال حاضر هیچ پنل فعالی با محصول قابل خرید وجود ندارد. پس از افزودن پنل و محصول در تنظیمات ربات، محصولات به‌صورت خودکار همین‌جا نمایش داده می‌شوند.</p>
            <div class="w-full flex flex-col gap-gutter-sm">
                <a href="#/wallet" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg">کیف پول</a>
                <a href="#/guide" class="w-full py-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md">راهنما</a>
            </div>
        </section>
    `;
}

function emptyConfigCardHtml() {
    return `
        <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col items-center gap-gutter-md text-center">
            <span class="material-symbols-outlined text-headline-md text-on-surface-variant">inventory_2</span>
            <h2 class="font-title text-title-sm text-on-surface">محصولی برای خرید وجود ندارد</h2>
            <p class="font-body text-body-sm text-on-surface-variant">پنل‌ها و محصولات فعال از تنظیمات ربات خوانده می‌شوند. در حال حاضر محصول قابل خریدی ثبت نشده است.</p>
            <a href="#/buy" class="w-full py-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md">بازگشت به فروشگاه</a>
        </section>
    `;
}

function storeCardHtml(group, index) {
    const { panel, products } = group;
    const flags = panelFlagCodes(panel, products);
    const featured = index === 0;
    const badge = featured ? 'پرفروش' : `${faNum(products.length)} بسته`;
    const badgeClass = featured
        ? 'px-gutter-sm py-0.5 rounded-full bg-primary-container text-on-primary-container font-label text-label-md'
        : 'px-gutter-sm py-0.5 rounded-full bg-surface-container-high text-on-surface-variant font-label text-label-md';
    const iconBoxClass = featured
        ? 'w-9 h-9 rounded-lg bg-primary text-on-primary flex items-center justify-center shadow-md shadow-primary/30'
        : (index === 2
            ? 'w-9 h-9 rounded-lg bg-secondary-container text-on-secondary-container flex items-center justify-center'
            : 'w-9 h-9 rounded-lg bg-surface-container-high border border-outline-variant text-secondary flex items-center justify-center');
    const icon = featured ? 'bolt' : (index === 2 ? 'send' : 'public');
    const cardClass = featured
        ? 'bg-surface-container border border-primary/50 rounded-xl p-gutter-md flex flex-col justify-between gap-gutter-sm shadow-lg shadow-primary/10'
        : 'bg-surface-container border border-outline-variant rounded-xl p-gutter-md flex flex-col justify-between gap-gutter-sm';
    const ctaClass = featured
        ? 'w-full py-gutter-xs px-gutter-sm rounded-md bg-primary text-on-primary text-center font-label text-label-md shadow-md shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change'
        : 'w-full py-gutter-xs px-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md hover:border-primary/60 active:scale-95 transition-transform duration-state-change';
    const href = `#/buy/config?panel=${encodeURIComponent(String(panel.id))}`;

    return `
        <article data-store-product="${escapeHtml(String(panel.id))}" data-component-id="card-action" data-component-type="card" data-component-variant="action" class="${cardClass}">
            <div class="flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between gap-gutter-xs">
                    <div class="${iconBoxClass}">
                        <span class="material-symbols-outlined text-title-md">${icon}</span>
                    </div>
                    <span class="${badgeClass}">${escapeHtml(badge)}</span>
                </div>

                <div class="flex flex-col gap-1">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">${escapeHtml(panelTitle(panel))}</h2>
                    ${flags.length ? flagRow(flags) : ''}
                </div>
            </div>

            <footer class="pt-gutter-sm border-t border-outline-variant flex flex-col gap-gutter-sm">
                <div class="flex items-baseline justify-between">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">از</span>
                    <span data-store-start data-design-text-token="title-sm" class="font-title text-title-sm ${featured ? 'text-secondary' : 'text-on-surface'} tabular-nums">${faNum(minPrice(products))} تومان</span>
                </div>
                <a href="${href}" data-store-cta class="${ctaClass}">${featured ? 'پیکربندی و خرید' : 'انتخاب بسته'}</a>
            </footer>
        </article>
    `;
}

export async function buy(view) {
    view.innerHTML = storePageHtml(`
        ${storeHeaderHtml(readCachedBalance())}
        ${loadingCardHtml('در حال دریافت پنل‌ها و محصولات فروشگاه…')}
    `);

    let groups;
    let balance;
    try {
        [groups, balance] = await Promise.all([loadStore(), fetchBalance()]);
    } catch (err) {
        if (!view.isConnected) return;
        view.innerHTML = storePageHtml(`
            ${storeHeaderHtml(readCachedBalance())}
            ${errorCardHtml('دریافت فروشگاه ممکن نشد', String(err?.message || 'اتصال به سرور برقرار نشد. لطفاً دوباره تلاش کنید.'), 'sxStoreRetry')}
        `);
        view.querySelector('#sxStoreRetry')?.addEventListener('click', () => buy(view));
        return;
    }
    if (!view.isConnected) return;

    if (!groups.length) {
        view.innerHTML = storePageHtml(`
            ${storeHeaderHtml(balance)}
            ${emptyStoreCardHtml()}
        `);
        return;
    }

    view.innerHTML = storePageHtml(`
        ${storeHeaderHtml(balance)}
        <main class="grid grid-cols-2 gap-gutter-sm" aria-label="پنل‌ها و محصولات فروشگاه">
            ${groups.map((group, index) => storeCardHtml(group, index)).join('')}
        </main>
    `);

    // Whole card opens the panel; the inner CTA keeps its own link.
    view.querySelectorAll('[data-store-product]').forEach((card) => {
        const open = () => {
            const cta = card.querySelector('[data-store-cta]');
            if (!cta || cta.getAttribute('aria-disabled') === 'true') return;
            const target = cta.getAttribute('href') || cta.getAttribute('data-fx-route') || '';
            if (target) location.hash = target;
        };
        card.classList.add('cursor-pointer');
        card.setAttribute('role', 'link');
        card.setAttribute('tabindex', '0');
        card.addEventListener('click', (event) => {
            if (event.target.closest('[data-store-cta]')) return;
            open();
        });
        card.addEventListener('keydown', (event) => {
            if (event.key !== 'Enter' && event.key !== ' ') return;
            event.preventDefault();
            open();
        });
    });
}

function successHtml(service, product, panel) {
    const username = String(service?.username || '');
    const serviceLink = username ? `#/services/${encodeURIComponent(username)}` : '#/services';
    return configPageHtml(`
        <header class="flex items-center justify-between gap-gutter-sm">
            <a href="#/buy" aria-label="بازگشت به فروشگاه" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                <span class="material-symbols-outlined text-title-md">chevron_right</span>
            </a>
            <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">سفارش تکمیل شد</h1>
            <div class="w-10"></div>
        </header>

        <section class="bg-surface-container border border-success/50 rounded-xl p-gutter-xl flex flex-col gap-gutter-lg">
            <div class="flex flex-col items-center text-center gap-gutter-sm">
                <div class="w-14 h-14 rounded-full bg-success-container text-on-success-container flex items-center justify-center">
                    <span class="material-symbols-outlined text-headline-lg" style="font-variation-settings: 'FILL' 1;">check_circle</span>
                </div>
                <h2 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">اشتراک با موفقیت فعال شد</h2>
                <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${escapeHtml(plainTitle(product?.name) || 'بسته انتخابی')} روی پنل ${escapeHtml(panelTitle(panel))} آماده اتصال است.</p>
                ${username ? `<div class="w-full bg-surface-container-low border border-outline-variant rounded-lg p-gutter-md font-body text-body-sm text-on-surface-variant">نام کاربری سرویس: <code dir="ltr" class="text-on-surface">${escapeHtml(username)}</code></div>` : ''}
            </div>

            <div class="flex flex-col gap-gutter-sm">
                <a href="${serviceLink}" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg shadow-lg shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change">مشاهده کانفیگ و اتصال</a>
                <a href="#/buy" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">خرید اشتراک دیگر</a>
                <a href="#/services" class="w-full py-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md">سرویس‌های من</a>
            </div>
        </section>
    `);
}

export async function storeConfig(view) {
    view.innerHTML = configPageHtml(`
        ${configHeaderHtml()}
        ${loadingCardHtml('در حال بارگذاری کاتالوگ…')}
    `);

    let groups;
    let balance;
    try {
        [groups, balance] = await Promise.all([loadStore(), fetchBalance()]);
    } catch (err) {
        if (!view.isConnected) return;
        view.innerHTML = configPageHtml(`
            ${configHeaderHtml()}
            ${errorCardHtml('دریافت فروشگاه ممکن نشد', String(err?.message || 'اتصال به سرور برقرار نشد. لطفاً دوباره تلاش کنید.'), 'sxStoreRetry')}
        `);
        view.querySelector('#sxStoreRetry')?.addEventListener('click', () => storeConfig(view));
        return;
    }
    if (!view.isConnected) return;
    if (!groups.length) {
        view.innerHTML = configPageHtml(`
            ${configHeaderHtml()}
            ${emptyConfigCardHtml()}
        `);
        return;
    }

    const params = parseHashParams();
    const initial = resolveSelection(groups, params);
    let panel = initial.panel;
    let product = initial.product;
    let products = initial.products;
    let activeDays = Number(product?.time_days) || 0;
    let balanceValue = balance !== null && balance !== undefined ? Number(balance) || 0 : 0;
    let discountInput = '';
    let discount = null;
    let discountError = '';
    let discountBusy = false;
    let customUsername = '';
    let errorMessage = '';
    let busy = false;
    let operationId = randomOperationId();

    function syncUrl() {
        try {
            const next = `#/buy/config?panel=${encodeURIComponent(String(panel.id))}&service=${encodeURIComponent(String(product.id))}`;
            if (location.hash !== next) history.replaceState(null, '', next);
        } catch (_) { }
    }

    function resetSelectionState() {
        discount = null;
        discountError = '';
        errorMessage = '';
        customUsername = '';
        operationId = randomOperationId();
    }

    function discountActive() {
        return !!(discount && discount.productId === String(product.id) && discount.panelId === String(panel.id));
    }

    function draw() {
        const durations = durationGroups(products);
        let duration = durations.find((item) => item.days === activeDays) || durations[0];
        if (!duration) return;
        if (activeDays !== duration.days) activeDays = duration.days;
        const durationProducts = duration.items;
        if (!durationProducts.some((item) => String(item.id) === String(product.id))) {
            product = durationProducts[0];
        }

        const activeDiscount = discountActive() ? discount : null;
        const price = Number(product.price) || 0;
        const payable = activeDiscount ? Number(activeDiscount.finalPrice) : price;
        const discountAmount = activeDiscount ? Math.max(0, price - payable) : 0;
        const shortfall = Math.max(0, payable - balanceValue);
        const canBuy = !!product && !!panel;
        const durationCols = durations.length <= 5 ? durations.length : 3;
        const durationNote = durations.length === 1
            ? (duration.label === 'یک‌ماهه' ? 'فقط اشتراک یک‌ماهه ارائه می‌شود' : `فقط ${duration.label} ارائه می‌شود`)
            : '';

        view.innerHTML = configPageHtml(`
            ${configHeaderHtml()}

            <!-- Product Selector Pills -->
            <section aria-label="انتخاب سرویس" class="flex flex-col gap-gutter-sm">
                <span data-design-text-token="label-md" class="font-label text-label-md text-on-surface-variant">سرویس انتخابی</span>
                <div id="productTabs" class="grid grid-cols-1 gap-gutter-sm">
                    ${groups.map((group) => {
                        const selected = String(group.panel.id) === String(panel.id);
                        const flags = panelFlagCodes(group.panel, group.products);
                        return `
                            <button type="button" data-panel-choice="${escapeHtml(String(group.panel.id))}" aria-pressed="${selected}" class="flex items-center justify-between px-gutter-md py-gutter-sm rounded-lg border text-right transition-colors duration-state-change ${selected ? 'bg-surface-container border-primary text-on-surface shadow-lg shadow-primary/20' : 'bg-surface-container border-outline-variant text-on-surface hover:border-primary/50'}">
                                <span class="font-title text-title-sm inline-flex items-center gap-1 flex-wrap">${escapeHtml(panelTitle(group.panel))}${flags.length ? flagRow(flags, 'w-3.5 h-2.5') : ''}</span>
                                <span class="font-body text-body-sm ${selected ? 'text-on-primary-container' : 'text-on-surface-variant'}">${faNum(group.products.length)} بسته</span>
                            </button>
                        `;
                    }).join('')}
                </div>
            </section>

            <!-- 1. Duration Selection -->
            <section aria-label="انتخاب مدت زمان" class="flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between gap-gutter-sm">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">۱. مدت زمان اشتراک</h2>
                    <span id="durationNote" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${escapeHtml(durationNote)}</span>
                </div>
                <div id="durationList" role="tablist" class="grid gap-gutter-xs p-1 rounded-md bg-surface-container border border-outline-variant grid-cols-${durationCols}">
                    ${durations.map((item) => {
                        const selected = item.days === activeDays;
                        return `
                            <button type="button" role="tab" aria-selected="${selected}" data-duration="${item.days}" class="py-gutter-sm px-gutter-xs rounded-sm font-label text-label-md transition-colors duration-state-change ${selected ? 'bg-primary text-on-primary shadow-sm' : 'text-on-surface hover:bg-surface-container-high'}">
                                ${escapeHtml(item.label)}
                            </button>
                        `;
                    }).join('')}
                </div>
            </section>

            <!-- 2. Traffic Volume Selection -->
            <section aria-label="انتخاب حجم ترافیک" class="flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between gap-gutter-sm">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">۲. حجم ترافیک</h2>
                    <span id="tierNote" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant"></span>
                </div>
                <div id="trafficGrid" class="grid grid-cols-2 gap-gutter-sm">
                    ${durationProducts.map((item) => {
                        const selected = String(item.id) === String(product.id);
                        const itemPrice = Number(item.price) || 0;
                        const itemTraffic = item?.traffic_gb !== undefined && item?.traffic_gb !== null
                            ? (Number(item.traffic_gb) > 0 ? `${faNum(item.traffic_gb)} گیگابایت` : 'حجم نامحدود')
                            : (plainTitle(item.name) || 'بسته اشتراک');
                        return `
                            <button type="button" data-product-choice="${escapeHtml(String(item.id))}" aria-pressed="${selected}" class="p-gutter-md rounded-lg border text-right flex flex-col gap-gutter-xs transition-colors duration-state-change ${selected ? 'bg-primary-container border-primary text-on-primary-container shadow-md shadow-primary/20' : 'bg-surface-container border-outline-variant text-on-surface hover:border-primary/50'}">
                                <div class="flex items-center justify-between gap-gutter-xs">
                                    <span class="font-title text-title-md tabular-nums">${escapeHtml(itemTraffic)}</span>
                                    ${selected ? '<span class="material-symbols-outlined text-title-sm text-secondary" style="font-variation-settings: \'FILL\' 1;">check_circle</span>' : ''}
                                </div>
                                <span class="font-label text-label-md tabular-nums ${selected ? 'text-on-primary-container' : 'text-on-surface-variant'}">${faNum(itemPrice)} تومان</span>
                            </button>
                        `;
                    }).join('')}
                </div>
            </section>

            ${panel.is_username ? `
            <!-- Custom Username -->
            <section aria-label="نام کاربری دلخواه" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between gap-gutter-sm">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">نام کاربری دلخواه</h2>
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${panel.is_username_required ? 'الزامی' : 'اختیاری'}</span>
                </div>
                <label class="font-body text-body-sm text-on-surface-variant" for="sxUsernameInput">
                    ${panel.is_username_required ? 'برای این پنل باید نام کاربری دلخواه وارد کنید.' : 'در صورت تمایل نام کاربری دلخواه وارد کنید؛ در غیر این صورت خودکار ساخته می‌شود.'}
                </label>
                <input id="sxUsernameInput" class="w-full h-12 px-gutter-md rounded-lg bg-surface-container border border-outline-variant text-on-surface placeholder:text-on-surface-variant/60 focus:border-primary focus:ring-1 focus:ring-primary font-body text-body-md" type="text" dir="ltr" autocomplete="off" autocapitalize="off" spellcheck="false" maxlength="40" placeholder="مثلاً my_service_1" value="${escapeHtml(customUsername)}">
            </section>` : ''}

            <!-- Discount Code -->
            <section aria-label="کد تخفیف" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between gap-gutter-sm">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">کد تخفیف</h2>
                    <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">اختیاری</span>
                </div>
                <div class="flex items-center gap-gutter-sm">
                    <input id="sxDiscountInput" class="flex-1 h-12 px-gutter-md rounded-lg bg-surface-container border border-outline-variant text-on-surface placeholder:text-on-surface-variant/60 focus:border-primary focus:ring-1 focus:ring-primary font-body text-body-md" style="min-width:0" type="text" dir="ltr" autocomplete="off" autocapitalize="characters" spellcheck="false" placeholder="کد تخفیف را وارد کنید" value="${escapeHtml(discountInput)}">
                    <button type="button" id="sxDiscountBtn" class="shrink-0 px-gutter-md py-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md hover:border-primary/60 ${discountBusy ? 'opacity-50' : ''}" ${discountBusy ? 'disabled' : ''}>${discountBusy ? 'در حال بررسی…' : (activeDiscount ? 'تغییر کد' : 'اعمال کد')}</button>
                </div>
                ${activeDiscount ? `
                    <div class="rounded-md bg-success-container text-on-success-container px-gutter-md py-gutter-sm font-body text-body-sm">
                        کد <strong>${escapeHtml(activeDiscount.label || activeDiscount.code)}</strong> اعمال شد؛ مبلغ نهایی ${faNum(payable)} تومان.
                    </div>` : (discountError ? `
                    <div class="rounded-md bg-error-container text-on-error-container px-gutter-md py-gutter-sm font-body text-body-sm">${escapeHtml(discountError)}</div>` : '')}
            </section>

            <!-- 3. Order Summary & Balance -->
            <section aria-label="خلاصه سفارش" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">خلاصه سفارش</h2>
                <div class="flex flex-col gap-gutter-sm text-body-sm">
                    <div class="flex items-center justify-between gap-gutter-sm">
                        <span class="text-on-surface-variant">سرویس</span>
                        <span id="summaryProduct" class="text-on-surface font-title text-title-sm">${selectedTitleHtml(panel, product)}</span>
                    </div>
                    <div class="flex items-center justify-between gap-gutter-sm">
                        <span class="text-on-surface-variant">مدت و حجم</span>
                        <span id="summarySpec" class="text-on-surface tabular-nums">${escapeHtml(summarySpecText(product))}</span>
                    </div>
                    ${activeDiscount ? `
                    <div class="flex items-center justify-between gap-gutter-sm">
                        <span class="text-on-surface-variant">تخفیف (${escapeHtml(activeDiscount.label || activeDiscount.code)})</span>
                        <span class="text-secondary tabular-nums">− ${faNum(discountAmount)} تومان</span>
                    </div>` : ''}
                    <div class="flex items-center justify-between gap-gutter-sm">
                        <span class="text-on-surface-variant">موجودی کیف پول</span>
                        <span id="summaryBalance" class="text-secondary tabular-nums">${faNum(balanceValue)} تومان</span>
                    </div>
                </div>

                <div class="pt-gutter-sm border-t border-outline-variant flex items-center justify-between gap-gutter-sm">
                    <span data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">مبلغ قابل پرداخت</span>
                    <span id="summaryPrice" data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface tabular-nums">${faNum(payable)} تومان</span>
                </div>

                <!-- Insufficient Balance Warning (shown dynamically when price > balance) -->
                <div id="insufficientAlert" ${shortfall > 0 ? '' : 'hidden'} class="sx-alert-insufficient rounded-md bg-error-container text-on-error-container px-gutter-md py-gutter-sm flex items-center justify-between gap-gutter-sm">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm">موجودی کیف پول کافی نیست (کمبود: <strong class="tabular-nums">${faNum(shortfall)} تومان</strong>). برای خرید، ابتدا کیف پول را شارژ کنید.</span>
                </div>

                <div id="unavailableAlert" hidden class="rounded-md bg-warning-container text-on-warning-container px-gutter-md py-gutter-sm font-body text-body-sm">
                    این بسته در فروشگاه فعال نیست. لطفاً بسته یا مدت دیگری انتخاب کنید.
                </div>

                ${errorMessage ? `<div id="purchaseError" role="alert" class="rounded-md bg-error-container text-on-error-container px-gutter-md py-gutter-sm font-body text-body-sm">${escapeHtml(errorMessage)}</div>` : ''}

                ${shortfall > 0 ? `
                <a id="sxPurchaseBtn" data-wallet-redirect="1" href="${walletRedirectHref(shortfall)}" class="sx-cta-wallet w-full py-gutter-md px-gutter-lg rounded-md bg-primary text-on-primary text-center font-label text-label-lg shadow-lg shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change inline-flex items-center justify-center gap-gutter-sm">
                    <span class="material-symbols-outlined text-title-md" aria-hidden="true">account_balance_wallet</span>
                    <span data-design-text-token="label-lg">موجودی کم است · شارژ کیف پول</span>
                </a>
                ` : `
                <button type="button" id="sxPurchaseBtn" class="w-full py-gutter-md px-gutter-lg rounded-md bg-primary text-on-primary text-center font-label text-label-lg shadow-lg shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change ${busy || !canBuy ? 'opacity-50 pointer-events-none' : ''}" ${busy || !canBuy ? 'disabled' : ''}>
                    <span data-design-text-token="label-lg">${busy ? 'در حال ثبت سفارش…' : 'تایید و خرید اشتراک'}</span>
                </button>
                `}
            </section>
        `);

        view.querySelectorAll('[data-panel-choice]').forEach((btn) => {
            btn.addEventListener('click', () => {
                const id = btn.getAttribute('data-panel-choice');
                const next = groups.find((g) => String(g.panel.id) === id);
                if (!next || String(next.panel.id) === String(panel.id)) return;
                hapticImpact('light');
                panel = next.panel;
                products = next.products;
                product = products[0];
                activeDays = Number(product?.time_days) || 0;
                resetSelectionState();
                syncUrl();
                draw();
            });
        });

        view.querySelectorAll('[data-duration]').forEach((btn) => {
            btn.addEventListener('click', () => {
                const days = Number(btn.getAttribute('data-duration'));
                const nextDuration = durationGroups(products).find((item) => item.days === days);
                if (!nextDuration || days === activeDays) return;
                hapticImpact('light');
                activeDays = days;
                product = nextDuration.items[0];
                resetSelectionState();
                syncUrl();
                draw();
            });
        });

        view.querySelectorAll('[data-product-choice]').forEach((btn) => {
            btn.addEventListener('click', () => {
                const id = btn.getAttribute('data-product-choice');
                const next = products.find((p) => String(p.id) === id);
                if (!next || String(next.id) === String(product.id)) return;
                hapticImpact('light');
                product = next;
                activeDays = Number(product?.time_days) || 0;
                resetSelectionState();
                syncUrl();
                draw();
            });
        });

        const usernameInput = view.querySelector('#sxUsernameInput');
        if (usernameInput) {
            usernameInput.addEventListener('input', () => { customUsername = usernameInput.value; });
        }

        const discountInputEl = view.querySelector('#sxDiscountInput');
        if (discountInputEl) {
            discountInputEl.addEventListener('input', () => { discountInput = discountInputEl.value; });
        }

        const discountBtn = view.querySelector('#sxDiscountBtn');
        if (discountBtn) {
            discountBtn.addEventListener('click', async () => {
                if (discountBusy) return;
                hapticImpact('light');
                const code = String(discountInput || '').trim();
                if (!code) {
                    discount = null;
                    discountError = 'کد تخفیف را وارد کنید.';
                    draw();
                    return;
                }
                discountBusy = true;
                draw();
                const targetPanelId = String(panel.id);
                const targetProductId = String(product.id);
                try {
                    const validated = await validateDiscountCode(code, targetPanelId, targetProductId, product.price);
                    if (!view.isConnected) return;
                    discount = validated;
                    discountInput = validated.code;
                    discountError = '';
                    errorMessage = '';
                    operationId = randomOperationId();
                    hapticNotify('success');
                } catch (err) {
                    if (!view.isConnected) return;
                    discount = null;
                    discountError = String(err?.message || 'کد تخفیف نامعتبر است.');
                    hapticNotify('error');
                } finally {
                    discountBusy = false;
                    if (view.isConnected) draw();
                }
            });
        }

        const purchaseBtn = view.querySelector('#sxPurchaseBtn');
        if (purchaseBtn && purchaseBtn.getAttribute('data-wallet-redirect') !== '1') {
            purchaseBtn.addEventListener('click', runPurchase);
        }
    }

    async function ensureDiscount() {
        const code = String(discountInput || '').trim();
        if (!code) {
            discount = null;
            return true;
        }
        if (discountActive() && String(discount.code).toLowerCase() === code.toLowerCase()) return true;
        try {
            const validated = await validateDiscountCode(code, String(panel.id), String(product.id), product.price);
            discount = validated;
            discountInput = validated.code;
            discountError = '';
            return true;
        } catch (err) {
            discount = null;
            discountError = String(err?.message || 'کد تخفیف نامعتبر است.');
            errorMessage = discountError;
            hapticNotify('error');
            return false;
        }
    }

    async function runPurchase() {
        if (busy) return;
        errorMessage = '';

        const username = String(customUsername || '').trim();
        if (panel.is_username_required && !username) {
            errorMessage = 'برای این پنل، انتخاب نام کاربری دلخواه ضروری است.';
            hapticNotify('warning');
            draw();
            return;
        }
        if (username && !/^[A-Za-z0-9_.-]{3,40}$/.test(username)) {
            errorMessage = 'نام کاربری معتبر نیست. فقط حروف انگلیسی، عدد، _ . - (۳ تا ۴۰ کاراکتر).';
            hapticNotify('warning');
            draw();
            return;
        }

        busy = true;
        draw();

        try {
            const discountOk = await ensureDiscount();
            if (!discountOk) {
                busy = false;
                operationId = randomOperationId();
                if (view.isConnected) draw();
                return;
            }

            const finalPayable = discountActive() ? Number(discount.finalPrice) : (Number(product.price) || 0);
            if (finalPayable > balanceValue) {
                busy = false;
                operationId = randomOperationId();
                hapticNotify('warning');
                window.location.hash = walletRedirectHref(finalPayable - balanceValue);
                return;
            }

            const body = {
                country_id: String(panel.id),
                service_id: String(product.id),
                operation_id: operationId,
            };
            if (discountActive()) body.discount_code = discount.code;
            if (username) body.custom_username = username;
            if (product.fx_enabled && product.fx_quote) body.fx_quote = String(product.fx_quote);

            const res = await call('purchase', { method: 'POST', body });
            if (!view.isConnected) return;
            const data = purchaseData(res);

            if (data.requires_payment || data.code === 'insufficient_balance' || data.redirect === 'wallet') {
                busy = false;
                operationId = randomOperationId();
                hapticNotify('warning');
                const refreshed = await fetchBalance();
                if (refreshed !== null && refreshed !== undefined) {
                    balanceValue = Number(refreshed) || 0;
                    cacheBalance(balanceValue);
                }
                const needAmount = Number(data.shortfall || data.amount_due || Math.max(0, finalPayable - balanceValue));
                window.location.hash = walletRedirectHref(needAmount);
                return;
            }

            if (data.service && data.success !== false) {
                hapticNotify('success');
                busy = false;
                const nextBalance = await fetchBalance();
                if (nextBalance !== null && nextBalance !== undefined) {
                    balanceValue = Number(nextBalance) || 0;
                    cacheBalance(balanceValue);
                }
                if (!view.isConnected) return;
                view.innerHTML = successHtml(data.service, product, panel);
                return;
            }

            busy = false;
            operationId = randomOperationId();
            errorMessage = String(data.message || res?.msg || 'پاسخ نامعتبر از سرور دریافت شد. لطفاً دوباره تلاش کنید.');
            hapticNotify('error');
            if (view.isConnected) draw();
        } catch (err) {
            if (!view.isConnected) return;
            busy = false;
            operationId = randomOperationId();
            const errObj = (err && err.data && typeof err.data === 'object') ? (err.data.obj || err.data) : null;
            const msg = String(err?.message || 'خطا در ثبت سفارش');
            if (err?.status === 402 || errObj?.code === 'insufficient_balance' || errObj?.redirect === 'wallet' || errObj?.requires_payment || /موجود|کافی|insufficient|Balance/i.test(msg)) {
                const refreshed = await fetchBalance();
                if (refreshed !== null && refreshed !== undefined) {
                    balanceValue = Number(refreshed) || 0;
                    cacheBalance(balanceValue);
                }
                const currentPayable = discountActive() ? Number(discount.finalPrice) : (Number(product.price) || 0);
                const needAmount = Number(errObj?.shortfall || errObj?.amount_due || Math.max(0, currentPayable - balanceValue));
                hapticNotify('warning');
                window.location.hash = walletRedirectHref(needAmount);
                return;
            }
            errorMessage = msg;
            hapticNotify('error');
            if (view.isConnected) draw();
        } finally {
            busy = false;
        }
    }

    draw();
}

export async function purchaseStates(view) {
    return storeConfig(view);
}
