import { call } from '../api.js?v=0.0.53';
import { escapeHtml, toast } from '../utils.js?v=0.0.52';
import { hapticImpact, hapticNotify } from '../telegram.js?v=0.0.52';
import { fmtFa } from '../v2/service-meta.js?v=1';
import { flagRow, productTitleHtml, plainTitle } from '../v2/flags.js?v=1';

const CATALOG = {
    tunnel3: {
        id: 'tunnel3',
        name: 'Tunnel 🇹🇷🇩🇪🇫🇷',
        subtitle: '۳ سرور پرسرعت',
        durations: [
            {
                key: '1d',
                label: 'یک‌روزه',
                packages: [{ gb: 10, price: 18000 }],
            },
            {
                key: '1m',
                label: 'یک‌ماهه',
                packages: [
                    { gb: 10, price: 45000 },
                    { gb: 20, price: 90000 },
                    { gb: 30, price: 133000 },
                    { gb: 40, price: 180000 },
                    { gb: 50, price: 220000 },
                    { gb: 60, price: 264000 },
                    { gb: 70, price: 308000 },
                    { gb: 80, price: 354000 },
                    { gb: 90, price: 397000 },
                    { gb: 100, price: 441000 },
                ],
            },
            {
                key: '2m',
                label: 'دوماهه',
                packages: [
                    { gb: 100, price: 453000 },
                    { gb: 120, price: 536000 },
                    { gb: 150, price: 644000 },
                    { gb: 180, price: 766000 },
                    { gb: 200, price: 847000 },
                ],
            },
            {
                key: '3m',
                label: 'سه‌ماهه',
                note: 'قیمت‌های زیر ۳۰۰ گیگ موقتی و قابل ویرایش هستند',
                packages: [
                    { gb: 100, price: 413000, provisional: true },
                    { gb: 120, price: 496000, provisional: true },
                    { gb: 150, price: 620000, provisional: true },
                    { gb: 180, price: 744000, provisional: true },
                    { gb: 200, price: 827000, provisional: true },
                    { gb: 250, price: 1033000, provisional: true },
                    { gb: 300, price: 1240000 },
                ],
            },
        ],
    },
    tunnel7: {
        id: 'tunnel7',
        name: 'Tunnel 🇹🇷🇩🇪🇫🇷🇵🇱🇨🇿🇯🇵🇫🇷',
        subtitle: '۷ لوکیشن • فقط یک‌ماهه',
        durations: [
            {
                key: '1m',
                label: 'یک‌ماهه',
                packages: [
                    { gb: 10, price: 50000 },
                    { gb: 20, price: 95000 },
                    { gb: 30, price: 138000 },
                    { gb: 40, price: 185000 },
                    { gb: 50, price: 225000 },
                    { gb: 60, price: 269000 },
                    { gb: 70, price: 313000 },
                    { gb: 80, price: 359000 },
                    { gb: 90, price: 402000 },
                    { gb: 100, price: 446000 },
                ],
            },
        ],
    },
    mtproto: {
        id: 'mtproto',
        name: 'Mtproto Tunnel France 🇫🇷',
        subtitle: 'پروکسی فرانسه • فقط یک‌ماهه',
        durations: [
            {
                key: '1m',
                label: 'یک‌ماهه',
                packages: [
                    { gb: 10, price: 35000 },
                    { gb: 20, price: 65000 },
                    { gb: 30, price: 95000 },
                    { gb: 40, price: 120000 },
                    { gb: 50, price: 155000 },
                ],
            },
        ],
    },
};

const DURATION_DAYS = { '1d': 1, '1m': 30, '2m': 60, '3m': 90 };
const catalogCache = {};

function faNum(value) {
    return fmtFa(Number(value) || 0, 0);
}

function parseHashParams() {
    const raw = String((typeof location !== 'undefined' && location.hash) || '');
    const idx = raw.indexOf('?');
    return new URLSearchParams(idx >= 0 ? raw.slice(idx + 1).split('&').slice(0, 12).join('&') : '');
}

function cloneCatalog() {
    return JSON.parse(JSON.stringify(CATALOG));
}

