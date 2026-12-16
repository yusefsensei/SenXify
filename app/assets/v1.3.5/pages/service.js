import { call, configFileUrl } from '../api.js?v=0.0.53';
import { escapeHtml, copyToClipboard, toast } from '../utils.js?v=0.0.52';
import { hapticImpact, supportsNativeDownload, downloadFileNative } from '../telegram.js?v=0.0.52';
import { downloadBlob } from '../download.js?v=0.0.52';
import { fmtFa } from '../v2/service-meta.js?v=1';
import { productTitleHtml } from '../v2/flags.js?v=1';

const FLAG_NAMES = {
    '🇹🇷': 'ترکیه',
    '🇩🇪': 'آلمان',
    '🇫🇷': 'فرانسه',
    '🇵🇱': 'لهستان',
    '🇨🇿': 'چک',
    '🇯🇵': 'ژاپن',
    '🇳🇱': 'هلند',
    '🇬🇧': 'انگلیس',
    '🇺🇸': 'آمریکا',
    '🇫🇮': 'فنلاند',
    '🇦🇹': 'اتریش',
    '🇸🇪': 'سوئد',
    '🇨🇭': 'سوئیس',
    '🇪🇸': 'اسپانیا',
    '🇮🇹': 'ایتالیا',
    '🇦🇪': 'امارات',
    '🇨🇦': 'کانادا',
    '🇦🇺': 'استرالیا',
    '🇸🇬': 'سنگاپور',
    '🇭🇰': 'هنگ‌کنگ',
    '🇷🇺': 'روسیه',
    '🇮🇳': 'هند',
};

function productSlug(info) {
    const raw = [info?.product_name, info?.username, info?.panel_type].filter(Boolean).join(' ').toLowerCase();
    if (raw.includes('mtproto')) return 'mtproto';
    if (/tunnel\s*7|tunnel7/.test(raw)) return 'tunnel7';
    const flags = String(info?.product_name || '').match(/[\u{1F1E6}-\u{1F1FF}]{2}/gu);
    if (/tunnel/.test(raw) && flags && flags.length >= 7) return 'tunnel7';
    return 'tunnel3';
}

function statusInfo(info) {
    const st = String(info?.status || '').toLowerCase();
    const inv = String(info?.invoice_status || '').toLowerCase();
    if (st === 'on_hold' || inv === 'send_on_hold') return { label: 'در انتظار', cls: 'bg-warning-container text-on-warning-container' };
    if (st === 'expired' || st === 'limited' || st === 'disabled' || ['end_of_time', 'end_of_volume', 'disabled', 'disablebyadmin'].includes(inv)) {
        return { label: 'منقضی شده', cls: 'bg-error-container text-on-error-container' };
    }
    if (inv === 'sendedwarn') return { label: 'رو به اتمام', cls: 'bg-warning-container text-on-warning-container' };
    if (st === 'active' || inv === 'active') return { label: 'فعال', cls: 'bg-success-container text-on-success-container' };
    return { label: 'نامشخص', cls: 'bg-surface-container-high text-on-surface-variant' };
}

function durationLabel(days) {
    const n = Number(days);
    if (!Number.isFinite(n) || n <= 0) return '';
    if (n === 30) return 'یک‌ماهه';
    if (n === 60) return 'دوماهه';
    if (n === 90) return 'سه‌ماهه';
    if (n === 180) return 'شش‌ماهه';
    if (n === 365) return 'یک‌ساله';
    return `${fmtFa(n)} روزه`;
}

function numFmt(v) {
    const n = Number(v);
    if (!Number.isFinite(n)) return '۰';
    return fmtFa(n, Number.isInteger(n) ? 0 : 1);
}

function locationsFromName(name) {
    const raw = String(name || '');
    const flags = raw.match(/[\u{1F1E6}-\u{1F1FF}]{2}/gu) || [];
    const names = [];
    flags.forEach((f) => {
        const label = FLAG_NAMES[f] || f;
        if (!names.includes(label)) names.push(label);
    });
    if (names.length) return names.join('، ');
    if (/mtproto|france|فرانسه/i.test(raw)) return 'فرانسه';
    if (/tunnel/i.test(raw)) return 'ترکیه، آلمان، فرانسه';
    return 'سرور اختصاصی';
}

