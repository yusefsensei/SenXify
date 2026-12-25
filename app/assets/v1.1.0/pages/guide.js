import { escapeHtml } from '../utils.js?v=0.0.52';

// app/assets/v2/help.json mirrors default_help.json, the bot's seeded help texts.
const ALLOWED_TAGS = new Set(['b', 'strong', 'i', 'em', 'code', 'u', 's']);

const REF_FAQS = [
    {
        q: 'چگونه اشتراک را به برنامه متصل کنم؟',
        a: 'از بخش «سرویس‌ها» وارد جزئیات اشتراک شوید، دکمه «کپی کانفیگ» را بزنید و لینک را در کلاینت خود جای‌گذاری کنید.',
        cats: ['connect', 'install'],
    },
    {
        q: 'تفاوت Tunnel و Mtproto Tunnel چیست؟',
        a: 'سرویس‌های Tunnel کل ترافیک دستگاه را پوشش می‌دهند، اما Mtproto Tunnel مخصوص اتصال سریع و مستقیم داخل تلگرام است.',
        cats: ['connect', 'purchase'],
    },
    {
        q: 'اگر حجم اشتراک قبل از پایان ماه تمام شود چه می‌شود؟',
        a: 'می‌توانید در هر زمان از بخش سرویس‌ها دکمه «تمدید» را بزنید و بسته جدید را فعال کنید.',
        cats: ['purchase'],
    },
];

const CATEGORY_MAP = {
    connect: [3, 4, 5, 6],
    install: [4, 5, 6],
    trouble: [3, 4, 5, 6, 9],
    purchase: [0, 1, 7, 8],
    payment: [1, 2, 9],
    faq: null,
};

function escapeText(value) {
    return String(value || '')
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#39;');
}