function readCachedBalance() {
    try {
        const raw = sessionStorage.getItem('faoxima_user_info');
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
        sessionStorage.setItem('faoxima_user_info', JSON.stringify({ balance: Number(balance) || 0 }));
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

function panelText(panel) {
    return `${panel?.id || ''} ${panel?.name || ''}`.toLowerCase();
}

function flagCount(text) {
    const matches = String(text || '').match(/[\u{1F1E6}-\u{1F1FF}]{2}/gu);
    return matches ? matches.length : 0;
}

function pickPanel(panels, productId) {
    const list = Array.isArray(panels) ? panels.filter(Boolean) : [];
    if (!list.length) return null;
    const scored = list.map((panel, idx) => {
        const text = panelText(panel);
        const flags = flagCount(text);
        let score = 0;
        if (productId === 'mtproto') {
            if (/mtproto|mt\s*proto/.test(text)) score += 100;
            if (/پروکسی|prox/.test(text)) score += 20;
            if (/france|فرانسه/.test(text)) score += 8;
            if (/tunnel\s*7|tunnel7/.test(text) || flags >= 3) score -= 50;
        } else if (productId === 'tunnel7') {
            if (/tunnel\s*7|tunnel7|t7/.test(text)) score += 100;
            if (/7\s*(?:مسیر|لوکیشن|location)/.test(text)) score += 60;
            if (flags >= 3) score += 45;
            if (/mtproto|prox|پروکسی/.test(text)) score -= 80;
        } else {
            if (/tunnel\s*3|tunnel3|t3/.test(text)) score += 100;
            if (/tunnel|تونل/.test(text)) score += 30;
            if (/mtproto|prox|پروکسی/.test(text)) score -= 80;
            if (/tunnel\s*7|tunnel7/.test(text) || flags >= 3) score -= 60;
        }
        return { panel, score, idx };
    });
    scored.sort((a, b) => (b.score - a.score) || (a.idx - b.idx));
    if (productId === 'tunnel3' && scored[0].score <= 0) {
        const fallback = scored.find((s) => !/mtproto|tunnel\s*7|tunnel7|پروکسی/.test(panelText(s.panel)));
        if (fallback) return fallback.panel;
    }
    return scored[0].score > 0 ? scored[0].panel : null;
}

function applyRealServices(catalogProduct, panel, services) {
    const product = catalogProduct;
    product.panel = panel ? { id: panel.id, name: panel.name || '' } : null;
    const list = Array.isArray(services) ? services : [];
    for (const duration of product.durations) {
        const days = DURATION_DAYS[duration.key] || 0;
        for (const pkg of duration.packages) {
            const match = list.find((svc) => Number(svc?.time_days) === days && Number(svc?.traffic_gb) === Number(pkg.gb));
            if (match) {
                const realPrice = Number(match.price);
                pkg.fallbackPrice = pkg.price;
                if (Number.isFinite(realPrice) && realPrice >= 0) pkg.price = realPrice;
                pkg.serviceId = String(match.id || '');
                pkg.serviceName = String(match.name || '');
                pkg.fx_quote = String(match.fx_quote || '');
                pkg.real = true;
            }
        }
    }
    return product;
}

let panelsPromise = null;
function loadPanels() {
    if (!panelsPromise) {
        panelsPromise = call('countries')
            .then((res) => (Array.isArray(res?.obj) ? res.obj : []))
            .catch(() => []);
    }
    return panelsPromise;
}

async function resolveProductCatalog(productId) {
    const id = CATALOG[productId] ? productId : 'tunnel3';
    if (catalogCache[id]) return catalogCache[id];
    const product = cloneCatalog()[id];
    try {
        const panels = await loadPanels();
        const panel = pickPanel(panels, id);
        if (!panel) {
            catalogCache[id] = product;
            return product;
        }
        let services = [];
        try {
            const svcRes = await call('services', { params: { country_id: String(panel.id) } });
            services = Array.isArray(svcRes?.obj) ? svcRes.obj : [];
        } catch (_) { services = []; }
        applyRealServices(product, panel, services);
    } catch (_) { /* Keep the reference catalog when live panels are unreachable. */ }
    catalogCache[id] = product;
    return product;
}

function resolvedProductOrFallback(productId) {
    const id = CATALOG[productId] ? productId : 'tunnel3';
    return catalogCache[id] || cloneCatalog()[id];
}

function randomOperationId() {
    try {
        const bytes = crypto.getRandomValues(new Uint8Array(16));
        return Array.from(bytes, (b) => b.toString(16).padStart(2, '0')).join('');
    } catch (_) {
        return `${Date.now().toString(16)}${Math.random().toString(16).slice(2)}`.slice(0, 32).padEnd(16, '0');
    }
}

function purchasePayload(res) {
    if (!res) return {};
    if (res.obj && (res.obj.success !== undefined || res.obj.requires_payment !== undefined || res.obj.service)) return res.obj;
    return res;
}

export async function buy(view) {
    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/35 via-background to-background px-page-margin pt-gutter-lg pb-28 flex flex-col gap-gutter-lg">

            <!-- Header -->
            <header class="flex items-center justify-between gap-gutter-sm">
                <div>
                    <h1 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">فروشگاه</h1>
                    <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">خرید از کیف پول، تحویل فوری</p>
                </div>
                <a href="#/wallet" class="inline-flex items-center gap-gutter-xs px-gutter-md py-gutter-xs rounded-full bg-surface-container border border-outline-variant text-on-surface hover:border-primary/60 transition-colors duration-state-change">
                    <span class="material-symbols-outlined text-title-sm text-secondary">account_balance_wallet</span>
                    <span id="storeBalance" data-design-text-token="label-md" class="font-label text-label-md tabular-nums">—</span>
                </a>
            </header>

            <!-- Compact 2-column product grid -->
            <main class="grid grid-cols-2 gap-gutter-sm">
                <article data-store-product="tunnel3" data-component-id="card-action" data-component-type="card" data-component-variant="action" class="bg-surface-container border border-primary/50 rounded-xl p-gutter-md flex flex-col justify-between gap-gutter-sm shadow-lg shadow-primary/10">
                    <div class="flex flex-col gap-gutter-sm">
                        <div class="flex items-center justify-between gap-gutter-xs">
                            <div class="w-9 h-9 rounded-lg bg-primary text-on-primary flex items-center justify-center shadow-md shadow-primary/30">
                                <span class="material-symbols-outlined text-title-md">bolt</span>
                            </div>
                            <span class="px-gutter-sm py-0.5 rounded-full bg-primary-container text-on-primary-container font-label text-label-md">پرفروش</span>
                        </div>

                        <div class="flex flex-col gap-1">
                            <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">Tunnel</h2>
                            ${flagRow(['TR', 'DE', 'FR'])}
                        </div>
                    </div>

                    <footer class="pt-gutter-sm border-t border-outline-variant flex flex-col gap-gutter-sm">
                        <div class="flex items-baseline justify-between">
                            <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">از</span>
                            <span data-store-start data-design-text-token="title-sm" class="font-title text-title-sm text-secondary tabular-nums">۱۸,۰۰۰ تومان</span>
                        </div>
                        <a href="#/buy/config?product=tunnel3" data-store-cta class="w-full py-gutter-xs px-gutter-sm rounded-md bg-primary text-on-primary text-center font-label text-label-md shadow-md shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change">پیکربندی و خرید</a>
                    </footer>
                </article>

                <article data-store-product="tunnel7" data-component-id="card-action" data-component-type="card" data-component-variant="action" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-md flex flex-col justify-between gap-gutter-sm">
                    <div class="flex flex-col gap-gutter-sm">
                        <div class="flex items-center justify-between gap-gutter-xs">
                            <div class="w-9 h-9 rounded-lg bg-surface-container-high border border-outline-variant text-secondary flex items-center justify-center">
                                <span class="material-symbols-outlined text-title-md">public</span>
                            </div>
                            <span class="px-gutter-sm py-0.5 rounded-full bg-surface-container-high text-on-surface-variant font-label text-label-md">یک‌ماهه</span>
                        </div>

                        <div class="flex flex-col gap-1">
                            <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">Tunnel Pro</h2>
                            ${flagRow(['TR', 'DE', 'FR', 'PL', 'CZ', 'JP'], 'w-3.5 h-2.5')}
                        </div>
                    </div>

                    <footer class="pt-gutter-sm border-t border-outline-variant flex flex-col gap-gutter-sm">
                        <div class="flex items-baseline justify-between">
                            <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">از</span>
                            <span data-store-start data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface tabular-nums">۵۰,۰۰۰ تومان</span>
                        </div>
                        <a href="#/buy/config?product=tunnel7" data-store-cta class="w-full py-gutter-xs px-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md hover:border-primary/60 active:scale-95 transition-transform duration-state-change">انتخاب بسته</a>
                    </footer>
                </article>

                <article data-store-product="mtproto" data-component-id="card-action" data-component-type="card" data-component-variant="action" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-md flex flex-col justify-between gap-gutter-sm">
                    <div class="flex flex-col gap-gutter-sm">
                        <div class="flex items-center justify-between gap-gutter-xs">
                            <div class="w-9 h-9 rounded-lg bg-secondary-container text-on-secondary-container flex items-center justify-center">
                                <span class="material-symbols-outlined text-title-md">send</span>
                            </div>
                            <span class="px-gutter-sm py-0.5 rounded-full bg-surface-container-high text-on-surface font-label text-label-md">یک‌ماهه</span>
                        </div>

                        <div class="flex flex-col gap-1">
                            <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">Mtproto France</h2>
                            <div class="flex items-center gap-1">
                                ${flagRow(['FR'])}
                                <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">فرانسه</span>
                            </div>
                        </div>
                    </div>

                    <footer class="pt-gutter-sm border-t border-outline-variant flex flex-col gap-gutter-sm">
                        <div class="flex items-baseline justify-between">
                            <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">از</span>
                            <span data-store-start data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface tabular-nums">۳۵,۰۰۰ تومان</span>
                        </div>
                        <a href="#/buy/config?product=mtproto" data-store-cta class="w-full py-gutter-xs px-gutter-sm rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-md hover:border-primary/60 active:scale-95 transition-transform duration-state-change">انتخاب بسته</a>
                    </footer>
                </article>
            </main>
        </div>
    `;

    const cached = readCachedBalance();
    const balanceEl = view.querySelector('#storeBalance');

    // Whole card opens the product; the inner CTA keeps its own link.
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
    if (balanceEl && cached !== null) balanceEl.textContent = `${faNum(cached)} تومان`;
    const balance = await fetchBalance();
    if (balanceEl && balance !== null && balance !== undefined) {
        balanceEl.textContent = `${faNum(balance)} تومان`;
    } else if (balanceEl && cached === null) {
        balanceEl.textContent = '۰ تومان';
    }

    // Live catalog: cheapest available package per product, sold-out cards disabled.
    await Promise.all(Object.keys(CATALOG).map((id) => resolveProductCatalog(id)));
    if (!view.isConnected) return;
    Object.keys(CATALOG).forEach((id) => {
        const card = view.querySelector(`[data-store-product="${id}"]`);
        if (!card) return;
        const product = resolvedProductOrFallback(id);
        const live = product.durations.flatMap((d) => d.packages).filter((pkg) => pkg.serviceId);
        const priceEl = card.querySelector('[data-store-start]');
        const cta = card.querySelector('[data-store-cta]');
        if (!live.length) {
            if (priceEl) priceEl.textContent = 'ناموجود';
            card.classList.add('opacity-60');
            if (cta) {
                cta.classList.add('pointer-events-none', 'opacity-50');
                cta.setAttribute('aria-disabled', 'true');
                cta.setAttribute('tabindex', '-1');
            }
            return;
        }
        if (priceEl) {
            const min = Math.min(...live.map((pkg) => Number(pkg.price) || 0));
            priceEl.textContent = `${faNum(min)} تومان`;
        }
    });
}

export async function storeConfig(view) {
    const params = parseHashParams();
    const initialProduct = CATALOG[params.get('product')] ? params.get('product') : 'tunnel3';

    let activeProductId = initialProduct;
    let activeDurationIdx = 0;
    let activePkgIdx = 0;
    let balance = readCachedBalance() ?? 0;

    function loadingHtml() {
        return `
            <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">
                <header class="flex items-center justify-between gap-gutter-sm">
                    <a href="#/buy" aria-label="بازگشت به فروشگاه" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                        <span class="material-symbols-outlined text-title-md">chevron_right</span>
                    </a>
                    <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">پیکربندی اشتراک</h1>
                    <div class="w-10"></div>
                </header>
                <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex items-center justify-center">
                    <span class="font-body text-body-sm text-on-surface-variant">در حال بارگذاری کاتالوگ…</span>
                </section>
            </div>
        `;
    }

    view.innerHTML = loadingHtml();

    const productPromise = resolveProductCatalog(initialProduct);
    const balancePromise = fetchBalance();
    const [balanceRes] = await Promise.all([balancePromise, productPromise]);
    if (balanceRes !== null && balanceRes !== undefined) balance = Number(balanceRes) || 0;

    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">

            <!-- Contextual Task Header -->
            <header class="flex items-center justify-between gap-gutter-sm">
                <a href="#/buy" aria-label="بازگشت به فروشگاه" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                    <span class="material-symbols-outlined text-title-md">chevron_right</span>
                </a>
                <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">پیکربندی اشتراک</h1>
                <div class="w-10"></div>
            </header>

            <!-- Product Selector Pills -->
            <section aria-label="انتخاب سرویس" class="flex flex-col gap-gutter-sm">
                <span data-design-text-token="label-md" class="font-label text-label-md text-on-surface-variant">سرویس انتخابی</span>
                <div id="productTabs" class="grid grid-cols-1 gap-gutter-sm"></div>
            </section>

            <!-- 1. Duration Selection -->
            <section aria-label="انتخاب مدت زمان" class="flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">۱. مدت زمان اشتراک</h2>
                    <span id="durationNote" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant"></span>
                </div>
                <div id="durationList" role="tablist" class="grid gap-gutter-xs p-1 rounded-md bg-surface-container border border-outline-variant"></div>
            </section>

            <!-- 2. Traffic Volume Selection -->
            <section aria-label="انتخاب حجم ترافیک" class="flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between">
                    <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">۲. حجم ترافیک</h2>
                    <span id="tierNote" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant"></span>
                </div>
                <div id="trafficGrid" class="grid grid-cols-2 gap-gutter-sm"></div>
            </section>

            <!-- 3. Order Summary & Balance -->
            <section aria-label="خلاصه سفارش" class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">خلاصه سفارش</h2>
                <div class="flex flex-col gap-gutter-sm text-body-sm">
                    <div class="flex items-center justify-between">
                        <span class="text-on-surface-variant">سرویس</span>
                        <span id="summaryProduct" class="text-on-surface font-title text-title-sm"></span>
                    </div>
                    <div class="flex items-center justify-between">
                        <span class="text-on-surface-variant">مدت و حجم</span>
                        <span id="summarySpec" class="text-on-surface tabular-nums"></span>
                    </div>
                    <div class="flex items-center justify-between">
                        <span class="text-on-surface-variant">موجودی کیف پول</span>
                        <span id="summaryBalance" class="text-secondary tabular-nums"></span>
                    </div>
                </div>

                <div class="pt-gutter-sm border-t border-outline-variant flex items-center justify-between">
                    <span data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">مبلغ قابل پرداخت</span>
                    <span id="summaryPrice" data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface tabular-nums"></span>
                </div>

                <!-- Insufficient Balance Warning (shown dynamically when price > balance) -->
                <div id="insufficientAlert" hidden class="rounded-md bg-error-container text-on-error-container px-gutter-md py-gutter-sm flex items-center justify-between gap-gutter-sm">
                    <span data-design-text-token="body-sm" class="font-body text-body-sm">موجودی کیف پول برای این بسته کافی نیست.</span>
                    <a href="#/wallet" class="font-label text-label-md underline whitespace-nowrap">شارژ کیف پول</a>
                </div>

                <div id="unavailableAlert" hidden class="rounded-md bg-warning-container text-on-warning-container px-gutter-md py-gutter-sm font-body text-body-sm">
                    این بسته در فروشگاه فعال نیست. لطفاً بسته یا مدت دیگری انتخاب کنید.
                </div>

                <a id="confirmPurchaseBtn" href="#/buy/states" class="w-full py-gutter-md px-gutter-lg rounded-md bg-primary text-on-primary text-center font-label text-label-lg shadow-lg shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change">
                    <span data-design-text-token="label-lg">تایید و خرید اشتراک</span>
                </a>
            </section>

        </div>
    `;

    const productTabs = view.querySelector('#productTabs');
    const durationList = view.querySelector('#durationList');
    const trafficGrid = view.querySelector('#trafficGrid');
    const durationNote = view.querySelector('#durationNote');
    const tierNote = view.querySelector('#tierNote');
    const summaryProduct = view.querySelector('#summaryProduct');
    const summarySpec = view.querySelector('#summarySpec');
    const summaryBalance = view.querySelector('#summaryBalance');
    const summaryPrice = view.querySelector('#summaryPrice');
    const insufficientAlert = view.querySelector('#insufficientAlert');
    const unavailableAlert = view.querySelector('#unavailableAlert');
    const confirmBtn = view.querySelector('#confirmPurchaseBtn');

    function draw() {
        const products = Object.values(CATALOG).map((p) => resolvedProductOrFallback(p.id));
        let product = resolvedProductOrFallback(activeProductId);
        if (activeDurationIdx >= product.durations.length) activeDurationIdx = 0;
        const duration = product.durations[activeDurationIdx];
        if (activePkgIdx >= duration.packages.length) activePkgIdx = 0;
        const pkg = duration.packages[activePkgIdx];
        const price = Number(pkg.price) || 0;
        const insufficient = price > balance;
        const unavailable = !product.panel?.id || !pkg.serviceId;

        productTabs.innerHTML = products.map((p) => {
            const selected = p.id === activeProductId;
            return `
                <button type="button" data-product="${p.id}" class="flex items-center justify-between px-gutter-md py-gutter-sm rounded-lg border text-right transition-colors duration-state-change ${selected ? 'bg-surface-container border-primary text-on-surface shadow-lg shadow-primary/20' : 'bg-surface-container border-outline-variant text-on-surface hover:border-primary/50'}">
                    <span class="font-title text-title-sm inline-flex items-center gap-1.5 flex-wrap">${productTitleHtml(p.name, 'w-3.5 h-2.5')}</span>
                    <span class="font-body text-body-sm ${selected ? 'text-on-primary-container' : 'text-on-surface-variant'}">${p.subtitle}</span>
                </button>
            `;
        }).join('');

        durationList.className = `grid gap-gutter-xs p-1 rounded-md bg-surface-container border border-outline-variant grid-cols-${product.durations.length}`;
        durationList.innerHTML = product.durations.map((d, idx) => {
            const selected = idx === activeDurationIdx;
            return `
                <button type="button" role="tab" aria-selected="${selected}" data-dur="${idx}" class="py-gutter-sm px-gutter-xs rounded-sm font-label text-label-md transition-colors duration-state-change ${selected ? 'bg-primary text-on-primary shadow-sm' : 'text-on-surface hover:bg-surface-container-high'}">
                    ${d.label}
                </button>
            `;
        }).join('');

        durationNote.textContent = product.durations.length === 1 ? 'فقط اشتراک یک‌ماهه ارائه می‌شود' : '';
        tierNote.textContent = duration.note || '';

        trafficGrid.innerHTML = duration.packages.map((item, idx) => {
            const selected = idx === activePkgIdx;
            const gone = !item.serviceId;
            return `
                <button type="button" data-pkg="${idx}" class="p-gutter-md rounded-lg border text-right flex flex-col gap-gutter-xs transition-colors duration-state-change ${selected ? 'bg-primary-container border-primary text-on-primary-container shadow-md shadow-primary/20' : 'bg-surface-container border-outline-variant text-on-surface hover:border-primary/50'} ${gone ? 'opacity-60' : ''}">
                    <div class="flex items-center justify-between">
                        <span class="font-title text-title-md tabular-nums">${faNum(item.gb)} گیگابایت</span>
                        ${selected ? '<span class="material-symbols-outlined text-title-sm text-secondary" style="font-variation-settings: \'FILL\' 1;">check_circle</span>' : ''}
                    </div>
                    <span class="font-label text-label-md tabular-nums ${selected ? 'text-on-primary-container' : 'text-on-surface-variant'}">${gone ? 'ناموجود' : `${faNum(item.price)} تومان`}</span>
                </button>
            `;
        }).join('');

        summaryProduct.innerHTML = `<span class="inline-flex items-center gap-1 flex-wrap">${productTitleHtml(product.name, 'w-3.5 h-2.5')}</span>`;
        summarySpec.textContent = `${duration.label} • ${faNum(pkg.gb)} گیگابایت`;
        summaryPrice.textContent = unavailable ? 'ناموجود' : `${faNum(price)} تومان`;
        summaryBalance.textContent = `${faNum(balance)} تومان`;
        insufficientAlert.hidden = !insufficient || unavailable;
        unavailableAlert.hidden = !unavailable;
        confirmBtn.classList.toggle('opacity-50', unavailable);
        confirmBtn.classList.toggle('pointer-events-none', unavailable);
        confirmBtn.textContent = unavailable ? 'این بسته موجود نیست' : 'تایید و خرید اشتراک';
        if (unavailable) confirmBtn.removeAttribute('href');
        else confirmBtn.href = `#/buy/states?product=${encodeURIComponent(product.id)}&dur=${activeDurationIdx}&pkg=${activePkgIdx}&state=${insufficient ? 'insufficient' : 'confirm'}`;

        productTabs.querySelectorAll('button').forEach((btn) => {
            btn.addEventListener('click', () => {
                hapticImpact('light');
                activeProductId = btn.dataset.product;
                activeDurationIdx = activeProductId === 'tunnel3' ? 1 : 0;
                activePkgIdx = 0;
                const queued = resolveProductCatalog(activeProductId);
                draw();
                queued.then(() => { if (view.isConnected) draw(); });
            });
        });

        durationList.querySelectorAll('button').forEach((btn) => {
            btn.addEventListener('click', () => {
                hapticImpact('light');
                activeDurationIdx = Number(btn.dataset.dur);
                activePkgIdx = 0;
                draw();
            });
        });

        trafficGrid.querySelectorAll('button').forEach((btn) => {
            btn.addEventListener('click', () => {
                hapticImpact('light');
                activePkgIdx = Number(btn.dataset.pkg);
                draw();
            });
        });
    }

    draw();
}

function resolveStateSelection(params) {
    const productId = CATALOG[params.get('product')] ? params.get('product') : 'tunnel3';
    const product = resolvedProductOrFallback(productId);
    let durationIdx = 0;
    const durParam = params.get('dur');
    if (durParam !== null && durParam !== '') {
        const asNum = Number(durParam);
        if (Number.isInteger(asNum) && asNum >= 0 && asNum < product.durations.length) {
            durationIdx = asNum;
        } else {
            const byKey = product.durations.findIndex((d) => d.key === durParam || d.label === durParam);
            if (byKey >= 0) durationIdx = byKey;
        }
    }
    const duration = product.durations[durationIdx] || product.durations[0];
    let pkgIdx = 0;
    const pkgParam = params.get('pkg');
    if (pkgParam !== null && pkgParam !== '') {
        const n = Number(pkgParam);
        if (Number.isInteger(n) && n >= 0 && n < duration.packages.length) pkgIdx = n;
    }
    const pkg = duration.packages[pkgIdx] || duration.packages[0];
    return { productId, product, durationIdx, duration, pkgIdx, pkg };
}

export async function purchaseStates(view) {
    const params = parseHashParams();
    const initialSelection = resolveStateSelection(params);
    const initialProduct = initialSelection.productId;

    let selection = initialSelection;
    let balance = readCachedBalance() ?? 0;
    let activeState = ['confirm', 'insufficient', 'pending', 'success', 'failed'].includes(params.get('state'))
        ? params.get('state')
        : 'confirm';
    let purchasedService = null;
    let failureMessage = '';
    let busy = false;

    function showLoading() {
        view.innerHTML = `
            <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">
                <header class="flex items-center justify-between gap-gutter-sm">
                    <a href="#/buy" aria-label="بازگشت" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                        <span class="material-symbols-outlined text-title-md">chevron_right</span>
                    </a>
                    <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">وضعیت سفارش و پرداخت</h1>
                    <div class="w-10"></div>
                </header>
                <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex items-center justify-center">
                    <span class="font-body text-body-sm text-on-surface-variant">در حال بارگذاری سفارش…</span>
                </section>
            </div>
        `;
    }

    showLoading();
    const [, balanceRes] = await Promise.all([
        resolveProductCatalog(initialProduct),
        fetchBalance(),
    ]);
    if (balanceRes !== null && balanceRes !== undefined) balance = Number(balanceRes) || 0;
    selection = resolveStateSelection(params);

    const configHref = `#/buy/config?product=${encodeURIComponent(selection.productId)}`;

    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">

            <!-- Header -->
            <header class="flex items-center justify-between gap-gutter-sm">
                <a href="${configHref}" aria-label="بازگشت" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                    <span class="material-symbols-outlined text-title-md">chevron_right</span>
                </a>
                <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">وضعیت سفارش و پرداخت</h1>
                <div class="w-10"></div>
            </header>

            <!-- State Switcher -->
            <div role="tablist" aria-label="پیش‌نمایش وضعیت‌ها" class="grid grid-cols-5 gap-1 p-1 rounded-md bg-surface-container border border-outline-variant">
                <button type="button" data-state="confirm" class="st-tab py-2 px-1 rounded-sm bg-primary text-on-primary font-label text-label-md">تایید</button>
                <button type="button" data-state="insufficient" class="st-tab py-2 px-1 rounded-sm text-on-surface font-label text-label-md">کمبود</button>
                <button type="button" data-state="pending" class="st-tab py-2 px-1 rounded-sm text-on-surface font-label text-label-md">انتظار</button>
                <button type="button" data-state="success" class="st-tab py-2 px-1 rounded-sm text-on-surface font-label text-label-md">موفق</button>
                <button type="button" data-state="failed" class="st-tab py-2 px-1 rounded-sm text-on-surface font-label text-label-md">خطا</button>
            </div>

            <!-- 1. Purchase Confirmation -->
            <section id="panel-confirm" class="st-panel bg-surface-container border border-outline-variant rounded-xl p-gutter-xl flex flex-col gap-gutter-lg">
                <div class="flex flex-col items-center text-center gap-gutter-sm">
                    <div class="w-14 h-14 rounded-full bg-primary-container text-on-primary-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-headline-lg">shopping_cart_checkout</span>
                    </div>
                    <h2 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">تایید خرید اشتراک</h2>
                    <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">مبلغ سفارش بلافاصله از موجودی کیف پول کسر می‌شود.</p>
                </div>

                <div class="bg-surface-container-low border border-outline-variant rounded-lg p-gutter-md flex flex-col gap-gutter-sm text-body-sm">
                    <div class="flex justify-between"><span class="text-on-surface-variant">سرویس</span><span id="confirmProduct" class="text-on-surface font-title text-title-sm"></span></div>
                    <div class="flex justify-between"><span class="text-on-surface-variant">بسته</span><span id="confirmSpec" class="text-on-surface tabular-nums"></span></div>
                    <div class="flex justify-between border-t border-outline-variant pt-gutter-sm"><span class="text-on-surface-variant">مبلغ</span><span id="confirmAmount" class="text-secondary font-title text-title-md tabular-nums"></span></div>
                </div>

                <div class="flex flex-col gap-gutter-sm">
                    <button type="button" id="confirmPurchaseAction" data-goto="success" class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg">پرداخت و فعال‌سازی</button>
                    <a href="${configHref}" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">بازگشت</a>
                </div>
            </section>

            <!-- 2. Insufficient Wallet Balance -->
            <section id="panel-insufficient" hidden class="st-panel bg-surface-container border border-warning/50 rounded-xl p-gutter-xl flex flex-col gap-gutter-lg">
                <div class="flex flex-col items-center text-center gap-gutter-sm">
                    <div class="w-14 h-14 rounded-full bg-warning-container text-on-warning-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-headline-lg">account_balance_wallet</span>
                    </div>
                    <h2 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">موجودی کیف پول کافی نیست</h2>
                    <p id="insufficientText" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant tabular-nums"></p>
                </div>

                <div class="flex flex-col gap-gutter-sm">
                    <a id="insufficientTopupLink" href="#/recharge" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg">پرداخت و افزایش موجودی</a>
                    <a href="${configHref}" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">تغییر بسته</a>
                </div>
            </section>

            <!-- 3. Payment Pending -->
            <section id="panel-pending" hidden class="st-panel bg-surface-container border border-warning/40 rounded-xl p-gutter-xl flex flex-col gap-gutter-lg">
                <div class="flex flex-col items-center text-center gap-gutter-sm">
                    <div class="w-14 h-14 rounded-full bg-warning-container text-on-warning-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-headline-lg">hourglass_top</span>
                    </div>
                    <h2 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">در انتظار تایید پرداخت</h2>
                    <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">تراکنش شما ثبت شده است و پس از تایید خودکار به موجودی اضافه می‌شود.</p>
                </div>
                <a href="#/history" class="w-full py-gutter-md rounded-md bg-surface-container-high border border-outline-variant text-on-surface text-center font-label text-label-lg">پیگیری در تاریخچه تراکنش‌ها</a>
            </section>

            <!-- 4. Payment Successful & Subscription Activated -->
            <section id="panel-success" hidden class="st-panel bg-surface-container border border-success/50 rounded-xl p-gutter-xl flex flex-col gap-gutter-lg">
                <div class="flex flex-col items-center text-center gap-gutter-sm">
                    <div class="w-14 h-14 rounded-full bg-success-container text-on-success-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-headline-lg" style="font-variation-settings: 'FILL' 1;">check_circle</span>
                    </div>
                    <h2 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">اشتراک با موفقیت فعال شد</h2>
                    <p id="successText" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant"></p>
                </div>

                <div class="flex flex-col gap-gutter-sm">
                    <a id="successServiceLink" href="#/services" class="w-full py-gutter-md rounded-md bg-primary text-on-primary text-center font-label text-label-lg">مشاهده کانفیگ و اتصال</a>
                    <a href="#/" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">بازگشت به خانه</a>
                </div>
            </section>

            <!-- 5. Payment Failed -->
            <section id="panel-failed" hidden class="st-panel bg-surface-container border border-error/50 rounded-xl p-gutter-xl flex flex-col gap-gutter-lg">
                <div class="flex flex-col items-center text-center gap-gutter-sm">
                    <div class="w-14 h-14 rounded-full bg-error-container text-on-error-container flex items-center justify-center">
                        <span class="material-symbols-outlined text-headline-lg">cancel</span>
                    </div>
                    <h2 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">پرداخت ناموفق بود</h2>
                    <p id="failedText" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">تراکنش تکمیل نشد. در صورت کسر وجه، مبلغ به صورت خودکار بازگشت داده می‌شود.</p>
                </div>

                <div class="flex flex-col gap-gutter-sm">
                    <button type="button" data-goto="confirm" class="w-full py-gutter-md rounded-md bg-primary text-on-primary font-label text-label-lg">تلاش مجدد</button>
                    <a href="#/guide" class="w-full py-gutter-sm rounded-md bg-surface-container-high text-on-surface text-center font-label text-label-md">ارتباط با پشتیبانی</a>
                </div>
            </section>

        </div>
    `;

    const tabs = Array.from(view.querySelectorAll('.st-tab'));
    const panels = Array.from(view.querySelectorAll('.st-panel'));
    const btn = view.querySelector('#confirmPurchaseAction');

    function refreshSelectionData() {
        selection = resolveStateSelection(params);
        const { product, duration, pkg } = selection;
        const price = Number(pkg.price) || 0;
        const shortfall = Math.max(0, price - balance);
        const needed = shortfall > 0 ? shortfall : price;
        const topupAmount = Math.max(10000, Math.ceil(needed / 1000) * 1000);

        view.querySelector('#confirmProduct').innerHTML = `<span class="inline-flex items-center gap-1 flex-wrap">${productTitleHtml(product.name, 'w-3.5 h-2.5')}</span>`;
        if (view.querySelector('#confirmProduct').textContent.trim() === '') view.querySelector('#confirmProduct').textContent = '—';
        view.querySelector('#confirmSpec').textContent = `${duration.label} • ${faNum(pkg.gb)} گیگابایت`;
        view.querySelector('#confirmAmount').textContent = `${faNum(price)} تومان`;
        view.querySelector('#insufficientText').textContent = `برای تکمیل این سفارش به ${faNum(needed)} تومان موجودی نیاز دارید.`;
        view.querySelector('#insufficientTopupLink').href = `#/recharge?amount=${topupAmount}`;
        view.querySelector('#successText').textContent = `سرویس ${plainTitle(product.name)} ${duration.label} (${faNum(pkg.gb)} گیگابایت) آماده اتصال است.`;
        view.querySelector('#failedText').textContent = failureMessage || 'تراکنش تکمیل نشد. در صورت کسر وجه، مبلغ به صورت خودکار بازگشت داده می‌شود.';
        if (purchasedService && purchasedService.username) {
            const link = view.querySelector('#successServiceLink');
            link.href = `#/services/${encodeURIComponent(purchasedService.username)}`;
        }
    }

    function showState(key) {
        activeState = key;
        tabs.forEach((t) => {
            const active = t.dataset.state === key;
            t.className = `st-tab py-2 px-1 rounded-sm font-label text-label-md ${active ? 'bg-primary text-on-primary' : 'text-on-surface'}`;
        });
        panels.forEach((p) => {
            p.hidden = p.id !== `panel-${key}`;
        });
    }

    refreshSelectionData();
    showState(activeState);

    tabs.forEach((t) => t.addEventListener('click', () => {
        hapticImpact('light');
        showState(t.dataset.state);
    }));

    view.querySelectorAll('[data-goto]').forEach((b) => {
        b.addEventListener('click', async () => {
            if (b.dataset.goto !== 'success') {
                showState(b.dataset.goto);
                return;
            }
            await runPurchase();
        });
    });

    async function runPurchase() {
        if (busy) return;
        const { product, pkg, duration } = selection;
        if (!product.panel?.id || !pkg.serviceId) {
            failureMessage = 'این بسته در کاتالوگ فعلی فروشگاه پیدا نشد. لطفاً بسته یا سرویس دیگری انتخاب کنید.';
            purchasedService = null;
            refreshSelectionData();
            showState('failed');
            hapticNotify('error');
            return;
        }
        if (Number(pkg.price) > balance) {
            refreshSelectionData();
            showState('insufficient');
            hapticNotify('warning');
            return;
        }

        busy = true;
        const oldLabel = btn.textContent;
        btn.disabled = true;
        btn.textContent = 'در حال ثبت سفارش…';
        try {
            const body = {
                country_id: product.panel.id,
                service_id: pkg.serviceId,
                operation_id: randomOperationId(),
            };
            const res = await call('purchase', { method: 'POST', body });
            const payload = purchasePayload(res);
            const data = (res && res.obj && res.obj.requires_payment) ? res.obj : (res?.requires_payment ? res : payload);

            if (data && data.requires_payment) {
                hapticImpact('medium');
                const amountDue = Math.max(1, Math.round(Number(data.amount_due) || 0));
                const qs = new URLSearchParams();
                qs.set('amount', String(amountDue));
                if (data.checkout_id) qs.set('checkout_id', String(data.checkout_id));
                if (data.username) qs.set('purchase_username', String(data.username));
                if (data.order_id) qs.set('order_id', String(data.order_id));
                window.location.hash = `#/recharge?${qs.toString()}`;
                return;
            }

            if (data && (data.success || data.service) && data.service) {
                purchasedService = data.service;
                failureMessage = '';
                hapticNotify('success');
                refreshSelectionData();
                showState('success');
                const nextBalance = Math.max(0, balance - Number(pkg.price || 0));
                balance = nextBalance;
                cacheBalance(balance);
                return;
            }

            failureMessage = 'پاسخ نامعتبر از سرور دریافت شد. لطفاً دوباره تلاش کنید.';
            hapticNotify('error');
            refreshSelectionData();
            showState('failed');
        } catch (err) {
            hapticNotify('error');
            const data = err?.data || {};
            const obj = data.obj && typeof data.obj === 'object' ? data.obj : {};
            if (data.requires_payment || obj.requires_payment) {
                const pay = data.requires_payment ? data : obj;
                const amountDue = Math.max(1, Math.round(Number(pay.amount_due) || 0));
                const qs = new URLSearchParams();
                qs.set('amount', String(amountDue));
                if (pay.checkout_id) qs.set('checkout_id', String(pay.checkout_id));
                if (pay.username) qs.set('purchase_username', String(pay.username));
                if (pay.order_id) qs.set('order_id', String(pay.order_id));
                window.location.hash = `#/recharge?${qs.toString()}`;
                return;
            }
            const msg = String(err?.message || 'خطا در ثبت سفارش');
            const isInsufficient = err?.status === 402 || /موجود|کافی|insufficient|Balance/i.test(msg);
            if (isInsufficient) {
                failureMessage = '';
                refreshSelectionData();
                showState('insufficient');
                return;
            }
            failureMessage = msg;
            refreshSelectionData();
            showState('failed');
        } finally {
            busy = false;
            btn.disabled = false;
            btn.textContent = oldLabel;
        }
    }
}
