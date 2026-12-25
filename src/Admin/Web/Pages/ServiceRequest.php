<?php

namespace SenXify\Admin\Web\Pages;

/**
 * Handler stage. Inherited by value: $pdo.
 * Inherited or exported by reference: $df, $listservices, $pg, $svcDateKeep, $svcFilterActive, $svcFilterCriteria, $svcFilterParams, $svcQ, $svcStatus, $svcStatusActive, $svcTypeOptions.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class ServiceRequest
{
    public static function handle(
        &$df,
        &$listservices,
        $pdo,
        &$pg,
        &$svcDateKeep,
        &$svcFilterActive,
        &$svcFilterCriteria,
        &$svcFilterParams,
        &$svcQ,
        &$svcStatus,
        &$svcStatusActive,
        &$svcTypeOptions
    ) {
        \SenXify\Admin\Web\Support\Csrf::fx_admin_require_access($pdo);

        if (!empty($_POST['action']) && $_POST['action'] === 'bulk_delete') {
            \SenXify\Admin\Web\Support\Csrf::fx_csrf_guard();
            $requestedIds = $_POST['ids'] ?? [];
            $deletedCount = \SenXify\Admin\Web\Support\BulkDelete::fx_bulk_delete_ids($pdo, 'service_other', 'id', $requestedIds);
            \SenXify\Admin\Web\Support\BulkDelete::fx_bulk_delete_redirect('service.php', count($requestedIds), $deletedCount);
        }





        $svcQ = trim((string)($_GET['q'] ?? ''));
        $df = \SenXify\Admin\Web\Support\DateFilter::fx_date_filter_resolve();
        $svcTypeOptions = [
            'extend_user'          => 'تمدید سرویس',
            'extend_user_by_admin' => 'تمدید توسط ادمین',
            'extra_user'           => 'حجم اضافه',
            'extra_time_user'      => 'زمان اضافه',
            'transfertouser'       => 'انتقال سرویس',
            'extends_not_user'     => 'تمدید (خارج از لیست)',
            'change_location'      => 'تغییر لوکیشن',
        ];
        $svcStatus = \SenXify\Admin\Web\Support\StatusFilter::fx_status_filter_current();

        [$whereSql, $whereParams] = \SenXify\Admin\Web\Pages\ServiceRequestHelpers::fx_service_history_filters($svcQ, $df, $svcStatus, $svcTypeOptions);

        $svcStatusActive = $svcStatus !== '' && isset($svcTypeOptions[$svcStatus]);
        $svcFilterActive = $svcQ !== '' || $df['active'] || $svcStatusActive;
        $svcDateKeep = \SenXify\Admin\Web\Support\BulkDelete::fx_filter_delete_date_params('', $df['active']);
        $svcFilterParams = array_merge(['q' => $svcQ !== '' ? $svcQ : null, 'status' => $svcStatusActive ? $svcStatus : null], $svcDateKeep);
        $svcFilterCriteria = \SenXify\Admin\Web\Support\BulkDelete::fx_filter_delete_criteria($svcStatusActive ? $svcTypeOptions[$svcStatus] : '', $df, $svcQ, 'نوع خدمت');
        if (\SenXify\Admin\Web\Support\BulkDelete::fx_filter_delete_requested()) {
            [$fdMatched, $fdDeleted, $fdFailed] = $svcFilterActive
                ? array_pad(\SenXify\Admin\Web\Support\BulkDelete::fx_filter_delete_where($pdo, 'service_other', $whereSql, $whereParams), 3, false)
                : [0, 0, false];
            \SenXify\Admin\Web\Support\BulkDelete::fx_filter_delete_redirect('service.php', $svcFilterParams, $fdMatched, $fdDeleted, '', $fdFailed);
        }

        [$pg, $listservices] = \SenXify\Admin\Web\Pages\ServiceRequestHelpers::fx_service_history_page($pdo, $whereSql, $whereParams);

        return true;
    }
}
