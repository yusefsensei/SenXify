const GB = 1024 * 1024 * 1024;

export function fmtFa(value, digits = 0) {
    const n = Number(value);
    if (!Number.isFinite(n)) return '—';
    return n.toLocaleString('fa-IR', {
        minimumFractionDigits: 0,
        maximumFractionDigits: digits,
    });
}

export function tomanFa(value) {
    const n = Number(value);
    if (!Number.isFinite(n)) return '—';
    return `${Math.round(n).toLocaleString('fa-IR')} تومان`;
}

export function fmtDateFa(unixSeconds) {
    const sec = Number(unixSeconds);
    if (!Number.isFinite(sec) || sec <= 0) return '—';
    return new Date(sec * 1000).toLocaleDateString('fa-IR', {
        year: 'numeric',
        month: 'long',
        day: 'numeric',
    });
}

export function fmtMysqlDateFa(raw) {
    const m = String(raw || '').match(/^(\d{4})[-/](\d{2})[-/](\d{2})[ T](\d{2}):(\d{2}):(\d{2})/);
    if (!m) return String(raw || '');
    const date = new Date(Number(m[1]), Number(m[2]) - 1, Number(m[3]), Number(m[4]), Number(m[5]), Number(m[6]));
    if (Number.isNaN(date.getTime())) return String(raw || '');
    return date.toLocaleDateString('fa-IR', { year: 'numeric', month: 'long', day: 'numeric' });
}

function readUserInfo(invoice) {
    const raw = invoice && invoice.user_info;
    if (raw && typeof raw === 'object') return raw;
    if (typeof raw !== 'string' || raw.trim() === '') return null;
    try {
        const parsed = JSON.parse(raw);
        return parsed && typeof parsed === 'object' ? parsed : null;
    } catch (_) {
        return null;
    }
}

export function invoiceStats(invoice) {
    const info = readUserInfo(invoice) || {};
    const now = Math.floor(Date.now() / 1000);

    const fallbackExpire = Number(invoice && invoice.time_sell || 0) > 0
        ? Number(invoice.time_sell) + Number(invoice.Service_time || 0) * ((invoice.name_product || '') === 'سرویس تست' ? 3600 : 86400)
        : 0;
    const expire = Number(info.expire || 0) > 0 ? Number(info.expire) : fallbackExpire;

    const limitBytes = Number(info.data_limit || 0);
    const usedBytes = Number(info.used_traffic || 0);
    const totalGb = limitBytes > 0 ? limitBytes / GB : null;
    const usedGb = usedBytes > 0 ? usedBytes / GB : 0;
    const remainGb = totalGb === null ? null : Math.max(0, totalGb - usedGb);
    const percent = totalGb && totalGb > 0
        ? Math.min(100, Math.max(0, (usedGb / totalGb) * 100))
        : 0;

    return {
        expire,
        days: expire > 0 ? Math.max(0, Math.ceil((expire - now) / 86400)) : null,
        totalGb,
        usedGb,
        remainGb,
        percent,
        unlimited: totalGb === null,
    };
}

const STATUS = {
    active: { label: 'فعال', tone: 'is-success' },
    sendedwarn: { label: 'نزدیک انقضا', tone: 'is-warning' },
    send_on_hold: { label: 'در انتظار', tone: 'is-warning' },
    on_hold: { label: 'در انتظار', tone: 'is-warning' },
    end_of_time: { label: 'منقضی', tone: 'is-muted' },
    end_of_volume: { label: 'حجم تمام‌شده', tone: 'is-warning' },
    disabled: { label: 'غیرفعال', tone: 'is-danger' },
    disablebyadmin: { label: 'غیرفعال', tone: 'is-danger' },
    expired: { label: 'منقضی', tone: 'is-muted' },
    limited: { label: 'حجم تمام‌شده', tone: 'is-warning' },
    disabledn: { label: 'غیرفعال', tone: 'is-danger' },
    deactivev: { label: 'غیرفعال', tone: 'is-danger' },
};

export function serviceStatus(raw) {
    const key = String(raw || '').trim().toLowerCase();
    if (STATUS[key]) return STATUS[key];
    if (key.includes('limit')) return STATUS.end_of_volume;
    if (key.includes('disable')) return STATUS.disabled;
    return STATUS.active;
}

export function isServiceActive(raw) {
    const key = String(raw || '').trim().toLowerCase();
    return key === 'active' || key === 'sendedwarn' || key === 'send_on_hold';
}

export function statusToneClass(tone) {
    return tone === 'is-success' ? 'is-success'
        : tone === 'is-warning' ? 'is-warning'
            : tone === 'is-danger' ? 'is-danger'
                : 'is-muted';
}
