<?php

namespace App\Http\Controllers;

use App\Models\Invoice;
use App\Models\Location;
use App\Models\User;

class DashController extends Controller
{
    public function index() {
        $userCount = User::count();
        $locationCount = Location::count();
        $invoiceCount = Invoice::count();
        $outstandingInvoiceCount = Invoice::where('paid', false)->count();

        $unpaidRatio = '-';

        if ($invoiceCount > 0) {
            $unpaidRatio = strval(intval($outstandingInvoiceCount) / intval($invoiceCount) * 100).' %';
        }

        $stats = array(
            [
                'title' => 'Total Users',
                'value' => $userCount,
                'color' => 'blue',
                'icon' => 'user-group'
            ],
            [
                'title' => 'Outstanding Invoices',
                'value' => $outstandingInvoiceCount,
                'color' => 'indigo',
                'icon' => 'money-bill'
            ],
            [
                'title' => 'Total Locations',
                'value' => $locationCount,
                'color' => 'amber',
                'icon' => 'user-group'
            ],
            [
                'title' => 'Unpaid Invoice Ratio',
                'value' => $unpaidRatio,
                'color' => 'green',
                'icon' => 'lock-open'
            ]
        );

        return view('pages.home', ['stats' => $stats]);
    }
}
