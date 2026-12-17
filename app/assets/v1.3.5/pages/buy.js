import { call } from '../api.js?v=0.0.53';
import { escapeHtml, toast } from '../utils.js?v=0.0.52';
import { hapticImpact, hapticNotify } from '../telegram.js?v=0.0.52';
import { fmtFa } from '../v2/service-meta.js?v=1';
import { flagCodes, flagRow, productTitleHtml, plainTitle } from '../v2/flags.js?v=1';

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

function directBuyData(value) {
    if (!value || typeof value !== 'object') return null;
    if (value.requires_payment) return value;
    if (value.data && typeof value.data === 'object') {
        if (value.data.requires_payment) return value.data;
        if (value.data.obj && typeof value.data.obj === 'object' && value.data.obj.requires_payment) return value.data.obj;
    }
    if (value.obj && typeof value.obj === 'object' && value.obj.requires_payment) return value.obj;
    return null;
}

function goToDirectPayment(pay) {
    const amountDue = Math.max(1, Math.round(Number(pay?.amount_due) || 0));
    const qs = new URLSearchParams();
    qs.set('amount', String(amountDue));
    if (pay?.checkout_id) qs.set('checkout_id', String(pay.checkout_id));
    if (pay?.username) qs.set('purchase_username', String(pay.username));
    if (pay?.order_id) qs.set('order_id', String(pay.order_id));
    window.location.hash = `#/recharge?${qs.toString()}`;
}

function storeHeaderHtml(balance) {
    const balanceText = balance !== null && balance !== undefined ? `${faNum(balance)} تومان` : '—';
    return `
        <header class="sx-store-head">
            <div class="sx-store-title">
                <span class="sx-eyebrow"><span class="material-symbols-outlined" aria-hidden="true">storefront</span> SenXify Store</span>
                <h1>فروشگاه</h1>
                <p>پنل‌ها و بسته‌های فعال، با مشخصات و قیمت واقعی</p>
            </div>
            <a href="#/wallet" class="sx-wallet-pill" aria-label="موجودی کیف پول">
                <span class="material-symbols-outlined" aria-hidden="true">account_balance_wallet</span>
                <span id="storeBalance" class="tabular-nums">${escapeHtml(balanceText)}</span>
            </a>
        </header>
    `;
}

function storeLoadingHtml(balance) {
    return `
        <div class="sx-store">
            ${storeHeaderHtml(balance)}
            <section class="sx-card sx-loading-card">
                <span class="sx-spinner" aria-hidden="true"></span>
                <span>در حال دریافت پنل‌ها و محصولات فروشگاه…</span>
            </section>
        </div>
    `;
}

function storeErrorHtml(message) {
    return `
        <div class="sx-store">
            ${storeHeaderHtml(readCachedBalance())}
            <section class="sx-card sx-empty-card">
                <div class="sx-empty-icon"><span class="material-symbols-outlined">cloud_off</span></div>
                <h2>دریافت فروشگاه ممکن نشد</h2>
                <p>${escapeHtml(message || 'اتصال به سرور برقرار نشد. لطفاً دوباره تلاش کنید.')}</p>
                <button type="button" id="sxStoreRetry" class="sx-btn sx-btn-primary">تلاش مجدد</button>
            </section>
        </div>
    `;
}

function productRowHtml(panel, product) {
    const price = Number(product?.price) || 0;
    const specs = productSpecs(product);
    return `
        <a class="sx-product-row" href="#/buy/config?panel=${encodeURIComponent(String(panel.id))}&service=${encodeURIComponent(String(product.id))}">
            <div class="sx-product-main">
                <div class="sx-product-name">${productTitleHtml(product.name || 'بسته اشتراک', 'w-3.5 h-2.5')}</div>
                <div class="sx-product-meta">
                    ${specs.map((spec) => `<span>${escapeHtml(spec)}</span>`).join('')}
                </div>
            </div>
            <div class="sx-product-price">
                <span>${faNum(price)}</span>
                <small>تومان</small>
            </div>
            <span class="sx-product-arrow material-symbols-outlined" aria-hidden="true">chevron_left</span>
        </a>
    `;
}