function renderNode(node) {
    if (node.nodeType === 3) return escapeText(node.nodeValue);
    if (node.nodeType !== 1) return '';

    const tag = node.tagName.toLowerCase();
    if (tag === 'br') return '<br>';

    const inner = Array.from(node.childNodes).map(renderNode).join('');

    if (tag === 'a') {
        const href = String(node.getAttribute('href') || '');
        if (!/^https?:\/\//i.test(href)) return inner;
        return `<a href="${escapeText(href)}" target="_blank" rel="noopener noreferrer" class="text-secondary underline">${inner}</a>`;
    }
    if (ALLOWED_TAGS.has(tag)) return `<${tag}>${inner}</${tag}>`;
    return inner;
}

function telegramHtmlToSafe(raw) {
    const doc = new DOMParser().parseFromString(String(raw || '').replace(/\r/g, '').replace(/\n/g, '<br>'), 'text/html');
    return Array.from(doc.body.childNodes).map(renderNode).join('');
}

function normalizeText(value) {
    return String(value || '')
        .replace(/[ي]/g, 'ی')
        .replace(/[ك]/g, 'ک')
        .toLowerCase();
}

function detailsHtml(item, index, open) {
    const link = /^https:\/\//i.test(String(item.link || ''))
        ? `<a href="${escapeText(item.link)}" target="_blank" rel="noopener noreferrer" class="inline-flex items-center gap-gutter-xs mt-gutter-sm font-label text-label-md text-secondary">${escapeHtml(item.linkTitle || 'دانلود برنامه')}<span class="material-symbols-outlined text-title-sm">open_in_new</span></a>`
        : '';
    return `
        <details${open ? ' open' : ''} class="faq-item bg-surface-container border border-outline-variant rounded-lg p-gutter-md group" data-faq-index="${index}">
            <summary class="flex items-center justify-between gap-gutter-sm cursor-pointer list-none font-title text-title-sm text-on-surface">
                <span>${escapeHtml(item.q)}</span>
                <span class="material-symbols-outlined text-title-md text-on-surface-variant group-open:rotate-180 transition-transform duration-state-change">expand_more</span>
            </summary>
            <div class="mt-gutter-sm font-body text-body-sm text-on-surface-variant">${item.html ? item.html : escapeHtml(item.a)}${link}</div>
        </details>
    `;
}

const CATEGORIES = [
    { key: 'connect', icon: 'wifi_tethering', label: 'راهنمای اتصال' },
    { key: 'install', icon: 'download', label: 'آموزش نصب' },
    { key: 'trouble', icon: 'build', label: 'مشکلات اتصال' },
    { key: 'purchase', icon: 'shopping_bag', label: 'خرید اشتراک' },
    { key: 'payment', icon: 'credit_card', label: 'مشکلات پرداخت' },
    { key: 'faq', icon: 'quiz', label: 'سؤالات متداول' },
];

function formatChannelSubtitle(link) {
    const m = /^https:\/\/(?:t\.me|telegram\.me)\/([A-Za-z0-9_]{3,64})\/?$/i.exec(link);
    if (m) return '@' + m[1];
    return link.replace(/^https?:\/\//i, '').replace(/\/+$/, '');
}

function resolveOfficialChannel() {
    let name = '';
    let link = '';
    let hasCfgChannel = false;
    try {
        const cfgBrand = (window.__APP_CONFIG__ && window.__APP_CONFIG__.brand) || {};
        if (typeof cfgBrand.channel_name === 'string' || typeof cfgBrand.channel_link === 'string') {
            hasCfgChannel = true;
            name = String(cfgBrand.channel_name || '').trim();
            link = String(cfgBrand.channel_link || '').trim();
        }
    } catch (_) { }
    if (!hasCfgChannel) {
        try {
            const raw = localStorage.getItem('senxify.brand');
            if (raw) {
                const parsed = JSON.parse(raw);
                if (parsed && typeof parsed.channel_name === 'string') name = parsed.channel_name.trim();
                if (parsed && typeof parsed.channel_link === 'string') link = parsed.channel_link.trim();
            }
        } catch (_) { }
    }
    if (!name || !/^https:\/\//i.test(link)) return null;
    return { name, link, subtitle: formatChannelSubtitle(link) };
}

function renderOfficialChannelCard(ch) {
    if (!ch) return '';
    return `
        <section aria-label="${escapeHtml(ch.name)}" class="bg-surface-container border border-primary/40 rounded-xl p-gutter-lg flex flex-wrap items-center justify-between gap-gutter-md">
            <div class="flex items-center gap-gutter-md min-w-0">
                <div class="w-11 h-11 rounded-lg bg-primary text-on-primary flex items-center justify-center shrink-0">
                    <span class="material-symbols-outlined text-title-md">campaign</span>
                </div>
                <div class="flex flex-col min-w-0">
                    <h3 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface break-words">${escapeHtml(ch.name)}</h3>
                    <span dir="ltr" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant text-right truncate">${escapeHtml(ch.subtitle)}</span>
                </div>
            </div>
            <a href="${escapeHtml(ch.link)}" target="_blank" rel="noopener noreferrer" class="px-gutter-md py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-md whitespace-nowrap">
                عضویت و پشتیبانی
            </a>
        </section>`;
}

export async function guide(view) {
    view.innerHTML = `
        <div class="relative min-h-[884px] max-w-[525px] mx-auto bg-gradient-to-b from-primary-container/35 via-background to-background px-page-margin pt-gutter-lg pb-28 flex flex-col gap-gutter-lg">

            <header class="flex items-center justify-between gap-gutter-sm">
                <div>
                    <h1 data-design-text-token="headline-md" class="font-headline text-headline-md text-on-surface">راهنما و پشتیبانی</h1>
                    <p data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">آموزش اتصال، رفع خطا و پاسخ سوالات متداول</p>
                </div>
            </header>

            <div class="relative flex items-center">
                <span aria-hidden="true" class="material-symbols-outlined text-title-md text-on-surface-variant absolute right-3 pointer-events-none">search</span>
                <input id="guideSearch" type="search" placeholder="جستجو در راهنما..." class="w-full h-12 pr-10 pl-10 rounded-lg bg-surface-container border border-outline-variant text-on-surface placeholder:text-on-surface-variant/60 focus:border-primary focus:ring-1 focus:ring-primary font-body text-body-md">
                <button type="button" id="guideClear" aria-label="پاک کردن جستجو" hidden class="absolute left-3 text-on-surface-variant">
                    <span class="material-symbols-outlined text-title-sm">close</span>
                </button>
            </div>

            <section aria-label="دسته‌بندی‌های راهنما" class="flex flex-col gap-gutter-sm">
                <h2 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">دسته‌بندی‌ها</h2>
                <div class="grid grid-cols-2 gap-gutter-sm">
                    ${CATEGORIES.map((c) => `
                        <button type="button" data-category="${c.key}" class="guide-cat bg-surface-container border border-outline-variant text-on-surface hover:border-primary/60 rounded-lg p-gutter-md flex items-center gap-gutter-sm text-right transition-colors duration-state-change">
                            <span class="material-symbols-outlined text-title-md text-secondary">${c.icon}</span>
                            <span data-design-text-token="label-md" class="font-label text-label-md">${c.label}</span>
                        </button>
                    `).join('')}
                </div>
            </section>

            <section id="faq-section" aria-label="سؤالات متداول" class="flex flex-col gap-gutter-sm">
                <div class="flex items-center justify-between">
                    <h2 id="faq-heading" data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">سؤالات متداول</h2>
                    <span id="faq-count" class="font-body text-body-sm text-on-surface-variant"></span>
                </div>
                <div id="faqList" class="flex flex-col gap-gutter-sm"></div>
                <div id="faqEmpty" hidden class="bg-surface-container border border-outline-variant rounded-lg p-gutter-lg text-center flex flex-col items-center gap-gutter-sm">
                    <span class="material-symbols-outlined text-headline-md text-on-surface-variant">search_off</span>
                    <h3 class="font-title text-title-sm text-on-surface">پاسخ سوالت پیدا نشد</h3>
                    <p class="font-body text-body-sm text-on-surface-variant">عبارت دیگری را امتحان کن یا از کانال پشتیبانی بپرس.</p>
                </div>
            </section>

            <div id="guide-official-channel-slot"${resolveOfficialChannel() ? '' : ' hidden'}>${renderOfficialChannelCard(resolveOfficialChannel())}</div>

            <section aria-label="کانال توسعه‌دهنده Yusef Sensei" class="bg-surface-container border border-primary/40 rounded-xl p-gutter-lg flex flex-wrap items-center justify-between gap-gutter-md">
                <div class="flex items-center gap-gutter-md">
                    <div class="w-11 h-11 rounded-lg bg-primary text-on-primary flex items-center justify-center">
                        <span class="material-symbols-outlined text-title-md">campaign</span>
                    </div>
                    <div class="flex flex-col">
                        <h3 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">Developer Channel</h3>
                        <span dir="ltr" data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant text-right">@yusefsensei</span>
                    </div>
                </div>
                <a href="https://t.me/yusefsensei" target="_blank" rel="noopener noreferrer" class="px-gutter-md py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-md whitespace-nowrap">
                    عضویت در کانال
                </a>
            </section>

            <footer class="flex items-center justify-center pt-gutter-xs">
                <span class="sx-version-pill font-mono text-mono-sm text-on-surface-variant" dir="ltr">SenXify v${escapeHtml(String((window.__APP_CONFIG__ || {}).version || '1.1.0').replace(/^v/i, ''))}</span>
            </footer>

        </div>
    `;

    const host = view.querySelector('#faqList');
    const emptyBox = view.querySelector('#faqEmpty');
    const search = view.querySelector('#guideSearch');
    const clearBtn = view.querySelector('#guideClear');
    const heading = view.querySelector('#faq-heading');
    const countEl = view.querySelector('#faq-count');
    const catButtons = Array.from(view.querySelectorAll('.guide-cat'));

    let entries = REF_FAQS.map((f) => ({
        q: f.q,
        a: f.a,
        cats: f.cats,
        search: `${f.q} ${f.a}`,
        html: '',
    }));
    let activeCategory = 'all';

    function render() {
        const query = normalizeText(String(search?.value || '').trim());
        const allowed = activeCategory === 'all' || activeCategory === 'faq' ? null : CATEGORY_MAP[activeCategory];
        let shown = 0;
        const parts = [];
        entries.forEach((item, index) => {
            if (allowed) {
                const matches = item.rawIndex !== undefined
                    ? allowed.includes(item.rawIndex)
                    : (Array.isArray(item.cats) && item.cats.includes(activeCategory));
                if (!matches) return;
            }
            if (query && !normalizeText(item.search).includes(query)) return;
            parts.push(detailsHtml(item, index, shown === 0));
            shown += 1;
        });
        host.innerHTML = parts.join('');
        emptyBox.hidden = shown > 0;
        host.hidden = shown === 0;
        if (clearBtn) clearBtn.hidden = !query;
        if (heading) {
            heading.textContent = activeCategory === 'all' || activeCategory === 'faq'
                ? 'سؤالات متداول'
                : (CATEGORIES.find((c) => c.key === activeCategory)?.label || 'سؤالات متداول');
        }
        if (countEl) countEl.textContent = `${shown.toLocaleString('fa-IR')} پاسخ`;
    }

    search?.addEventListener('input', render);
    clearBtn?.addEventListener('click', () => {
        if (search) search.value = '';
        render();
        search?.focus();
    });
    catButtons.forEach((btn) => {
        btn.addEventListener('click', () => {
            const key = btn.getAttribute('data-category') || 'faq';
            activeCategory = activeCategory === key && key !== 'faq' ? 'all' : key;
            catButtons.forEach((b) => {
                const on = b.getAttribute('data-category') === activeCategory;
                b.classList.toggle('border-primary', on);
                b.classList.toggle('bg-primary-container', on);
                b.classList.toggle('text-on-primary-container', on);
                b.classList.toggle('bg-surface-container', !on);
            });
            render();
            view.querySelector('#faq-section')?.scrollIntoView({ behavior: 'smooth', block: 'start' });
        });
    });

    const channelSlot = view.querySelector('#guide-official-channel-slot');
    const syncOfficialChannel = () => {
        if (!channelSlot || !channelSlot.isConnected) return;
        const ch = resolveOfficialChannel();
        channelSlot.innerHTML = renderOfficialChannelCard(ch);
        channelSlot.hidden = !ch;
    };
    window.addEventListener('senxify:brand-updated', syncOfficialChannel);

    render();

    try {
        const url = new URL('../../v2/help.json', import.meta.url);
        try {
            const version = (window.__APP_CONFIG__ || {}).version;
            if (version) url.searchParams.set('v', String(version));
        } catch (_) {  }
        const response = await fetch(url.href, { cache: 'no-cache' });
        if (!response.ok) throw new Error('http_' + response.status);
        const data = await response.json();
        const list = Array.isArray(data) ? data.filter((entry) => entry && entry.name_os) : [];
        list.forEach((entry, i) => {
            const title = String(entry.name_os || '').replace(/^[^\S\r\n]*[\p{Emoji_Presentation}\p{Extended_Pictographic}]\s*/u, '').trim() || String(entry.name_os || '');
            entries.push({
                q: title,
                a: '',
                html: telegramHtmlToSafe(entry.description),
                search: `${entry.name_os || ''} ${String(entry.description || '').replace(/<[^>]+>/g, ' ')}`,
                link: entry.app_link || '',
                linkTitle: entry.app_title || '',
                rawIndex: i,
            });
        });
        render();
    } catch (_) {
        // Static reference questions stay available when help.json cannot be fetched.
    }

    return () => {
        window.removeEventListener('senxify:brand-updated', syncOfficialChannel);
    };
}
