<!-- [ auth-signin ] start -->
<div class="auth-wrapper" style="background: linear-gradient(135deg, #a8e063, #56ab2f); min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 20px;">
    <div class="auth-content" style="width: 100%; max-width: 400px;">
        <div class="card shadow-lg" style="border-radius: 15px; background-color: #ffffff;">
            <div class="row align-items-center text-center">
                <div class="col-md-12">
                    <div class="card-body">
                        <?php if(session()->get('error')) : ?>
                            <div class="alert alert-danger" role="alert" style="border-radius: 10px;">
                                <h4 class="alert-heading">Login Gagal!</h4>
                                <p><?= session()->get('error'); ?></p>
                            </div>
                        <?php endif; ?>

                        <?php if(session()->get('errorpass')) : ?>
                            <div class="alert alert-danger" role="alert" style="border-radius: 10px;">
                                <h4 class="alert-heading">Login Gagal!</h4>
                                <p><?= session()->get('errorpass'); ?></p>
                            </div>
                        <?php endif; ?>

                        <!-- Logo responsif -->
                        <img src="<?= base_url() ?>/image/<?= logo() ?>" alt="Logo" style="max-width: 230px; height: auto; margin-bottom: 20px;">
                        <h4 class="mb-3 f-w-400" style="font-weight: bold; color: #343a40;">Selamat Datang</h4>
                        <p class="mb-4" style="color: #6c757d;">Silakan masuk ke akun Anda</p>

                        <form class="pt-3" action="<?= base_url('Cpanel/process'); ?>" method="post">
                            <div class="form-group mb-3">
                                <label class="floating-label" style="font-weight: 500; color: #6c757d;">Username</label>
                                <input type="text" class="form-control" name="email" placeholder="Masukan Username" style="border-radius: 5px;" required>
                            </div>
                            <div class="form-group mb-4">
                                <label class="floating-label" style="font-weight: 500; color: #6c757d;">Password</label>
                                <input type="password" class="form-control" name="password" placeholder="Masukan Password" style="border-radius: 5px;" required>
                            </div>

                            <button class="btn btn-block mb-4" style="background-color: #56ab2f; color: #ffffff; border-radius: 10px; font-weight: bold; border: none;">Masuk</button>
                        </form>

                        <p class="text-muted mt-4" style="font-size: 14px;">Lupa Password? Silakan Hubungi IT.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- [ auth-signin ] end -->
