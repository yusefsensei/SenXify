import { getInitDataUnsafe } from '../telegram.js?v=0.0.52';

export function telegramUser() {
    try {
        const user = getInitDataUnsafe()?.user;
        return user && typeof user === 'object' ? user : null;
    } catch (_) {
        return null;
    }
}

export function displayName() {
    const user = telegramUser();
    const full = [user?.first_name, user?.last_name].filter(Boolean).join(' ').trim();
    return full || 'کاربر';
}

export function initials() {
    const user = telegramUser();
    const first = String(user?.first_name || '').trim();
    const value = (first[0] || '').toUpperCase();
    return value || 'F';
}

export function avatarPhotoUrl() {
    const url = telegramUser()?.photo_url;
    return typeof url === 'string' && url.startsWith('https://') ? url : '';
}

export function brandName() {
    try {
        const brand = (window.__APP_CONFIG__ || {}).brand || {};
        return String(brand.name || 'Faoxima').trim() || 'Faoxima';
    } catch (_) {
        return 'Faoxima';
    }
}