function firstConfig(outputs) {
    const list = Array.isArray(outputs) ? outputs : [];
    const pick = (types) => {
        for (const o of list) {
            if (!o) continue;
            const t = String(o.type || '').toLowerCase();
            if (!types.includes(t)) continue;
            let val = o.value;
            if (Array.isArray(val)) val = val[0];
            val = String(val || '').trim();
            if (val) return val;
        }
        return '';
    };
    return pick(['config', 'text', 'password', 'file']) || pick(['link']);
}

function fmtDateMaybe(raw) {
    const value = String(raw || '').trim();
    if (!value) return '—';
    if (/^\d{4}[-/]\d{2}[-/]\d{2}/.test(value)) return value.replace(/\//g, '/');
    return value;
}

export async function service(view, usernameParam) {
    const username = decodeURIComponent(String(usernameParam || ''));
    let disposed = false;
    let bannerTimer = null;
    let info = null;
    let previewFull = '';
    let subUrl = '';
    let invoice = null;

    function showCopied() {
        const banner = view.querySelector('#copiedBanner');
        if (!banner) return;
        banner.hidden = false;
        if (bannerTimer) clearTimeout(bannerTimer);
        bannerTimer = setTimeout(() => { banner.hidden = true; }, 2500);
    }

    function layoutHtml(state) {
        if (state === 'loading') {
            return `
                <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">
                    <header class="flex items-center justify-between gap-gutter-sm">
                        <a href="#/services" aria-label="بازگشت به سرویس‌ها" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                            <span class="material-symbols-outlined text-title-md">chevron_right</span>
                        </a>
                        <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">جزئیات اشتراک</h1>
                        <span class="px-gutter-sm py-gutter-xs rounded-full bg-surface-container-high text-on-surface-variant font-label text-label-md">…</span>
                    </header>
                    <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex items-center justify-center">
                        <span class="font-body text-body-sm text-on-surface-variant">در حال بارگذاری جزئیات اشتراک…</span>
                    </section>
                </div>
            `;
        }
        if (state === 'error') {
            return `
                <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">
                    <header class="flex items-center justify-between gap-gutter-sm">
                        <a href="#/services" aria-label="بازگشت به سرویس‌ها" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                            <span class="material-symbols-outlined text-title-md">chevron_right</span>
                        </a>
                        <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">جزئیات اشتراک</h1>
                        <div class="w-10"></div>
                    </header>
                    <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col items-center text-center gap-gutter-md">
                        <div class="w-12 h-12 rounded-full bg-error-container text-on-error-container flex items-center justify-center">
                            <span class="material-symbols-outlined text-headline-md">error</span>
                        </div>
                        <div class="flex flex-col gap-gutter-xs">
                            <h2 class="font-title text-title-md text-on-surface">دریافت اطلاعات سرویس ممکن نشد</h2>
                            <p id="service-error-text" class="font-body text-body-sm text-on-surface-variant"></p>
                        </div>
                        <button type="button" id="service-retry" class="px-gutter-lg py-gutter-sm rounded-md bg-primary text-on-primary font-label text-label-lg">تلاش مجدد</button>
                    </section>
                </div>
            `;
        }
        return '';
    }

    function render() {
        const inv = info || {};
        const status = statusInfo(inv);
        const title = String(inv.product_name || invoice?.name_product || 'سرویس');
        const totalRaw = Number(inv.total_traffic_gb);
        const hasMeter = Number.isFinite(totalRaw) && totalRaw > 0 && !inv.is_stock;
        const usedGb = hasMeter ? Number(inv.used_traffic_gb) || 0 : null;
        const remainGb = hasMeter ? (Number.isFinite(Number(inv.remaining_traffic_gb)) ? Number(inv.remaining_traffic_gb) : Math.max(0, totalRaw - usedGb)) : null;
        const unlimited = Number.isFinite(totalRaw) && totalRaw === 0;
        const remainPct = hasMeter ? Math.max(0, Math.min(100, (remainGb / totalRaw) * 100)) : 100;

        // Package line uses invoice metadata when available, real payload volume as fallback.
        const invDays = Number(invoice?.Service_time);
        const dur = durationLabel(invDays);
        let volumeValue = null;
        if (Number.isFinite(Number(inv.volume_value)) && Number(inv.volume_value) > 0) volumeValue = Number(inv.volume_value);
        else if (Number.isFinite(totalRaw) && totalRaw > 0) volumeValue = totalRaw;
        else if (Number.isFinite(Number(invoice?.Volume)) && Number(invoice.Volume) > 0) volumeValue = Number(invoice.Volume);
        const volumeText = unlimited
            ? 'حجم نامحدود'
            : (volumeValue !== null ? `${numFmt(volumeValue)} گیگابایت` : '');
        const packageLine = [dur ? `بسته ${dur}` : '', volumeText].filter(Boolean).join(' • ') || 'بسته اشتراک';

        let daysLeftText = '—';
        const sellTs = Number(invoice?.time_sell);
        if (Number.isFinite(sellTs) && sellTs > 0 && Number.isFinite(invDays) && invDays > 0) {
            const exp = sellTs + invDays * 86400;
            const daysLeft = Math.max(0, Math.ceil((exp - Date.now() / 1000) / 86400));
            daysLeftText = daysLeft > 0 ? `${fmtFa(daysLeft)} روز` : 'منقضی شده';
        }
        const expiration = fmtDateMaybe(inv.expiration_time);
        const locations = locationsFromName(title);
        const serviceId = String(inv.display_username || inv.username || username || '—');
        const trafficText = hasMeter
            ? `${numFmt(remainGb)} از ${numFmt(totalRaw)} گیگابایت`
            : (inv.is_stock ? 'نمایش مصرف در دسترس نیست' : 'نامحدود');
        const previewText = previewFull || subUrl || 'کانفیگی برای نمایش وجود ندارد';
        const slug = productSlug(inv);

        view.innerHTML = `
            <div class="relative min-h-[884px] max-w-[390px] mx-auto bg-gradient-to-b from-primary-container/30 via-background to-background px-page-margin pt-gutter-lg pb-12 flex flex-col gap-gutter-lg">

                <header class="flex items-center justify-between gap-gutter-sm">
                    <a href="#/services" aria-label="بازگشت به سرویس‌ها" class="w-10 h-10 rounded-full bg-surface-container border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-container-high">
                        <span class="material-symbols-outlined text-title-md">chevron_right</span>
                    </a>
                    <h1 data-design-text-token="title-md" class="font-title text-title-md text-on-surface">جزئیات اشتراک</h1>
                    <span class="px-gutter-sm py-gutter-xs rounded-full ${status.cls} font-label text-label-md whitespace-nowrap">${status.label}</span>
                </header>

                ${inv.has_queued_renewal ? `
                <div class="rounded-lg border border-outline-variant bg-surface-container px-gutter-md py-gutter-sm font-body text-body-sm text-on-surface-variant">
                    ${escapeHtml(inv.queued_renewal && inv.queued_renewal.text ? inv.queued_renewal.text : 'شما یک سرویس رزرو دارید که پس از پایان سرویس فعلی شما فعال می‌گردد.')}
                </div>` : ''}

                <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                    <div class="flex items-center gap-gutter-md">
                        <div class="w-12 h-12 rounded-lg bg-primary-container text-on-primary-container flex items-center justify-center">
                            <span class="material-symbols-outlined text-headline-md">bolt</span>
                        </div>
                        <div class="flex flex-col">
                            <h2 data-design-text-token="title-md" class="font-title text-title-md text-on-surface flex items-center gap-1.5 flex-wrap">${productTitleHtml(title)}</h2>
                            <span data-design-text-token="body-sm" class="font-body text-body-sm text-on-surface-variant">${escapeHtml(packageLine)}</span>
                        </div>
                    </div>

                    <div class="flex flex-col gap-gutter-xs pt-gutter-xs">
                        <div class="flex items-center justify-between text-body-sm">
                            <span class="text-on-surface-variant">ترافیک باقی‌مانده</span>
                            <span class="font-label text-label-md text-on-surface tabular-nums">${escapeHtml(trafficText)}</span>
                        </div>
                        <div class="w-full h-2.5 rounded-full bg-surface-container-highest overflow-hidden">
                            <div class="h-full rounded-full bg-primary" style="width:${remainPct.toFixed(1)}%"></div>
                        </div>
                    </div>

                    <div class="grid grid-cols-2 gap-gutter-sm pt-gutter-sm border-t border-outline-variant text-body-sm">
                        <div class="flex flex-col gap-0.5">
                            <span class="text-on-surface-variant">زمان باقی‌مانده</span>
                            <span class="font-title text-title-sm text-on-surface tabular-nums">${escapeHtml(daysLeftText)}</span>
                        </div>
                        <div class="flex flex-col gap-0.5">
                            <span class="text-on-surface-variant">تاریخ انقضا</span>
                            <span class="font-title text-title-sm text-on-surface tabular-nums">${escapeHtml(expiration)}</span>
                        </div>
                        <div class="flex flex-col gap-0.5">
                            <span class="text-on-surface-variant">لوکیشن‌ها</span>
                            <span class="font-title text-title-sm text-on-surface">${escapeHtml(locations)}</span>
                        </div>
                        <div class="flex flex-col gap-0.5">
                            <span class="text-on-surface-variant">شناسه سرویس</span>
                            <span dir="ltr" class="font-mono text-mono-sm text-secondary text-right">${escapeHtml(serviceId)}</span>
                        </div>
                    </div>
                </section>

                <section class="bg-surface-container border border-outline-variant rounded-xl p-gutter-lg flex flex-col gap-gutter-md">
                    <div class="flex items-center justify-between">
                        <h3 data-design-text-token="title-sm" class="font-title text-title-sm text-on-surface">اطلاعات اتصال</h3>
                        <a href="#/guide" data-design-text-token="label-md" class="font-label text-label-md text-secondary hover:underline">راهنمای اتصال</a>
                    </div>

                    <div class="bg-background border border-outline-variant rounded-md p-gutter-md flex items-center justify-between gap-gutter-sm">
                        <code dir="ltr" id="configPreview" class="font-mono text-mono-sm text-on-surface-variant truncate">${escapeHtml(previewText)}</code>
                        <button id="copyConfigBtn" type="button" class="inline-flex items-center gap-gutter-xs px-gutter-sm py-gutter-xs rounded-sm bg-primary-container text-on-primary-container font-label text-label-md whitespace-nowrap active:scale-95 transition-transform duration-state-change">
                            <span class="material-symbols-outlined text-title-sm">content_copy</span>
                            <span>کپی</span>
                        </button>
                    </div>

                    <div id="copiedBanner" hidden class="rounded-md bg-success-container text-on-success-container px-gutter-md py-gutter-sm flex items-center gap-gutter-sm">
                        <span class="material-symbols-outlined text-title-sm">check_circle</span>
                        <span data-design-text-token="body-sm" class="font-body text-body-sm">لینک اتصال در حافظه کپی شد.</span>
                    </div>

                    <div class="grid grid-cols-2 gap-gutter-sm">
                        <button id="copySubBtn" type="button" class="py-gutter-sm px-gutter-md rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md flex items-center justify-center gap-gutter-xs">
                            <span class="material-symbols-outlined text-title-sm">link</span>
                            <span>کپی کانفیگ</span>
                        </button>
                        <button id="downloadConfigBtn" type="button" class="py-gutter-sm px-gutter-md rounded-md bg-surface-container-high border border-outline-variant text-on-surface font-label text-label-md flex items-center justify-center gap-gutter-xs">
                            <span class="material-symbols-outlined text-title-sm">qr_code_2</span>
                            <span>دریافت فایل</span>
                        </button>
                    </div>
                </section>

                <a href="#/buy/config?product=${encodeURIComponent(slug)}" class="w-full py-gutter-md px-gutter-lg rounded-md bg-primary text-on-primary text-center font-label text-label-lg shadow-lg shadow-primary/30 hover:opacity-95 active:scale-95 transition-transform duration-state-change">
                    <span data-design-text-token="label-lg">تمدید اشتراک</span>
                </a>

            </div>
        `;

        view.querySelector('#copyConfigBtn')?.addEventListener('click', async () => {
            hapticImpact('light');
            const ok = await copyToClipboard(previewFull || subUrl);
            if (!ok) { toast('کپی انجام نشد', 'error'); return; }
            showCopied();
        });

        view.querySelector('#copySubBtn')?.addEventListener('click', async () => {
            hapticImpact('light');
            const ok = await copyToClipboard(subUrl || previewFull);
            if (!ok) { toast('کپی انجام نشد', 'error'); return; }
            showCopied();
        });

        view.querySelector('#downloadConfigBtn')?.addEventListener('click', async () => {
            hapticImpact('light');
            const btn = view.querySelector('#downloadConfigBtn');
            if (btn) btn.disabled = true;
            try {
                let text = previewFull || '';
                let filename = `${serviceId && serviceId !== '—' ? serviceId : 'config'}.txt`;
                try {
                    const res = await call('service_configs', { params: { username } });
                    const obj = res?.obj || {};
                    const configs = Array.isArray(obj.configs) ? obj.configs : [];
                    if (configs.length) {
                        const first = configs[0];
                        text = typeof first === 'string' ? first : String(first?.content || first?.value || JSON.stringify(first) || '');
                        if (Array.isArray(obj.filenames) && obj.filenames[0]) filename = String(obj.filenames[0]);
                    }
                } catch (_) { /* fall back to preview text or config_file link */ }

                try {
                    const url = await configFileUrl(username, 0);
                    if (url) {
                        if (supportsNativeDownload()) {
                            const result = await downloadFileNative(url, filename);
                            if (result && result.ok) { toast('دانلود آغاز شد', 'success'); return; }
                        }
                        window.open(url, '_blank', 'noopener');
                        toast('فایل در مرورگر باز شد', 'success');
                        return;
                    }
                } catch (_) { /* fall back to blob download */ }

                if (!text) { toast('کانفیگی برای دانلود موجود نیست', 'error'); return; }
                await downloadBlob(new Blob([text], { type: 'text/plain;charset=utf-8' }), filename, { fallbackText: text, label: 'کانفیگ' });
            } finally {
                if (btn) btn.disabled = false;
            }
        });
    }

    view.innerHTML = layoutHtml('loading');

    async function load() {
        try {
            const res = await call('service', { params: { username } });
            if (disposed) return;
            info = res?.obj || null;
            if (!info) throw new Error('اطلاعاتی برای این سرویس یافت نشد.');
        } catch (err) {
            if (disposed) return;
            view.innerHTML = layoutHtml('error');
            const errEl = view.querySelector('#service-error-text');
            if (errEl) errEl.textContent = String(err?.message || 'دوباره تلاش کن.');
            view.querySelector('#service-retry')?.addEventListener('click', () => { view.innerHTML = layoutHtml('loading'); load(); });
            return;
        }

        try {
            const invRes = await call('invoices', { params: { page: '1', limit: '10', q: String(info.display_username || username) } });
            const items = Array.isArray(invRes?.obj?.items) ? invRes.obj.items : [];
            invoice = items.find((it) => String(it?.username || '') === String(info.username || username)) || items[0] || null;
        } catch (_) { invoice = null; }
        if (disposed) return;

        const outputs = Array.isArray(info.service_output) ? info.service_output : [];
        subUrl = String(info.subscription_url || '').trim();
        previewFull = firstConfig(outputs) || subUrl;
        if (!subUrl) {
            const linkEntry = outputs.find((o) => String(o?.type || '').toLowerCase() === 'link' && String(o?.value || '').trim());
            if (linkEntry) subUrl = String(linkEntry.value).trim();
        }

        render();
    }

    await load();

    return () => {
        disposed = true;
        if (bannerTimer) clearTimeout(bannerTimer);
    };
}
