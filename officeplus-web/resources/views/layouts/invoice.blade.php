<html>
<head>
    <title>Invoice#{{ $invoice->id }}</title>
</head>
<style type="text/css">
    body{
        font-family: 'Roboto Condensed', sans-serif;
    }
    .m-0{
        margin: 0px;
    }
    .p-0{
        padding: 0px;
    }
    .pt-5{
        padding-top:5px;
    }
    .mt-10{
        margin-top:10px;
    }
    .text-center{
        text-align:center !important;
    }
    .w-100{
        width: 100%;
    }
    .w-50{
        width:50%;
    }
    .w-85{
        width:85%;
    }
    .w-15{
        width:15%;
    }
    .logo img{
        width:200px;
        height:60px;
    }
    .gray-color{
        color:#5D5D5D;
    }
    .text-bold{
        font-weight: bold;
    }
    .text-right {
        text-align: right;
    }
    .border{
        border:1px solid black;
    }
    table tr,th,td{
        border: 1px solid #d2d2d2;
        border-collapse:collapse;
        padding:7px 8px;
    }
    table tr th{
        background: #F4F4F4;
        font-size:15px;
    }
    table tr td{
        font-size:13px;
    }
    table{
        border-collapse:collapse;
    }
    .box-text p{
        line-height:10px;
    }
    .float-left{
        float:left;
    }
    .total-part{
        font-size:16px;
        line-height:12px;
    }
    .total-right p{
        padding-right:20px;
    }
    .head-title {
        width: 100%;
        display: flex;
        justify-content: center;
    }
    .head-title > img {
        margin-left: -10px;
        max-width: 30%;
        height: auto;
    }
</style>
<body>
<div class="head-title">
    <img src="data:image/png;base64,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" alt="OfficePlus">
</div>
<div class="add-detail mt-10">
    <div class="w-50 float-left logo mt-10">
        <p class="m-0 pt-5 text-bold w-100">Invoice Id: <span class="gray-color">INV#{{ $invoice->id }}</span></p>
    </div>
    <div class="w-50 float-left mt-10">
        <p class="m-0 pt-5 text-bold w-100 text-right">Date: <span class="gray-color">{{ $invoice->created_at }}</span></p>
    </div>
    <div style="clear: both;"></div>
</div>
<div class="table-section bill-tbl w-100 mt-10">
    <table class="table w-100 mt-10">
        <tr>
            <th class="w-50">Location Name</th>
            <th class="w-50">Location Type</th>
            <th class="w-50">Customer Name</th>
            <th class="w-50">Duration</th>
            <th class="w-50">Amount (Rp.)</th>
        </tr>
        <tr align="center">
            <td>{{ $invoice->subscription->location->title }}</td>
            <td>{{ $invoice->subscription->location->type }}</td>
            <td>{{ $invoice->subscription->user->name }}</td>
            <td>{{ $invoice->subscription->duration }} {{ $invoice->subscription->duration_unit }}</td>
            <td>{{ $invoice->total }}</td>
        </tr>
        <tr class="text-bold" style="background: #d2d2d2;">
            <td style="padding-left: 1rem;" colspan="4">Total Due</td>
            <td style="text-align: center">Rp. {{ $invoice->total }}</td>
        </tr>
    </table>
</div>
</html>
