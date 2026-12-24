<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Gestion du parc informatique</title>
    <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
</head>

<body>
<div class="login-page">

    <section class="brand-panel">
        <h1>Gestion du<br>parc informatique</h1>
        <p>Suivez le matériel, le stock et les retours au même endroit.</p>
    </section>

    <main class="form-panel">
        <form id="kc-register-form" class="login-card" action="${url.registrationAction}" method="post">
            <h2>Créer un compte</h2>

            <#if message?has_content>
                <div class="alert alert-${message.type}">
                    ${kcSanitize(message.summary)?no_esc}
                </div>
            </#if>

            <div class="name-row">
                <div class="form-group">
                    <label for="firstName">Prénom</label>
                    <input id="firstName" name="firstName" type="text"
                           value="${(register.formData.firstName!'')}"
                           autocomplete="given-name" autofocus required>
                    <#if messagesPerField.existsError('firstName')>
                        <span class="field-error">${kcSanitize(messagesPerField.get('firstName'))?no_esc}</span>
                    </#if>
                </div>

                <div class="form-group">
                    <label for="lastName">Nom</label>
                    <input id="lastName" name="lastName" type="text"
                           value="${(register.formData.lastName!'')}"
                           autocomplete="family-name" required>
                    <#if messagesPerField.existsError('lastName')>
                        <span class="field-error">${kcSanitize(messagesPerField.get('lastName'))?no_esc}</span>
                    </#if>
                </div>
            </div>

            <div class="form-group">
                <label for="email">E-mail</label>
                <input id="email" name="email" type="email"
                       value="${(register.formData.email!'')}"
                       placeholder="Saisissez votre e-mail"
                       autocomplete="email" required>
                <#if messagesPerField.existsError('email')>
                    <span class="field-error">${kcSanitize(messagesPerField.get('email'))?no_esc}</span>
                </#if>
            </div>

            <#if !realm.registrationEmailAsUsername>
                <div class="form-group">
                    <label for="username">Nom d’utilisateur</label>
                    <input id="username" name="username" type="text"
                           value="${(register.formData.username!'')}"
                           autocomplete="username" required>
                    <#if messagesPerField.existsError('username')>
                        <span class="field-error">${kcSanitize(messagesPerField.get('username'))?no_esc}</span>
                    </#if>
                </div>
            </#if>

            <div class="form-group">
                <label for="password">Mot de passe</label>
                <input id="password" name="password" type="password"
                       placeholder="Choisissez un mot de passe"
                       autocomplete="new-password" required>
                <#if messagesPerField.existsError('password')>
                    <span class="field-error">${kcSanitize(messagesPerField.get('password'))?no_esc}</span>
                </#if>
            </div>

            <div class="form-group">
                <label for="password-confirm">Confirmer le mot de passe</label>
                <input id="password-confirm" name="password-confirm" type="password"
                       placeholder="Confirmez votre mot de passe"
                       autocomplete="new-password" required>
                <#if messagesPerField.existsError('password-confirm')>
                    <span class="field-error">${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}</span>
                </#if>
            </div>

            <button class="btn-login" type="submit">S’inscrire</button>

            <p class="register-link">
                Déjà un compte ? <a href="${url.loginUrl}">Se connecter</a>
            </p>
        </form>
    </main>

</div>
</body>
</html>