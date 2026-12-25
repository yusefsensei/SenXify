/**
 * Local design preview fixtures. Loaded only by dev-preview.php from loopback.
 * Fake Telegram identity + browser-side API answers for non-Store screens.
 * Store actions (countries, services, discount_validate, purchase) always go
 * to the real API when dev-preview.php provides signed init data.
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
    var devPreview = window.__SENXIFY_DEV_PREVIEW__ || null;
    if (devPreview && devPreview.initData) {
        if (devPreview.user) user = devPreview.user;
    }
    var initData = (devPreview && devPreview.initData) ? String(devPreview.initData)
        : 'user=' + encodeURIComponent(JSON.stringify(user)) +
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
        localStorage.setItem('senxify.initData', initData);
        localStorage.setItem('senxify.initDataUnsafe', JSON.stringify({ user: user }));
    } catch (e) {}

    window.addEventListener('pagehide', function () {
        try {
            if (localStorage.getItem('senxify.initData') === initData) {
                localStorage.removeItem('senxify.initData');
                localStorage.removeItem('senxify.initDataUnsafe');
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
        invoice(91001, 'sx-demo-01', 'آلمان 🇩🇪 35 گیگ 1 ماهه', 'active', 8, now + 22 * 86400, 35, 12.4, 30, 'de'),
        invoice(91002, 'sx-demo-02', 'هلند 🇳🇱 50 گیگ 1 ماهه', 'sendedwarn', 27, now + 3 * 86400, 50, 46.8, 30, 'nl'),
        invoice(91003, 'sx-demo-03', 'فرانسه 🇫🇷 10 گیگ 1 ماهه', 'end_of_time', 33, now - 3 * 86400, 10, 9.9, 30, 'fr')
    ];

    var transactions = [
        { id: 501, direction: 'credit', amount: 200000, balance_after: 2450000, category: 'topup_card', category_label: 'شارژ کارت به کارت', description: null, order_id: 'SX20261215001', created_at: '2026-12-15 10:24:11' },
        { id: 500, direction: 'debit', amount: 133000, balance_after: 2250000, category: 'purchase', category_label: 'خرید سرویس', description: 'آلمان 🇩🇪 35 گیگ 1 ماهه', order_id: 'SX20261214002', created_at: '2026-12-14 18:02:45' },
        { id: 499, direction: 'credit', amount: 50000, balance_after: 2383000, category: 'refund', category_label: 'بازگشت وجه', description: 'لغو سفارش', order_id: 'SX20261213003', created_at: '2026-12-13 09:11:30' },
        { id: 498, direction: 'credit', amount: 100000, balance_after: 2333000, category: 'affiliate_commission', category_label: 'پورسانت زیرمجموعه', description: null, order_id: null, created_at: '2026-12-12 21:40:02' }
    ];

    var service = {
        status: 'active',
        username: 'sx-demo-01',
        display_username: 'sx-demo-01',
        product_name: 'آلمان 🇩🇪 35 گیگ 1 ماهه',
        panel_code: 'de',
        is_stock: false,
        volume_value: 35,
        total_traffic_gb: 35,
        used_traffic_gb: 12.4,
        remaining_traffic_gb: 22.6,
        expiration_time: '2027-01-07',
        has_queued_renewal: false,
        subscription_url: 'https://sub.example.com/sx-demo-01',
        service_output: [{
            type: 'config',
            value: 'vless://demo-uuid@edge.example.com:443?security=reality&sni=example.com#sx-demo-01'
        }]
    };

    var FIXTURES = {
        user_info: {
            codeInvitation: 'SX-DEV01',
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
        service: service,
        service_configs: {
            username: 'sx-demo-01',
            configs: ['vless://demo-uuid@edge.example.com:443?security=reality&sni=example.com#sx-demo-01'],
            downloads: {},
            subscription_url: 'https://sub.example.com/sx-demo-01',
            count: 1,
            client_type: 'links',
            requested_client_type: 'links'
        },
        payment_methods: {
            methods: [
                { id: 'carttocart', label: '💳 کارت‌به‌کارت', icon: '💳', kind: 'form' },
                { id: 'tonpay', label: 'TonPay', icon: 'tron', kind: 'url', url: 'https://t.me/tonpay_demo' }
            ],
            limits: { min: 1000, max: 1000000 },
            randomWallet: { enabled: false, amounts: [] },
            balance: 2450000,
            currency: 'تومان'
        },
        payment_init: {
            kind: 'carttocart',
            order_id: 'SX20261216009',
            amount: 200000,
            card_number: '6037-9982-5454-1187',
            card_number_last4: '1187',
            name_card: 'س.م پورکاوس'
        },
        payment_status: { payment_status: 'pending', method: 'carttocart', amount: 200000 },
        config_dl_token: { dl_token: 'devtoken', ttl: 300 },
        brand_info: {
            accent: 'night',
            mark: 'S',
            title: 'SenXify',
            logo_url: '',
            logo_state: 'default',
            channel_name: String((window.__APP_CONFIG__ && window.__APP_CONFIG__.brand && window.__APP_CONFIG__.brand.channel_name) || ''),
            channel_link: String((window.__APP_CONFIG__ && window.__APP_CONFIG__.brand && window.__APP_CONFIG__.brand.channel_link) || '')
        }
    };

    // Successful local stand-ins for actions that open a new screen.
    var MUTATIONS = {
        payment_init: FIXTURES.payment_init,
        payment_receipt: {}
    };

    var STORE_ACTIONS = ['countries', 'services', 'discount_validate', 'purchase'];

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
            if (devPreview && devPreview.initData && realFetch) {
                return realFetch(input, init);
            }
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
            if (STORE_ACTIONS.indexOf(action) !== -1) {
                if (devPreview && devPreview.initData && realFetch) {
                    return realFetch(input, init);
                }
                return reply({
                    status: false,
                    msg: 'پیش‌نمایش محلی به پایگاه داده متصل نیست. پنل‌ها و محصولات از تنظیمات ربات خوانده می‌شوند.',
                    obj: []
                });
            }
            if (method !== 'GET' && action === 'payment_init') {
                var requested = Math.max(0, Math.round(Number(body.amount) || 0));
                var init = Object.assign({}, FIXTURES.payment_init, {
                    amount: requested || FIXTURES.payment_init.amount,
                    credited_toman: requested || FIXTURES.payment_init.amount
                });
                FIXTURES.payment_status.amount = init.amount;
                return reply(ok(init));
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