function panelCardHtml(group) {
    const { panel, products } = group;
    const flags = panelFlagCodes(panel, products);
    return `
        <section class="sx-panel-card" data-panel-id="${escapeHtml(String(panel.id))}">
            <header class="sx-panel-head">
                <div class="sx-panel-icon"><span class="material-symbols-outlined" aria-hidden="true">public</span></div>
                <div class="sx-panel-copy">
                    <h2>${escapeHtml(panelTitle(panel))}</h2>
                    <div class="sx-panel-sub">
                        ${flags.length ? flagRow(flags, 'w-4 h-3') : ''}
                        <span>${faNum(products.length)} بسته فعال</span>
                    </div>
                </div>
                <span class="sx-panel-badge">فعال</span>
            </header>
            <div class="sx-product-list">
                ${products.map((product) => productRowHtml(panel, product)).join('')}
            </div>
        </section>
    `;
}

export async function buy(view) {
    view.innerHTML = storeLoadingHtml(readCachedBalance());
    let groups;
    let balance;
    try {
        [groups, balance] = await Promise.all([loadStore(), fetchBalance()]);
    } catch (err) {
        if (!view.isConnected) return;
        view.innerHTML = storeErrorHtml(String(err?.message || ''));
        view.querySelector('#sxStoreRetry')?.addEventListener('click', () => buy(view));
        return;
    }
    if (!view.isConnected) return;

    if (!groups.length) {
        view.innerHTML = `
            <div class="sx-store">
                ${storeHeaderHtml(balance)}
                <section class="sx-card sx-empty-card">
                    <div class="sx-empty-icon"><span class="material-symbols-outlined">inventory_2</span></div>
                    <h2>هنوز محصولی برای فروش ثبت نشده است</h2>
                    <p>در حال حاضر هیچ پنل فعالی با محصول قابل خرید وجود ندارد. پس از افزودن پنل و محصول در تنظیمات ربات، محصولات به‌صورت خودکار همین‌جا نمایش داده می‌شوند.</p>
                    <div class="sx-empty-actions">
                        <a href="#/wallet" class="sx-btn sx-btn-primary">کیف پول</a>
                        <a href="#/guide" class="sx-btn sx-btn-secondary">راهنما</a>
                    </div>
                </section>
            </div>
        `;
        return;
    }

    view.innerHTML = `
        <div class="sx-store">
            ${storeHeaderHtml(balance)}
            <main class="sx-panel-grid" aria-label="پنل‌ها و محصولات فروشگاه">
                ${groups.map((group) => panelCardHtml(group)).join('')}
            </main>
        </div>
    `;
}

function successHtml(service, product, panel) {
    const username = String(service?.username || '');
    const serviceLink = username ? `#/services/${encodeURIComponent(username)}` : '#/services';
    return `
        <div class="sx-store">
            <header class="sx-config-head">
                <a href="#/buy" class="sx-icon-btn" aria-label="بازگشت به فروشگاه">
                    <span class="material-symbols-outlined" aria-hidden="true">chevron_right</span>
                </a>
                <div class="sx-config-title">
                    <span class="sx-eyebrow">SenXify Store</span>
                    <h1>سفارش تکمیل شد</h1>
                </div>
            </header>
            <section class="sx-card sx-success-card">
                <div class="sx-success-icon"><span class="material-symbols-outlined" aria-hidden="true">check_circle</span></div>
                <h2>اشتراک با موفقیت فعال شد</h2>
                <p>${escapeHtml(plainTitle(product?.name) || 'بسته انتخابی')} روی پنل ${escapeHtml(panelTitle(panel))} آماده اتصال است.</p>
                ${username ? `<div class="sx-success-user">نام کاربری سرویس: <code dir="ltr">${escapeHtml(username)}</code></div>` : ''}
                <div class="sx-success-actions">
                    <a href="${serviceLink}" class="sx-btn sx-btn-primary sx-btn-block">مشاهده سرویس و اتصال</a>
                    <a href="#/buy" class="sx-btn sx-btn-secondary sx-btn-block">خرید اشتراک دیگر</a>
                    <a href="#/services" class="sx-btn sx-btn-ghost sx-btn-block">سرویس‌های من</a>
                </div>
            </section>
        </div>
    `;
}

