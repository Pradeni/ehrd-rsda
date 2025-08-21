<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        .bottom-navbar {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background-color: #f8f9fa;
            border-top: 1px solid #ddd;
            display: flex;
            justify-content: space-around;
            padding: 10px 0;
            z-index: 1000;
        }
        .bottom-navbar a {
            text-decoration: none;
            color: #6c757d;
            font-size: 12px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .bottom-navbar a.active {
            color: #007bff;
        }
        .bottom-navbar i {
            font-size: 20px;
        }
    </style>
</head>
<body>

<div class="navbar-content scroll-div">
    <div class="">
        <div class="main-menu-header">
            <?php if ((session()->get('level')) == 1 || (session()->get('level')) == 5 || (session()->get('level')) == 6) { ?>
                <img class="img-radius" src="<?=base_url()?>/image/<?= fotoadmin(session()->get('id_user')) ?>" alt="User-Profile-Image">
            <?php } else { ?>
                <img class="rounded-lg img-crop" src="<?=base_url()?>/image/<?= foto(session()->get('id_user')) ?>" alt="User Profile">
            <?php } ?>
            <div class="user-details">
                <div id="more-details"> <?=session()->get('nama');?> <i class="fa fa-caret-down"></i></div>
            </div>
        </div>
        <div class="collapse" id="nav-user-link">
            <ul class="list-unstyled">
                <?php if ((session()->get('level')) != 1) { ?>
                    <li class="list-group-item"><a href="<?= base_url('Profile'); ?>"><i class="feather icon-user m-r-5"></i>View Profile</a></li>
                <?php } ?>
                <li class="list-group-item"><a href="<?= base_url('Cpanel/logout'); ?>"><i class="feather icon-log-out m-r-5"></i>Logout</a></li>
            </ul>
        </div>
    </div>
</div>

<!-- Bottom Navbar -->
<div class="bottom-navbar">
    <a href="<?= base_url('Dashboard'); ?>" class="nav-item <?php echo ($activePage == 'dashboard') ? 'active' : ''; ?>">
        <i class="fas fa-home"></i>
        <span>Home</span>
    </a>
    <a href="<?= base_url('Pengajuanijin'); ?>" class="nav-item <?php echo ($activePage == 'izin') ? 'active' : ''; ?>">
        <i class="fas fa-user-clock"></i>
        <span>Izin</span>
    </a>
    <a href="<?= base_url('Pengajuancuti'); ?>" class="nav-item <?php echo ($activePage == 'cuti') ? 'active' : ''; ?>">
        <i class="fas fa-calendar-alt"></i>
        <span>Cuti</span>
    </a>
    <a href="<?= base_url('Pengajuanlembur'); ?>" class="nav-item <?php echo ($activePage == 'lembur') ? 'active' : ''; ?>">
        <i class="fas fa-business-time"></i>
        <span>Lembur</span>
    </a>
    <a href="<?= base_url('Profile'); ?>" class="nav-item <?php echo ($activePage == 'profil') ? 'active' : ''; ?>">
        <i class="fas fa-user"></i>
        <span>Profil</span>
    </a>
</div>

</body>
</html>
