<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kelola Pembayaran | PandCraft</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap"
        rel="stylesheet">

    <style>
        * {
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        body {
            background-color: #f7f7f7;
            color: #333333;
        }

        .card-shadow {
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
        }

        .payment-select {
            min-width: 190px;
            transition: all 0.2s ease;
        }

        .payment-select:disabled {
            cursor: not-allowed;
            opacity: 1;
        }

        .payment-select:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(238, 77, 45, 0.12);
        }
    </style>
</head>

<body class="min-h-screen">

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

        <!-- Header -->
        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-7">

            <div>
                <div class="flex items-center gap-2 mb-2">
                    <span class="text-xs font-semibold text-orange-600 uppercase tracking-wider">
                        PandCraft
                    </span>
                    <span class="text-gray-300">/</span>
                    <span class="text-xs text-gray-500">
                        Manajemen Toko
                    </span>
                </div>

                <h1 class="text-2xl font-bold text-gray-800">
                    Kelola Pembayaran
                </h1>

                <p class="text-sm text-gray-500 mt-1">
                    Periksa dan perbarui status pembayaran pesanan.
                </p>
            </div>

            <a href="<?php echo e(url('/owner/dashboard')); ?>"
                class="inline-flex items-center justify-center gap-2 px-4 py-2.5 bg-white border border-gray-200 rounded-lg text-sm font-semibold text-gray-600 hover:bg-gray-50 hover:text-orange-600 transition-colors card-shadow">
                <i class="fa-solid fa-house text-xs"></i>
                Kembali ke Dashboard
            </a>

        </div>

        <!-- Notifikasi -->
        <?php if(session('success')): ?>
            <div class="mb-5 flex items-start gap-3 rounded-lg border border-green-200 bg-green-50 px-4 py-3">
                <i class="fa-solid fa-circle-check text-green-600 mt-0.5"></i>
                <p class="text-sm font-medium text-green-700">
                    <?php echo e(session('success')); ?>

                </p>
            </div>
        <?php endif; ?>

        <?php if(session('error')): ?>
            <div class="mb-5 flex items-start gap-3 rounded-lg border border-red-200 bg-red-50 px-4 py-3">
                <i class="fa-solid fa-circle-exclamation text-red-600 mt-0.5"></i>
                <p class="text-sm font-medium text-red-700">
                    <?php echo e(session('error')); ?>

                </p>
            </div>
        <?php endif; ?>

        <?php if($errors->any()): ?>
            <div class="mb-5 rounded-lg border border-red-200 bg-red-50 px-4 py-3">
                <div class="flex items-center gap-2 mb-2">
                    <i class="fa-solid fa-circle-exclamation text-red-600"></i>
                    <p class="text-sm font-semibold text-red-700">
                        Terdapat kesalahan input.
                    </p>
                </div>

                <ul class="list-disc pl-5 text-sm text-red-700 space-y-1">
                    <?php $__currentLoopData = $errors->all(); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $error): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                        <li><?php echo e($error); ?></li>
                    <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                </ul>
            </div>
        <?php endif; ?>

        <!-- Informasi Status -->
        <div class="bg-white border border-gray-200 rounded-xl p-4 mb-5 card-shadow">
            <div class="flex flex-col sm:flex-row sm:items-center gap-3 sm:gap-6">

                <div class="flex items-center gap-2">
                    <span class="w-2.5 h-2.5 rounded-full bg-yellow-400"></span>
                    <span class="text-xs text-gray-600">
                        Menunggu pembayaran
                    </span>
                </div>

                <div class="flex items-center gap-2">
                    <span class="w-2.5 h-2.5 rounded-full bg-green-500"></span>
                    <span class="text-xs text-gray-600">
                        Pembayaran berhasil
                    </span>
                </div>

                <div class="sm:ml-auto text-xs text-gray-400">
                    Status pembayaran yang berhasil tidak dapat diubah kembali.
                </div>

            </div>
        </div>

        <!-- Tabel Pembayaran -->
        <div class="bg-white border border-gray-200 rounded-xl overflow-hidden card-shadow">

            <div
                class="px-5 py-4 border-b border-gray-100 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2">
                <div>
                    <h2 class="text-base font-bold text-gray-800">
                        Daftar Pembayaran
                    </h2>
                    <p class="text-xs text-gray-500 mt-1">
                        Informasi transaksi dan status pembayaran pelanggan.
                    </p>
                </div>

                <span class="text-xs font-semibold text-gray-500">
                    <?php echo e($data->count()); ?> transaksi
                </span>
            </div>

            <div class="overflow-x-auto">

                <table class="w-full text-sm text-left">

                    <thead>
                        <tr class="bg-gray-50 border-b border-gray-100 text-gray-500 text-xs uppercase tracking-wide">
                            <th class="px-5 py-4 text-center font-semibold w-16">
                                No.
                            </th>
                            <th class="px-5 py-4 font-semibold">
                                Produk
                            </th>
                            <th class="px-5 py-4 font-semibold">
                                Pembeli
                            </th>
                            <th class="px-5 py-4 font-semibold">
                                Total Harga
                            </th>
                            <th class="px-5 py-4 font-semibold">
                                Metode
                            </th>
                            <th class="px-5 py-4 font-semibold">
                                Status Pembayaran
                            </th>
                        </tr>
                    </thead>

                    <tbody class="divide-y divide-gray-100">

                        <?php $__empty_1 = true; $__currentLoopData = $data; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $index => $row): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?>

                            <?php
                                if ($row->metode_bayar === 'COD') {
                                    $statusTersimpan = ['Belum Bayar', 'Pembayaran Berhasil'];
                                } elseif ($row->metode_bayar === 'Transfer') {
                                    $statusTersimpan = ['Menunggu Pembayaran', 'Pembayaran Berhasil'];
                                } else {
                                    $statusTersimpan = [];
                                }

                                $statusBerhasil = $row->status_pembayaran === 'Pembayaran Berhasil';

                                $statusValid = in_array($row->status_pembayaran, $statusTersimpan, true);

                                $statusTerkunci = $statusBerhasil || !$statusValid || empty($statusTersimpan);
                            ?>

                            <tr class="hover:bg-orange-50/30 transition-colors">

                                <!-- Nomor -->
                                <td class="px-5 py-4 text-center text-gray-400 font-medium">
                                    <?php echo e($index + 1); ?>

                                </td>

                                <!-- Produk -->
                                <td class="px-5 py-4">
                                    <p class="font-semibold text-gray-800">
                                        <?php echo e($row->nama_produk); ?>

                                    </p>
                                    <p class="text-xs text-gray-400 mt-1">
                                        Pesanan #<?php echo e($row->id_pesanan); ?>

                                    </p>
                                </td>

                                <!-- Pembeli -->
                                <td class="px-5 py-4">
                                    <div class="flex items-center gap-2.5">
                                        <div
                                            class="w-8 h-8 rounded-full bg-orange-50 text-orange-600 flex items-center justify-center text-xs font-bold shrink-0">
                                            <?php echo e(strtoupper(substr($row->nama_pembeli, 0, 1))); ?>

                                        </div>

                                        <span class="font-medium text-gray-700">
                                            <?php echo e($row->nama_pembeli); ?>

                                        </span>
                                    </div>
                                </td>

                                <!-- Total Harga -->
                                <td class="px-5 py-4">
                                    <span class="font-bold text-gray-800 whitespace-nowrap">
                                        Rp<?php echo e(number_format($row->total_harga, 0, ',', '.')); ?>

                                    </span>
                                </td>

                                <!-- Metode Pembayaran -->
                                <td class="px-5 py-4">
                                    <span
                                        class="inline-flex items-center px-2.5 py-1 rounded-md bg-gray-100 text-gray-600 text-xs font-semibold">
                                        <?php echo e($row->metode_bayar ?? 'Tidak tersedia'); ?>

                                    </span>
                                </td>

                                <!-- Status Pembayaran -->
                                <td class="px-5 py-4">

                                    <form action="<?php echo e(route('pembayaran.update')); ?>" method="POST">
                                        <?php echo csrf_field(); ?>

                                        <input type="hidden" name="id_pesanan" value="<?php echo e($row->id_pesanan); ?>">

                                        <select name="status_pembayaran" onchange="this.form.submit()"
                                            <?php if($statusTerkunci): echo 'disabled'; endif; ?>
                                            class="payment-select block w-full px-3 py-2 text-xs font-semibold border rounded-lg
                                            <?php echo e($statusBerhasil
                                                ? 'bg-green-50 border-green-200 text-green-700'
                                                : 'bg-yellow-50 border-yellow-200 text-yellow-700'); ?>

                                            <?php echo e($statusTerkunci ? 'opacity-100' : 'cursor-pointer hover:border-orange-400'); ?>">

                                            <?php if($row->status_pembayaran && !$statusValid): ?>
                                                <option value="<?php echo e($row->status_pembayaran); ?>" selected>
                                                    <?php echo e($row->status_pembayaran); ?>

                                                </option>
                                            <?php endif; ?>

                                            <?php $__currentLoopData = $statusTersimpan; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $status): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                                <option value="<?php echo e($status); ?>"
                                                    <?php echo e($row->status_pembayaran === $status ? 'selected' : ''); ?>>
                                                    <?php echo e($status); ?>

                                                </option>
                                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>

                                        </select>

                                        <?php if($statusBerhasil): ?>
                                            <p class="text-xs text-green-600 mt-1.5">
                                                Status telah dikunci
                                            </p>
                                        <?php elseif(!$statusValid): ?>
                                            <p class="text-xs text-red-500 mt-1.5">
                                                Status tidak valid
                                            </p>
                                        <?php endif; ?>

                                    </form>

                                </td>

                            </tr>

                        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?>

                            <tr>
                                <td colspan="6" class="px-5 py-16 text-center">
                                    <div class="flex flex-col items-center">
                                        <i class="fa-solid fa-receipt text-3xl text-gray-300 mb-3"></i>
                                        <p class="text-sm font-semibold text-gray-600">
                                            Belum ada data pembayaran
                                        </p>
                                        <p class="text-xs text-gray-400 mt-1">
                                            Data transaksi akan ditampilkan di halaman ini.
                                        </p>
                                    </div>
                                </td>
                            </tr>

                        <?php endif; ?>

                    </tbody>

                </table>

            </div>
        </div>

        <p class="text-center text-xs text-gray-400 mt-6">
            PandCraft Management System
        </p>

    </div>

</body>

</html>
<?php /**PATH C:\xampp\htdocs\FP_WEB_PANDCRAFT\resources\views/owner/kelola_pembayaran.blade.php ENDPATH**/ ?>