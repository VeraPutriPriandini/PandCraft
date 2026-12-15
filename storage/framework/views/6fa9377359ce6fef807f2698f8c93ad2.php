<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - PandCraft</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

    <div class="flex justify-between items-center px-5 md:px-10 py-5 bg-white shadow">

        <h1 class="text-2xl font-bold text-green-500">
            Checkout
        </h1>

        <a href="<?php echo e(url('/pembeli/katalog')); ?>"
            class="bg-gray-500 hover:bg-gray-600 text-white px-4 py-2 rounded-lg text-sm">
            Kembali
        </a>

    </div>

    <?php
        $namaLama = old('nama', $namaPembeli ?? '');
        $noHpLama = old('no_hp', $noHp ?? '');
        $alamatLama = old('alamat', '');
        $metodeLama = old('metode', 'COD');

        if (!is_string($namaLama)) {
            $namaLama = '';
        }

        if (!is_string($noHpLama)) {
            $noHpLama = '';
        }

        if (!is_string($alamatLama)) {
            $alamatLama = '';
        }

        if (!is_string($metodeLama) || !in_array($metodeLama, ['COD', 'Transfer'], true)) {
            $metodeLama = 'COD';
        }
    ?>

    <div class="max-w-6xl mx-auto mt-10 px-5 grid md:grid-cols-2 gap-10 pb-20">

        <!-- FORM DATA PEMBELI -->
        <div class="bg-white p-6 rounded-xl shadow">

            <h2 class="text-lg font-bold mb-4">
                Data Pembeli
            </h2>

            <form action="<?php echo e(route('proses.pesanan')); ?>" method="POST" id="formCheckout">

                <?php echo csrf_field(); ?>

                <input type="hidden" name="id_produk" value="<?php echo e($produk->id_produk); ?>">
                <input type="hidden" name="jumlah" value="<?php echo e($jumlah); ?>">

                <!-- Pesan Kesalahan -->
                <?php if($errors->any()): ?>
                    <div class="bg-red-100 border border-red-200 text-red-700 p-3 rounded-lg mb-4 text-sm"
                        role="alert">

                        <p class="font-semibold mb-2">
                            Periksa kembali data yang dimasukkan:
                        </p>

                        <ul class="list-disc pl-5 space-y-1">
                            <?php $__currentLoopData = $errors->all(); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $error): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                <li><?php echo e($error); ?></li>
                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                        </ul>

                    </div>
                <?php endif; ?>

                <!-- Nama Lengkap -->
                <label for="nama" class="text-sm font-medium">
                    Nama Lengkap
                </label>

                <input type="text" id="nama" name="nama" value="<?php echo e($namaLama); ?>" required minlength="1"
                    maxlength="50" autocomplete="name" placeholder="Masukkan nama lengkap"
                    class="w-full border p-2 rounded mb-1 focus:ring-2 focus:ring-green-400 outline-none">

                <?php $__errorArgs = ['nama'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?>
                    <p class="text-xs text-red-600 mb-3" role="alert">
                        <?php echo e($message); ?>

                    </p>
                <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?>

                <!-- Nomor HP -->
                <label for="no_hp" class="text-sm font-medium">
                    No HP
                </label>

                <input type="tel" id="no_hp" name="no_hp" value="<?php echo e($noHpLama); ?>" required minlength="10"
                    maxlength="15" pattern="[0-9]{10,15}" inputmode="numeric" autocomplete="tel"
                    placeholder="Contoh: 081234567890"
                    class="w-full border p-2 rounded mb-1 focus:ring-2 focus:ring-green-400 outline-none">

                <p class="text-xs text-gray-500 mb-1">
                    Masukkan 10 sampai 15 digit angka tanpa spasi atau tanda baca.
                </p>

                <?php $__errorArgs = ['no_hp'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?>
                    <p class="text-xs text-red-600 mb-3" role="alert">
                        <?php echo e($message); ?>

                    </p>
                <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?>

                <!-- Alamat -->
                <label for="alamat" class="text-sm font-medium">
                    Alamat Pengiriman
                </label>

                <textarea id="alamat" name="alamat" required minlength="5" maxlength="255" rows="4"
                    autocomplete="street-address" placeholder="Masukkan alamat lengkap pengiriman"
                    class="w-full border p-2 rounded mb-1 focus:ring-2 focus:ring-green-400 outline-none resize-y"><?php echo e($alamatLama); ?></textarea>

                <p class="text-xs text-gray-500 mb-1">
                    Alamat harus terdiri dari 5 sampai 255 karakter.
                </p>

                <?php $__errorArgs = ['alamat'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?>
                    <p class="text-xs text-red-600 mb-3" role="alert">
                        <?php echo e($message); ?>

                    </p>
                <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?>

                <!-- Metode Pembayaran -->
                <h2 class="text-lg font-bold mt-5 mb-3">
                    Pembayaran
                </h2>

                <label for="metode" class="text-sm font-medium">
                    Pilih Metode Pembayaran
                </label>

                <select id="metode" name="metode" required
                    class="w-full border p-2 rounded mb-1 focus:ring-2 focus:ring-green-400 outline-none">

                    <option value="COD" <?php echo e($metodeLama === 'COD' ? 'selected' : ''); ?>>
                        COD (Bayar di Tempat)
                    </option>

                    <option value="Transfer" <?php echo e($metodeLama === 'Transfer' ? 'selected' : ''); ?>>
                        Transfer Bank
                    </option>

                </select>

                <?php $__errorArgs = ['metode'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?>
                    <p class="text-xs text-red-600 mb-3" role="alert">
                        <?php echo e($message); ?>

                    </p>
                <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?>

                <!-- Tombol Submit -->
                <button type="submit"
                    class="w-full mt-4 bg-orange-500 hover:bg-orange-600 text-white py-3 rounded-lg font-semibold transition-colors">

                    Bayar Sekarang

                </button>

            </form>

        </div>

        <!-- RINGKASAN PESANAN -->
        <div class="bg-white p-6 rounded-xl shadow self-start">

            <h2 class="text-lg font-bold mb-4">
                Ringkasan Pesanan
            </h2>

            <div class="flex items-center gap-4 mb-4">

                <?php if(!empty($produk->gambar)): ?>
                    <img src="<?php echo e(asset('gambar_produk/' . $produk->gambar)); ?>" alt="<?php echo e($produk->nama_produk); ?>"
                        class="w-20 h-20 object-cover rounded shadow-sm">
                <?php else: ?>
                    <div class="w-20 h-20 bg-gray-100 rounded shadow-sm flex items-center justify-center text-gray-400">
                        <span class="text-xs">Tidak ada foto</span>
                    </div>
                <?php endif; ?>

                <div class="min-w-0">
                    <p class="font-semibold break-words">
                        <?php echo e($produk->nama_produk); ?>

                    </p>

                    <p class="text-sm text-gray-500">
                        Qty: <?php echo e($jumlah); ?>

                    </p>
                </div>

                <div class="ml-auto font-semibold whitespace-nowrap">
                    Rp <?php echo e(number_format((float) $produk->harga, 0, ',', '.')); ?>

                </div>

            </div>

            <hr class="my-4">

            <!-- Subtotal -->
            <div class="flex justify-between text-sm mb-2">

                <span>Subtotal</span>

                <span>
                    Rp <?php echo e(number_format((float) $subtotal, 0, ',', '.')); ?>

                </span>

            </div>

            <!-- Ongkir -->
            <div class="flex justify-between text-sm mb-2">

                <span>Ongkir</span>

                <span>
                    Rp <?php echo e(number_format((float) $ongkir, 0, ',', '.')); ?>

                </span>

            </div>

            <hr class="my-3 border-dashed">

            <!-- Total -->
            <div class="flex justify-between text-lg font-bold">

                <span>Total</span>

                <span class="text-orange-500">
                    Rp <?php echo e(number_format((float) $total, 0, ',', '.')); ?>

                </span>

            </div>

            <p class="text-xs text-gray-400 mt-4">
                Pastikan data penerima dan alamat pengiriman sudah benar sebelum melanjutkan pesanan.
            </p>

        </div>

    </div>

</body>

</html>
<?php /**PATH C:\xampp\htdocs\FP_WEB_PANDCRAFT\resources\views/pembeli/checkout.blade.php ENDPATH**/ ?>