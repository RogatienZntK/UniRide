<!DOCTYPE html>
<html lang="fr">

<head>

    <!-- Encodage -->
    <meta charset="UTF-8">

    <!-- Responsive -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- SEO -->
    <title>
        <?= isset($pageTitle)
            ? $pageTitle . ' | LYS BLANC SOLUTIONS'
            : 'LYS BLANC SOLUTIONS - Agence Digitale au Bénin'; ?>
    </title>

    <meta name="description"
        content="<?= isset($pageDescription)
            ? $pageDescription
            : 'LYS BLANC SOLUTIONS accompagne entreprises, ONG et personnalités à développer leur visibilité grâce au digital.'; ?>">

    <meta name="keywords"
        content="Agence digitale, communication digitale, ONG, création contenu, Facebook Ads, TikTok Ads, formation digitale, Bénin">

    <meta name="author"
        content="LYS BLANC SOLUTIONS">

    <!-- Open Graph Facebook -->
    <meta property="og:type" content="website">

    <meta property="og:title"
        content="<?= isset($pageTitle)
            ? $pageTitle
            : 'LYS BLANC SOLUTIONS'; ?>">

    <meta property="og:description"
        content="Votre partenaire digital au Bénin">

    <meta property="og:image"
        content="assets/images/og-image.jpg">

    <meta property="og:url"
        content="https://www.lysblancsolutions.com">

    <!-- Favicon -->
    <link rel="icon"
        type="image/png"
        href="assets/images/favicon.png">

    <!-- Google Fonts -->
    <link rel="preconnect"
        href="https://fonts.googleapis.com">

    <link rel="preconnect"
        href="https://fonts.gstatic.com"
        crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
        rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

    <!-- AOS Animation -->
    <link rel="stylesheet"
        href="https://unpkg.com/aos@2.3.4/dist/aos.css">

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Configuration Tailwind -->
    <script>
        tailwind.config = {
            theme: {
                extend: {

                    colors: {

                        primary: '#072C78',
                        secondary: '#D9A32B',
                        dark: '#0F172A',
                        light: '#F8FAFC',

                    },

                    fontFamily: {

                        poppins: ['Poppins', 'sans-serif']

                    }

                }
            }
        }
    </script>

    <!-- Styles personnalisés -->
    <link rel="stylesheet"
        href="assets/css/style.css">

</head>

<body class="font-poppins bg-white text-slate-800 antialiased">