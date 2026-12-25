<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

final class CategoriesHandler extends \SenXify\Api\Handlers\BaseHandler
{
    public function handle(): void
    {
        $this->requireMethod('GET');

        $codePanel = $this->resolveCountryId();
        if ($codePanel === '') {
            \SenXify\Api\Runtime\Response::badRequest('country_id is required');
        }
        $panel = $this->loadPanelByCode($codePanel);
        if (\SenXify\Services\Panels\Drivers\JovadPanel::jovadMiniAppReject($panel)) {
            return;
        }
        if (!\SenXify\Services\Panels\PanelFeatures::panel_feature_enabled($panel, 'categorygeneral')) {
            \SenXify\Api\Runtime\Response::ok([]);
        }

        $allCategories = \SenXify\Api\Runtime\Db::fetchAll('SELECT * FROM category ORDER BY (position = 0) ASC, position ASC, id ASC');

        $userAgent = $this->user['agent'] ?? 'f';
        $list = [];
        foreach ($allCategories as $cat) {
            $count = (int) \SenXify\Api\Runtime\Db::fetchScalar(
                "SELECT COUNT(*) FROM product
                  WHERE (FIND_IN_SET(:location, Location) > 0 OR Location = '/all')
                    AND FIND_IN_SET(:category, category) > 0
                    AND (FIND_IN_SET(:agent, REPLACE(agent, ' ', '')) > 0 OR agent IN ('all', 'allusers'))",
                [
                    ':location' => $panel['name_panel'],
                    ':category' => $cat['remark'],
                    ':agent'    => $userAgent,
                ]
            );
            if ($count === 0) continue;

            $list[] = [
                'id' => $cat['id'],
                'name' => $cat['remark'],
            ];
        }

        \SenXify\Api\Runtime\Response::ok($list);
    }
}

