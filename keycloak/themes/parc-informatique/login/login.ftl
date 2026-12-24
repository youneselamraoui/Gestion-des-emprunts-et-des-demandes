<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - Gestion du parc informatique</title>
    <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
</head>

<body>
<div class="login-page">

    <section class="brand-panel">
        <h1>Gestion du<br>parc informatique</h1>
        <p>Suivez le matériel, le stock et les retours au même endroit.</p>
    </section>

    <main class="form-panel">
        <form id="kc-form-login" class="login-card" action="${url.loginAction}" method="post">
            <h2>Bon retour</h2>

            <#if message?has_content>
                <div class="alert alert-${message.type}">
                    ${kcSanitize(message.summary)?no_esc}
                </div>
            </#if>

            <div class="form-group">
                <label for="username">E-mail</label>
                <input id="username" name="username" type="text"
                       value="${(login.username!'')}"
                       placeholder="Saisissez votre e-mail"
                       autocomplete="username" autofocus required>
            </div>

            <div class="form-group">
                <label for="password">Mot de passe</label>
                <input id="password" name="password" type="password"
                       placeholder="Saisissez votre mot de passe"
                       autocomplete="current-password" required>
            </div>

            <#if realm.resetPasswordAllowed>
                <div class="forgot-password">
                    <a href="${url.loginResetCredentialsUrl}">Mot de passe oublié ?</a>
                </div>
            </#if>

            <button id="kc-login" class="btn-login" type="submit">Se connecter</button>

            <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
                <p class="register-link">
                    Pas de compte ? <a href="${url.registrationUrl}">S’inscrire</a>
                </p>
            </#if>
        </form>
    </main>

</div>

<script>
    document.getElementById("kc-form-login").addEventListener("submit", function () {
        document.getElementById("kc-login").disabled = true;
    });
</script>
</body>
</html>