function configLoadingHtml(balance) {
    return `
        <div class="sx-store">
            <header class="sx-config-head">
                <a href="#/buy" class="sx-icon-btn" aria-label="بازگشت به فروشگاه">
                    <span class="material-symbols-outlined" aria-hidden="true">chevron_right</span>
                </a>
                <div class="sx-config-title">
                    <span class="sx-eyebrow">SenXify Store</span>
                    <h1>تکمیل خرید</h1>
                </div>
                <a href="#/wallet" class="sx-wallet-pill" aria-label="موجودی کیف پول">
                    <span class="material-symbols-outlined" aria-hidden="true">account_balance_wallet</span>
                    <span class="tabular-nums">${escapeHtml(balance !== null && balance !== undefined ? `${faNum(balance)} تومان` : '—')}</span>
                </a>
            </header>
            <section class="sx-card sx-loading-card">
                <span class="sx-spinner" aria-hidden="true"></span>
                <span>در حال بارگذاری اطلاعات فروشگاه…</span>
            </section>
        </div>
    `;
}

export async function storeConfig(view) {
    view.innerHTML = configLoadingHtml(readCachedBalance());
    let groups;
    let balance;
    try {
        [groups, balance] = await Promise.all([loadStore(), fetchBalance()]);
    } catch (err) {
        if (!view.isConnected) return;
        view.innerHTML = storeErrorHtml(String(err?.message || ''));
        view.querySelector('#sxStoreRetry')?.addEventListener('click', () => storeConfig(view));
        return;
    }
    if (!view.isConnected) return;
    if (!groups.length) {
        view.innerHTML = `
            <div class="sx-store">
                ${storeHeaderHtml(balance)}
                <section class="sx-card sx-empty-card">
                    <div class="sx-empty-icon"><span class="material-symbols-outlined">inventory_2</span></div>
                    <h2>محصولی برای خرید وجود ندارد</h2>
                    <p>پنل‌ها و محصولات فعال از تنظیمات ربات خوانده می‌شوند. در حال حاضر محصول قابل خریدی ثبت نشده است.</p>
                    <a href="#/buy" class="sx-btn sx-btn-secondary">بازگشت به فروشگاه</a>
                </section>
            </div>
        `;
        return;
    }

    const params = parseHashParams();
    const initial = resolveSelection(groups, params);
    let panel = initial.panel;
    let product = initial.product;
    let products = initial.products;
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

    function finalPrice() {
        return discountActive() ? Number(discount.finalPrice) : Number(product.price) || 0;
    }

    function draw() {
        const activeDiscount = discountActive() ? discount : null;
        const price = Number(product.price) || 0;
        const payable = activeDiscount ? Number(activeDiscount.finalPrice) : price;
        const discountAmount = activeDiscount ? Math.max(0, price - payable) : 0;
        const shortfall = Math.max(0, payable - balanceValue);
        const canBuy = !!product && !!panel;

        view.innerHTML = `
            <div class="sx-store sx-config">
                <header class="sx-config-head">
                    <a href="#/buy" class="sx-icon-btn" aria-label="بازگشت به فروشگاه">
                        <span class="material-symbols-outlined" aria-hidden="true">chevron_right</span>
                    </a>
                    <div class="sx-config-title">
                        <span class="sx-eyebrow">SenXify Store</span>
                        <h1>تکمیل خرید</h1>
                    </div>
                    <a href="#/wallet" class="sx-wallet-pill" aria-label="موجودی کیف پول">
                        <span class="material-symbols-outlined" aria-hidden="true">account_balance_wallet</span>
                        <span class="tabular-nums">${faNum(balanceValue)} تومان</span>
                    </a>
                </header>

                <section class="sx-card">
                    <div class="sx-section-head">
                        <h2>۱. انتخاب پنل</h2>
                        <span>${faNum(groups.length)} پنل فعال</span>
                    </div>
                    <div class="sx-choice-grid">
                        ${groups.map((group) => {
                            const selected = String(group.panel.id) === String(panel.id);
                            const flags = panelFlagCodes(group.panel, group.products);
                            return `
                                <button type="button" class="sx-choice ${selected ? 'is-active' : ''}" data-panel-choice="${escapeHtml(String(group.panel.id))}" aria-pressed="${selected}">
                                    <span class="sx-choice-title">
                                        ${escapeHtml(panelTitle(group.panel))}
                                        ${flags.length ? flagRow(flags, 'w-3.5 h-2.5') : ''}
                                    </span>
                                    <span class="sx-choice-meta">${faNum(group.products.length)} بسته</span>
                                </button>
                            `;
                        }).join('')}
                    </div>
                </section>

                <section class="sx-card">
                    <div class="sx-section-head">
                        <h2>۲. انتخاب بسته</h2>
                        <span>${faNum(products.length)} محصول</span>
                    </div>
                    <div class="sx-choice-grid">
                        ${products.map((item) => {
                            const selected = String(item.id) === String(product.id);
                            const specs = productSpecs(item);
                            return `
                                <button type="button" class="sx-choice ${selected ? 'is-active' : ''}" data-service-choice="${escapeHtml(String(item.id))}" aria-pressed="${selected}">
                                    <span class="sx-choice-title">${productTitleHtml(item.name || 'بسته اشتراک', 'w-3.5 h-2.5')}</span>
                                    <span class="sx-choice-meta">${escapeHtml(specs.join(' • ') || 'بسته اشتراک')}</span>
                                    <span class="sx-choice-price">${faNum(item.price)} تومان</span>
                                </button>
                            `;
                        }).join('')}
                    </div>
                    ${product.description ? `<p class="sx-product-desc">${escapeHtml(String(product.description))}</p>` : ''}
                </section>

                ${panel.is_username ? `
                <section class="sx-card">
                    <div class="sx-section-head">
                        <h2>نام کاربری دلخواه</h2>
                        <span>${panel.is_username_required ? 'الزامی' : 'اختیاری'}</span>
                    </div>
                    <label class="sx-field-label" for="sxUsernameInput">
                        ${panel.is_username_required ? 'برای این پنل باید نام کاربری دلخواه وارد کنید.' : 'در صورت تمایل نام کاربری دلخواه وارد کنید؛ در غیر این صورت خودکار ساخته می‌شود.'}
                    </label>
                    <input id="sxUsernameInput" class="sx-input" type="text" dir="ltr" autocomplete="off" autocapitalize="off" spellcheck="false" maxlength="40" placeholder="مثلاً my_service_1" value="${escapeHtml(customUsername)}">
                </section>` : ''}

                <section class="sx-card">
                    <div class="sx-section-head">
                        <h2>کد تخفیف</h2>
                        <span>اختیاری</span>
                    </div>
                    <div class="sx-input-row">
                        <input id="sxDiscountInput" class="sx-input" type="text" dir="ltr" autocomplete="off" autocapitalize="characters" spellcheck="false" placeholder="کد تخفیف را وارد کنید" value="${escapeHtml(discountInput)}">
                        <button type="button" id="sxDiscountBtn" class="sx-btn sx-btn-secondary" ${discountBusy ? 'disabled' : ''}>${discountBusy ? 'در حال بررسی…' : (activeDiscount ? 'تغییر کد' : 'اعمال کد')}</button>
                    </div>
                    ${activeDiscount ? `
                        <div class="sx-alert sx-alert-success">
                            کد <strong>${escapeHtml(activeDiscount.label || activeDiscount.code)}</strong> اعمال شد؛ مبلغ نهایی ${faNum(payable)} تومان.
                        </div>` : (discountError ? `
                        <div class="sx-alert sx-alert-error">${escapeHtml(discountError)}</div>` : '')}
                </section>

                <section class="sx-card sx-summary">
                    <h2>خلاصه سفارش</h2>
                    <div class="sx-summary-row">
                        <span>پنل</span>
                        <strong>${escapeHtml(panelTitle(panel))}</strong>
                    </div>
                    <div class="sx-summary-row">
                        <span>بسته</span>
                        <strong>${escapeHtml(plainTitle(product.name) || 'بسته اشتراک')}</strong>
                    </div>
                    <div class="sx-summary-row">
                        <span>مشخصات</span>
                        <strong>${escapeHtml(specText(product))}</strong>
                    </div>
                    <div class="sx-summary-row">
                        <span>قیمت بسته</span>
                        <strong class="tabular-nums">${faNum(price)} تومان</strong>
                    </div>
                    ${activeDiscount ? `
                    <div class="sx-summary-row sx-summary-discount">
                        <span>تخفیف (${escapeHtml(activeDiscount.label || activeDiscount.code)})</span>
                        <strong class="tabular-nums">− ${faNum(discountAmount)} تومان</strong>
                    </div>` : ''}
                    <div class="sx-summary-row sx-summary-total">
                        <span>مبلغ قابل پرداخت</span>
                        <strong class="tabular-nums">${faNum(payable)} تومان</strong>
                    </div>
                    <div class="sx-summary-row sx-summary-balance">
                        <span>موجودی کیف پول</span>
                        <strong class="tabular-nums">${faNum(balanceValue)} تومان</strong>
                    </div>
                    ${shortfall > 0 ? `
                    <div class="sx-alert sx-alert-warning">
                        <span>موجودی کیف پول ${faNum(shortfall)} تومان کمتر از مبلغ این سفارش است. اگر پرداخت مستقیم برای این پنل فعال باشد، مبلغ کسری در صفحه پرداخت دریافت می‌شود.</span>
                        <a href="#/wallet" class="sx-alert-link">افزایش موجودی</a>
                    </div>` : ''}
                    ${errorMessage ? `<div class="sx-alert sx-alert-error" role="alert">${escapeHtml(errorMessage)}</div>` : ''}
                    <button type="button" id="sxPurchaseBtn" class="sx-btn sx-btn-primary sx-btn-block" ${busy || !canBuy ? 'disabled' : ''}>
                        ${busy ? 'در حال ثبت سفارش…' : `پرداخت و خرید • ${faNum(payable)} تومان`}
                    </button>
                </section>
            </div>
        `;

        view.querySelectorAll('[data-panel-choice]').forEach((btn) => {
            btn.addEventListener('click', () => {
                const id = btn.getAttribute('data-panel-choice');
                const next = groups.find((g) => String(g.panel.id) === id);
                if (!next || String(next.panel.id) === String(panel.id)) return;
                hapticImpact('light');
                panel = next.panel;
                products = next.products;
                product = products[0];
                resetSelectionState();
                syncUrl();
                draw();
            });
        });

        view.querySelectorAll('[data-service-choice]').forEach((btn) => {
            btn.addEventListener('click', () => {
                const id = btn.getAttribute('data-service-choice');
                const next = products.find((p) => String(p.id) === id);
                if (!next || String(next.id) === String(product.id)) return;
                hapticImpact('light');
                product = next;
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
                    const res = await call('discount_validate', {
                        method: 'POST',
                        body: {
                            code,
                            context: 'buy',
                            product_code: targetProductId,
                            code_panel: targetPanelId,
                            base_price: Number(product.price) || 0,
                        },
                    });
                    if (!view.isConnected) return;
                    const obj = res?.obj || {};
                    const validatedPrice = Number(obj.final_price);
                    if (!Number.isFinite(validatedPrice) || validatedPrice < 0) {
                        throw new Error(String(res?.msg || 'کد تخفیف نامعتبر است.'));
                    }
                    discount = {
                        code: String(obj.code || code),
                        label: String(obj.label || obj.code || code),
                        finalPrice: validatedPrice,
                        message: String(obj.message || ''),
                        panelId: targetPanelId,
                        productId: targetProductId,
                    };
                    discountInput = String(obj.code || code);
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
        if (purchaseBtn) {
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
            const res = await call('discount_validate', {
                method: 'POST',
                body: {
                    code,
                    context: 'buy',
                    product_code: String(product.id),
                    code_panel: String(panel.id),
                    base_price: Number(product.price) || 0,
                },
            });
            const obj = res?.obj || {};
            const validatedPrice = Number(obj.final_price);
            if (!Number.isFinite(validatedPrice) || validatedPrice < 0) {
                throw new Error(String(res?.msg || 'کد تخفیف نامعتبر است.'));
            }
            discount = {
                code: String(obj.code || code),
                label: String(obj.label || obj.code || code),
                finalPrice: validatedPrice,
                message: String(obj.message || ''),
                panelId: String(panel.id),
                productId: String(product.id),
            };
            discountInput = String(obj.code || code);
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
        const btn = view.querySelector('#sxPurchaseBtn');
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
        if (btn) {
            btn.disabled = true;
            btn.textContent = 'در حال ثبت سفارش…';
        }

        try {
            const discountOk = await ensureDiscount();
            if (!discountOk) {
                busy = false;
                operationId = randomOperationId();
                if (view.isConnected) draw();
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

            if (data.requires_payment) {
                hapticImpact('medium');
                goToDirectPayment(data);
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
            const pay = directBuyData(err?.data) || directBuyData(err);
            if (pay) {
                hapticImpact('medium');
                goToDirectPayment(pay);
                return;
            }
            busy = false;
            operationId = randomOperationId();
            const msg = String(err?.message || 'خطا در ثبت سفارش');
            if (err?.status === 402 || /موجود|کافی|insufficient|Balance/i.test(msg)) {
                errorMessage = `${msg} — می‌توانید موجودی کیف پول را افزایش دهید یا بسته دیگری انتخاب کنید.`;
            } else {
                errorMessage = msg;
            }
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
