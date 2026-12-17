/**
 * Local design preview fixtures. Loaded only by dev-preview.php from loopback.
 * Fake Telegram identity + browser-side API answers. No backend calls are made.
 */
(function () {
    'use strict';

    var now = Math.floor(Date.now() / 1000);
    var user = {
        id: 999000001,
        first_name: 'یوسف',
        last_name: '',
        username: 'devuser',
        language_code: 'fa'
    };
    var initData = 'user=' + encodeURIComponent(JSON.stringify(user)) +
        '&auth_date=' + now + '&hash=fxdevpreview';

    // --- Telegram identity -------------------------------------------------
    function noop() {}
    var haptic = {
        impactOccurred: noop,
        notificationOccurred: noop,
        selectionChanged: noop
    };
    var webApp = (window.Telegram && window.Telegram.WebApp) || {};
    try {
        webApp.initData = initData;
        webApp.initDataUnsafe = { user: user };
        webApp.version = '8.0';
        webApp.platform = 'android';
        webApp.colorScheme = 'dark';
        webApp.isExpanded = true;
        webApp.viewportHeight = 844;
        webApp.viewportStableHeight = 844;
        webApp.ready = webApp.ready || noop;
        webApp.expand = webApp.expand || noop;
        webApp.close = webApp.close || noop;
        webApp.setHeaderColor = webApp.setHeaderColor || noop;
        webApp.setBackgroundColor = webApp.setBackgroundColor || noop;
        webApp.disableVerticalSwipes = webApp.disableVerticalSwipes || noop;
        webApp.onEvent = webApp.onEvent || noop;
        webApp.offEvent = webApp.offEvent || noop;
        webApp.isVersionAtLeast = webApp.isVersionAtLeast || function () { return true; };
        webApp.HapticFeedback = webApp.HapticFeedback || haptic;
        webApp.BackButton = webApp.BackButton || { show: noop, hide: noop, onClick: noop, offClick: noop };
        webApp.MainButton = webApp.MainButton || {
            setText: noop, show: noop, hide: noop, onClick: noop, offClick: noop, setParams: noop
        };
    } catch (e) {}
    window.Telegram = window.Telegram || {};
    window.Telegram.WebApp = webApp;

    try {
        localStorage.setItem('faoxima.initData', initData);
        localStorage.setItem('faoxima.initDataUnsafe', JSON.stringify({ user: user }));
    } catch (e) {}

    window.addEventListener('pagehide', function () {
        try {
            if (localStorage.getItem('faoxima.initData') === initData) {
                localStorage.removeItem('faoxima.initData');
                localStorage.removeItem('faoxima.initDataUnsafe');
            }
        } catch (e) {}
    });

    // --- Fixtures ----------------------------------------------------------
    var GB = 1024 * 1024 * 1024;

    function invoice(id, username, name, status, days, expireIn, totalGb, usedGb, daysLen, panelCode) {
        return {
            id: id,
            username: username,
            name_product: name,
            source_panel_code: panelCode || '',
            Status: status,
            status: status,
            Service_time: daysLen,
            time_sell: now - days * 86400,
            Volume: totalGb,
            user_info: {
                expire: expireIn,
                data_limit: Math.round(totalGb * GB),
                used_traffic: Math.round(usedGb * GB)
            }
        };
    }

    var invoices = [
        invoice(91001, 'fx-demo-01', 'آلمان 🇩🇪 35 گیگ 1 ماهه', 'active', 8, now + 22 * 86400, 35, 12.4, 30, 'de'),
        invoice(91002, 'fx-demo-02', 'هلند 🇳🇱 50 گیگ 1 ماهه', 'sendedwarn', 27, now + 3 * 86400, 50, 46.8, 30, 'nl'),
        invoice(91003, 'fx-demo-03', 'فرانسه 🇫🇷 10 گیگ 1 ماهه', 'end_of_time', 33, now - 3 * 86400, 10, 9.9, 30, 'fr')
    ];

    var transactions = [
        { id: 501, direction: 'credit', amount: 200000, balance_after: 2450000, category: 'topup_card', category_label: 'شارژ کارت به کارت', description: null, order_id: 'FX20261215001', created_at: '2026-12-15 10:24:11' },
        { id: 500, direction: 'debit', amount: 133000, balance_after: 2250000, category: 'purchase', category_label: 'خرید سرویس', description: 'آلمان 🇩🇪 35 گیگ 1 ماهه', order_id: 'FX20261214002', created_at: '2026-12-14 18:02:45' },
        { id: 499, direction: 'credit', amount: 50000, balance_after: 2383000, category: 'refund', category_label: 'بازگشت وجه', description: 'لغو سفارش', order_id: 'FX20261213003', created_at: '2026-12-13 09:11:30' },
        { id: 498, direction: 'credit', amount: 100000, balance_after: 2333000, category: 'affiliate_commission', category_label: 'پورسانت زیرمجموعه', description: null, order_id: null, created_at: '2026-12-12 21:40:02' }
    ];

    var service = {
        status: 'active',
        username: 'fx-demo-01',
        display_username: 'fx-demo-01',
        product_name: 'آلمان 🇩🇪 35 گیگ 1 ماهه',
        panel_code: 'de',
        is_stock: false,
        volume_value: 35,
        total_traffic_gb: 35,
        used_traffic_gb: 12.4,
        remaining_traffic_gb: 37.6,
        expiration_time: '2027-01-07',
        has_queued_renewal: false,
        subscription_url: 'https://sub.example.com/fx-demo-01',
        service_output: [{
            type: 'config',
            value: 'vless://demo-uuid@edge.example.com:443?security=reality&sni=example.com#fx-demo-01'
        }]
    };

    var FIXTURES = {
        user_info: {
            codeInvitation: 'FX-DEV01',
            balance: 2450000,
            phone: '0912*****45',
            count_order: 3,
            count_payment: 5,
            group_type: 'عادی',
            time_join: '1403/01/15',
            affiliatescount: 4,
            is_admin: false
        },
        invoices: { items: invoices, total: invoices.length, total_pages: 1, page: 1, limit: 10 },
        transactions: { items: transactions, total: transactions.length, total_pages: 1, days: 365, page: 1, limit: 50 },
        pending_payments: { pending: [] },
        countries: [
            { id: 'de', name: 'آلمان 🇩🇪', is_custom: false, is_username: true, is_username_required: false, is_username_random: false, is_note: false },
            { id: 'nl', name: 'هلند 🇳🇱', is_custom: false, is_username: false, is_username_required: false, is_username_random: false, is_note: false },
            { id: 'fr', name: 'فرانسه 🇫🇷', is_custom: false, is_username: true, is_username_required: false, is_username_random: false, is_note: false }
        ],
        services: [
            { id: 'de-35-30', name: '35 گیگ 1 ماهه', description: 'پهنای باند پرسرعت آلمان', price: 150000, base_price: 150000, traffic_gb: 35, time_days: 30, country_id: 'de', ip_limit: 1, fx_enabled: false, fx_quote: '' },
            { id: 'de-50-30', name: '50 گیگ 1 ماهه', description: 'مناسب مصرف روزمره', price: 220000, base_price: 220000, traffic_gb: 50, time_days: 30, country_id: 'de', ip_limit: 2, fx_enabled: false, fx_quote: '' },
            { id: 'de-35-60', name: '35 گیگ 2 ماهه', description: 'بسته اقتصادی دو ماهه', price: 270000, base_price: 270000, traffic_gb: 35, time_days: 60, country_id: 'de', ip_limit: 1, fx_enabled: false, fx_quote: '' },
            { id: 'nl-20-30', name: '20 گیگ 1 ماهه', description: 'بسته سبک هلند', price: 90000, base_price: 90000, traffic_gb: 20, time_days: 30, country_id: 'nl', ip_limit: 1, fx_enabled: false, fx_quote: '' },
            { id: 'nl-50-30', name: '50 گیگ 1 ماهه', description: 'بسته پرطرفدار هلند', price: 210000, base_price: 210000, traffic_gb: 50, time_days: 30, country_id: 'nl', ip_limit: 2, fx_enabled: false, fx_quote: '' },
            { id: 'fr-10-30', name: '10 گیگ 1 ماهه', description: 'بسته سبک فرانسه', price: 45000, base_price: 45000, traffic_gb: 10, time_days: 30, country_id: 'fr', ip_limit: 1, fx_enabled: false, fx_quote: '' },
            { id: 'fr-35-90', name: '35 گیگ 3 ماهه', description: 'بسته سه ماهه فرانسه', price: 380000, base_price: 380000, traffic_gb: 35, time_days: 90, country_id: 'fr', ip_limit: 2, fx_enabled: false, fx_quote: '' }
        ],
        service: service,
        service_configs: {
            username: 'fx-demo-01',
            configs: ['vless://demo-uuid@edge.example.com:443?security=reality&sni=example.com#fx-demo-01'],
            downloads: {},
            subscription_url: 'https://sub.example.com/fx-demo-01',
            count: 1,
            client_type: 'links',
            requested_client_type: 'links'
        },
        payment_methods: {
            methods: [
                { id: 'carttocart', label: '💳 کارت‌به‌کارت', icon: '💳', kind: 'form' },
                { id: 'tonpay', label: 'TonPay', icon: 'tron', kind: 'url', url: 'https://t.me/tonpay_demo' }
            ],
            limits: { min: 10000, max: 50000000 },
            randomWallet: { enabled: false, amounts: [] },
            balance: 2450000,
            currency: 'تومان'
        },
        payment_init: {
            kind: 'carttocart',
            order_id: 'FX20261216009',
            amount: 200000,
            card_number: '6037-9982-5454-1187',
            card_number_last4: '1187',
            name_card: 'س.م پورکاوس'
        },
        payment_status: { payment_status: 'pending', method: 'carttocart', amount: 200000 },
        config_dl_token: { dl_token: 'devtoken', ttl: 300 },
        brand_info: { accent: 'night', mark: 'M', title: '', logo_url: '', logo_state: 'default' }
    };

    // Successful local stand-ins for actions that open a new screen.
    var MUTATIONS = {
        payment_init: FIXTURES.payment_init,
        purchase: { success: true, service: service },
        payment_receipt: {}
    };

    // --- API interception --------------------------------------------------
    var realFetch = typeof window.fetch === 'function' ? window.fetch.bind(window) : null;

    function reply(payload) {
        return Promise.resolve(new Response(JSON.stringify(payload), {
            status: 200,
            headers: { 'Content-Type': 'application/json; charset=utf-8' }
        }));
    }

    function ok(obj) {
        return { status: true, msg: '', obj: obj };
    }

    function fail() {
        return { status: false, msg: 'حالت پیش‌نمایش محلی: این عملیات به سرور ارسال نشد.' };
    }

    window.fetch = function (input, init) {
        var raw = typeof input === 'string' ? input : ((input && input.url) || '');
        if (raw.indexOf('/api/') === -1) {
            return realFetch ? realFetch(input, init) : Promise.reject(new TypeError('fetch unavailable'));
        }

        var url;
        try {
            url = new URL(raw, location.origin);
        } catch (e) {
            return realFetch ? realFetch(input, init) : Promise.reject(e);
        }
        var path = url.pathname;
        var method = String((init && init.method) || (input && input.method) || 'GET').toUpperCase();

        if (path.indexOf('/verify.php') !== -1) {
            return reply({ status: true, token: 'fxdevtoken', msg: '' });
        }
        if (path.indexOf('/clientlog.php') !== -1) {
            return reply({ status: true });
        }
        if (path.indexOf('/miniapp.php') !== -1) {
            var action = url.searchParams.get('actions') || '';
            var body = {};
            if (method !== 'GET') {
                try { body = JSON.parse(String((init && init.body) || '{}')) || {}; } catch (e) { body = {}; }
            }
            if (action === 'services') {
                var countryId = url.searchParams.get('country_id') || '';
                var filtered = FIXTURES.services.filter(function (item) {
                    return !countryId || String(item.country_id) === String(countryId);
                });
                return reply(ok(filtered));
            }
            if (method !== 'GET' && action === 'discount_validate') {
                var code = String(body.code || '').trim().toUpperCase();
                var basePrice = Number(body.base_price || 0);
                if (code === 'SENX10') {
                    return reply(ok({
                        code: code,
                        label: code,
                        final_price: Math.max(0, Math.round(basePrice * 0.9)),
                        message: 'کد تخفیف ۱۰٪ اعمال شد'
                    }));
                }
                return reply({ status: false, msg: 'کد تخفیف نامعتبر است.' });
            }
            if (method !== 'GET' && action === 'purchase') {
                var chosen = FIXTURES.services.filter(function (item) {
                    return String(item.id) === String(body.service_id || '');
                })[0];
                var panel = FIXTURES.countries.filter(function (item) {
                    return String(item.id) === String(body.country_id || '');
                })[0];
                var bought = Object.assign({}, service, {
                    product_name: chosen ? chosen.name : service.product_name,
                    panel_code: panel ? panel.id : service.panel_code
                });
                return reply(ok({ success: true, service: bought }));
            }
            if (method !== 'GET' && Object.prototype.hasOwnProperty.call(MUTATIONS, action)) {
                return reply(ok(MUTATIONS[action]));
            }
            if (Object.prototype.hasOwnProperty.call(FIXTURES, action)) {
                return reply(ok(FIXTURES[action]));
            }
            if (method !== 'GET') return reply(fail());
            return reply(ok({}));
        }
        return realFetch ? realFetch(input, init) : Promise.reject(new TypeError('fetch unavailable'));
    };

    try {
        console.info('[SenXify] local design preview: fake Telegram user + fixture API data');
    } catch (e) {}
})();
