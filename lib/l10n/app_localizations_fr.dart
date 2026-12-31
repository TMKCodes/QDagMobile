// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get account => 'Compte';

  @override
  String get accounts => 'Comptes';

  @override
  String get ackBackedUp =>
      'Êtes-vous sûr de bien avoir correctement sauvegardé votre phrase secrète ?';

  @override
  String get add => 'Ajouter';

  @override
  String get addAccount => 'Ajouter un compte';

  @override
  String get addContact => 'Ajouter un contact';

  @override
  String get addNode => 'Ajouter un nœud';

  @override
  String get addNodeFailed => 'Échec de l\'ajout du nœud QuantumDAG';

  @override
  String addNodeFailedMessage(String error) {
    return 'Erreur: $error';
  }

  @override
  String get addNodeSuccess => 'Nœud ajouté avec succès';

  @override
  String get addingNodeMessage =>
      'Veuillez patienter pendant que le nœud est contacté';

  @override
  String get addingNodeTitle => 'Ajout du nœud en cours';

  @override
  String get address => 'Adresse';

  @override
  String get addressCopied => 'Adresse copiée';

  @override
  String get addressCopiedFailed => 'La copie de l\'adresse à échoué';

  @override
  String get addressHint => 'Entrez une adresse';

  @override
  String get addressMising => 'Veuillez entrer une adresse de destination';

  @override
  String get addressShare => 'Partager l\'adresse';

  @override
  String get qdagUriCopied => 'URI QuantumDAG copiée';

  @override
  String get qdagUriCopyFailed => 'Échec de la copie de l\'URI QuantumDAG';

  @override
  String get advancedHeader => 'Avancé';

  @override
  String get amount => 'Montant';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Montant $amount $coin';
  }

  @override
  String get amountMissing => 'Veuillez entrer un montant';

  @override
  String get amountZero => 'Le montant ne peut pas être nul';

  @override
  String get areYouSure => 'Êtes-vous sûr ?';

  @override
  String get authBiometricMessage =>
      'Authentifiez-vous pour ajouter un portefeuille';

  @override
  String get authMethod => 'Méthode d’authentification';

  @override
  String get authPinMessage =>
      'Entrez votre code PIN pour ajouter un portefeuille';

  @override
  String get autoLockHeader => 'Verrouillage automatique';

  @override
  String get available => 'Disponible';

  @override
  String get backupConfirmButton => 'Je l\'ai sauvegardé';

  @override
  String get backupSecretPhrase => 'Sauvegarder la phrase secrète';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biométrie';

  @override
  String get blockExplorer => 'Explorateur de blocs';

  @override
  String get cancel => 'Annuler';

  @override
  String get change => 'Changer';

  @override
  String get changeAddress => 'Adresse';

  @override
  String get changeAddressCopied => 'Adresse copiée';

  @override
  String get changeIndex => 'Changer l\'index';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Changer $addressIndex';
  }

  @override
  String get checkCameraPermission =>
      'Merci de vérifier les permissions de l\'appareil photo';

  @override
  String get clipboardEmpty => 'Le presse-papier est vide';

  @override
  String get close => 'Fermer';

  @override
  String get confirm => 'Confirmer';

  @override
  String get confirmPasswordHint => 'Confirmer le mot de passe';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmations';
  }

  @override
  String get confirmed => 'confirmé';

  @override
  String get confirming => 'en cours de confirmation';

  @override
  String contactAdded(String contactName) {
    return '$contactName a été ajouté aux contacts !';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adresse copiée';
  }

  @override
  String get contactExists => 'Ce contact existe déjà';

  @override
  String get contactHeader => 'Contact';

  @override
  String get contactInvalid => 'Nom du contact erroné';

  @override
  String get contactNameHint => 'Entrez un nom @';

  @override
  String get contactNameMissing => 'Choisir un nom pour ce contact';

  @override
  String contactRemoved(String contactName) {
    return '$contactName a été supprimé de vos contacts !';
  }

  @override
  String get contactsHeader => 'Contacts';

  @override
  String get contactsImportErr => 'Échec de l\'importation des contacts';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Import de $noContacts contacts réussi';
  }

  @override
  String get copied => 'Copié';

  @override
  String get copy => 'Copier';

  @override
  String get copyAddress => 'Copier l’adresse';

  @override
  String get copyErrorButton => 'Erreur de copie';

  @override
  String get createAPasswordHeader => 'Créer un mot de passe.';

  @override
  String get createPasswordFirstParagraph =>
      'Vous pouvez créer un mot de passe pour améliorer la sécurité de votre portefeuille.';

  @override
  String get createPasswordHint => 'Créer un mot de passe';

  @override
  String get createPasswordSecondParagraph =>
      'Le mot de passe est optionnel, votre portefeuille sera néanmoins protégé par votre code PIN ou vos données biométriques.';

  @override
  String get createPasswordSheetHeader => 'Créer';

  @override
  String get currency => 'Devise';

  @override
  String get defaultAccountName => 'Adresse 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Adresse de réception $addressIndex';
  }

  @override
  String get defaultWalletName => 'Mon portefeuille';

  @override
  String get disablePasswordSheetHeader => 'Désactiver';

  @override
  String get disablePasswordSuccess => 'Mot de passe désactivé';

  @override
  String get disableWalletPassword =>
      'Désactiver le mot de passe du portefeuille';

  @override
  String get doContinue => 'Continuer';

  @override
  String get dontShowAgain => 'Ne plus afficher';

  @override
  String get emptyCardIntroUtxos =>
      'Ceci est l\'onglet des UTXOs. Tous les UTXOs de votre portefeuille apparaîtront ici';

  @override
  String get emptyResult => 'Résultat vide';

  @override
  String get emptyWalletName => 'Le nom du portefeuille ne peut pas être vide';

  @override
  String get encryptionFailedError =>
      'La définition du mot de passe de portefeuille à échouée';

  @override
  String get enterAddress => 'Entrez l’adresse';

  @override
  String get enterAmount => 'Entrez le montant';

  @override
  String get enterNote => 'Entrez une note';

  @override
  String get enterPasswordHint => 'Entrez votre mot de passe';

  @override
  String get errorMessageCopied =>
      'Le message d\'erreur à été copié dans le presse-papier';

  @override
  String get exampleCardIntro =>
      'Ceci est le volet de transactions. Lorsque vous recevrez ou enverrez des QDAG, les transactions apparaîtront ici.';

  @override
  String get export => 'Exporter';

  @override
  String get fee => 'Frais';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Frais $amount $coin';
  }

  @override
  String get feeTitle => 'FRAIS';

  @override
  String get fetchingTransactions => 'Récupération des transactions';

  @override
  String get fingerprintSeedBackup =>
      'Veuillez vous authentifier pour sauvegarder la phrase secrète.';

  @override
  String get goBackButton => 'Retour';

  @override
  String get gotItButton => 'J\'ai compris !';

  @override
  String get import => 'Importer';

  @override
  String get importSecretPhrase => 'Importer une phrase secrète';

  @override
  String get importSecretPhraseHint =>
      'Veuillez entrer votre phrase secrète de 24 mots ci-dessous.';

  @override
  String get importSecretPhraseHintCombo =>
      'Veuillez entrer votre phrase secrète de 12 ou 24 mots ci-dessous.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Veuillez entrer votre passe phrase de 12 mots ci-dessous.';

  @override
  String get importWallet => 'Importer un portefeuille';

  @override
  String get importWalletDescription =>
      'Veuillez sélectionner une option ci-dessous.';

  @override
  String get instantly => 'Instantanément';

  @override
  String get insufficientBalance => 'Solde insuffisant';

  @override
  String get insufficientBalanceDetails =>
      'Vous n\'avez pas assez de QDAG pour cette transaction';

  @override
  String get invalidAddress => 'L\'adresse saisie est invalide';

  @override
  String get invalidAmount => 'Montant invalide';

  @override
  String get invalidChecksumMessage =>
      'Merci de vérifier que votre phrase secrète\nest correcte !';

  @override
  String get invalidKpubMessage =>
      'Merci de vérifier que la clé publique étendue renseignée soit correcte!';

  @override
  String get invalidDestinationAddress => 'Adresse du destinataire invalide';

  @override
  String get invalidPassword => 'Mot de passe invalide';

  @override
  String get qdagMobile => 'Portefeuille QuantumDAG Mobile';

  @override
  String get language => 'Langue';

  @override
  String get loadingTransactions => 'Chargement des transactions...';

  @override
  String get lockAppSetting => 'S\'authentifier au démarrage';

  @override
  String get locked => 'Verrouillé';

  @override
  String get loggingOutMessage => 'Déconnexion...';

  @override
  String get logout => 'Déconnexion';

  @override
  String get logoutDialogContent =>
      'Êtes-vous sur de vouloir vous déconnecter de ce portefeuille ?';

  @override
  String get logoutOrSwitchWallet => 'Déconnecter / Changer de portefeuille';

  @override
  String get manage => 'Gérer';

  @override
  String get manualEntry => 'Saisie manuelle';

  @override
  String get networkHeader => 'Réseau';

  @override
  String get newAddress => 'Ajouter une nouvelle adresse';

  @override
  String get newWallet => 'Nouveau portefeuille';

  @override
  String get nextButton => 'Suivant';

  @override
  String get no => 'Non';

  @override
  String get noContactsExport => 'Il n’y a pas de contacts à exporter';

  @override
  String get noContactsImport => 'Aucun nouveau contact à importer';

  @override
  String get noQrCodeFound => 'QR Code introuvable';

  @override
  String get noSkipButton => 'Passer';

  @override
  String get noUppercase => 'NON';

  @override
  String get nodeAddress => 'Nœud QuantumDAG';

  @override
  String get nodeDeleteMessage => 'Êtes-vous sûr de vouloir supprimer ?';

  @override
  String get nodeDeleteTitle =>
      'Supprimer la configuration du nœud QuantumDAG ?';

  @override
  String get nodeNameEmpty => 'Le nom du nœud ne peux pas être vide';

  @override
  String get nodeNameHint => 'Entrez un nom de nœud';

  @override
  String get nodeUrlHint => 'Entrez une URL de nœud';

  @override
  String get nodeUrlInvalid => 'URL du nœud invalide';

  @override
  String get nodesSheetTitle => 'Nœuds QuantumDAG';

  @override
  String get off => 'Désactivé';

  @override
  String get on => 'Activé';

  @override
  String get paperWallet => 'Portefeuille papier';

  @override
  String get passwordBlank => 'Le mot de passe ne peut être vide';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Vous n\'aurez plus besoin de mot de passe pour ouvrir ce portefeuille.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Ce mot passe vous sera demandé pour ouvrir ce portefeuille.';

  @override
  String get passwordsDontMatch => 'Les mots de passe sont différents';

  @override
  String get pasteMnemonicError =>
      'Le contenu du presse-papier n\'est pas une phrase secrète valide';

  @override
  String get pending => 'En attente';

  @override
  String get pinConfirmError => 'Les PINs ne correspondent pas';

  @override
  String get pinConfirmTitle => 'Confirmer votre code PIN';

  @override
  String get pinCreateTitle => 'Créer un code PIN à 6 chiffres';

  @override
  String get pinEnterTitle => 'Entrez le code PIN';

  @override
  String get pinInvalid => 'Code PIN saisi invalide';

  @override
  String get pinMethod => 'Code PIN';

  @override
  String get pinSeedBackup =>
      'Entrez le code PIN pour voir votre phrase secrète';

  @override
  String get preferences => 'Préférences';

  @override
  String get qrInvalidAddress =>
      'Le QR code ne contient pas de d\'adresse valide';

  @override
  String get qrInvalidSeed =>
      'Le QR code ne contient pas de phrase secrète ou de clé privée valide ';

  @override
  String get qrMnemonicError =>
      'Le QR code ne contient pas de phrase secrète valide.';

  @override
  String get receive => 'Recevoir';

  @override
  String get receiveAddress => 'Adresse de réception';

  @override
  String get receiveAddressCopied => 'Adresse de réception copiée';

  @override
  String get receiveIndex => 'Adresse de réception';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Adresse de réception $addressIndex';
  }

  @override
  String get received => 'Reçu';

  @override
  String get removeContact => 'Supprimer le contact';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Êtes vous sûr de vouloir supprimer $contactName?';
  }

  @override
  String get removeWalletAction => 'Supprimer le portefeuille';

  @override
  String get removeWalletBiometricsMessage =>
      'Veuillez vous authentifier pour supprimer le portefeuille';

  @override
  String get removeWalletDetail =>
      'La suppression de ce portefeuille supprimera la phrase secrète et toutes les données liées au portefeuille sur cet appareil. Si la phrase secrète n\'est pas sauvegardée, vous ne pourrez plus jamais accéder à vos fonds.';

  @override
  String get removeWalletPinMessage =>
      'Entrer votre PIN pour supprimer le portefeuille';

  @override
  String get removeWalletReassurance =>
      'Tant que vous avez sauvegardé la phrase secrète, vous n\'avez rien à craindre.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Demander un mot de passe pour ouvrir ce portefeuille ?';

  @override
  String get restartSetupButton => 'Redémarrer la configuration';

  @override
  String get scanQrCode => 'Scanner le QR Code';

  @override
  String get scanQrCodeError => 'Échec de l\'analyse du QR Code';

  @override
  String get secretInfo =>
      'Dans l\'écran suivant, vous verrez votre phrase secrète. Il s\'agit d\'un mot de passe qui permet d\'accéder à vos fonds. Il est crucial que vous le sauvegardiez et que vous ne le partagiez jamais avec qui que ce soit.';

  @override
  String get secretInfoHeader => 'La sécurité avant tout !';

  @override
  String get secretPhrase => 'Phrase secrète';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Si vous perdez votre appareil ou désinstallez l\'application, vous aurez besoin de votre phrase secrète pour restaurer votre portefeuille !';

  @override
  String get securityHeader => 'Sécurité';

  @override
  String get securitySettingsBiometrics =>
      'Authenticate to Access Security Settings';

  @override
  String get securitySettingsPin => 'Enter PIN to Access Security Settings';

  @override
  String get seed => 'Phrase secrète';

  @override
  String get signMessage => 'Sign Message';

  @override
  String get signMessageCopySignature => 'Copy Signature';

  @override
  String get signMessageDescription =>
      'Sign a message with one of your wallet addresses';

  @override
  String get signMessageHint => 'Enter a message to sign';

  @override
  String get signMessageSignatureCopied => 'Signature Copied';

  @override
  String get signMessageSigned => 'Message Signed';

  @override
  String get signMessageTooLong => 'Message is too long';

  @override
  String get seedInvalid => 'La phrase secrète est invalide';

  @override
  String get send => 'Envoyer';

  @override
  String get sendConfirm => 'Envoyer';

  @override
  String get sendError => 'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get sendNote => 'NOTE';

  @override
  String get sendToAddressTitle => 'Vers';

  @override
  String get sendTxProgressDescription =>
      'Veuillez patienter pendant l\'envoi de la transaction';

  @override
  String get sendTxProgressTitle => 'Transaction en cours';

  @override
  String get sending => 'Envoyer';

  @override
  String get sent => 'Envoyé';

  @override
  String get sentTo => 'Envoyé à';

  @override
  String get setPassword => 'Définir le mot de passe';

  @override
  String get setPasswordSuccess => 'Mot de passe activé';

  @override
  String get setWalletPassword => 'Définir un mot de passe';

  @override
  String get settingsHeader => 'Réglages';

  @override
  String get settingsTransfer => 'Charger depuis un portefeuille papier';

  @override
  String get setupFailedMessage => 'Une erreur est survenue';

  @override
  String get shareQdagMobile => 'Partager QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject =>
      'Découvrez le portefeuille QuantumDAG Mobile';

  @override
  String get shareQdagMobileText =>
      'Découvrez QuantumDAG Mobile - Le portefeuille mobile de QuantumDAG.\nQdag.io';

  @override
  String get somethingWentWrong => 'Une erreur est survenue';

  @override
  String get systemDefault => 'Paramètres par défaut';

  @override
  String get tapToHide => 'Taper pour masquer';

  @override
  String get tapToReveal => 'Taper pour afficher';

  @override
  String get themeDark => 'Thème sombre';

  @override
  String get themeHeader => 'Thème';

  @override
  String get themeLight => 'Thème clair';

  @override
  String get thisWallet => '#Ce portefeuille';

  @override
  String get to => 'Vers';

  @override
  String get toAddress => 'Vers l\'adresse';

  @override
  String get tooManyFailedAttempts =>
      'Trop de tentatives de déverrouillage infructueuses.';

  @override
  String get totalValue => 'Valeur totale';

  @override
  String get transactionId => 'ID de transaction';

  @override
  String get transactionsUppercase => 'TRANSACTIONS';

  @override
  String get transfer => 'Transférer';

  @override
  String get transferClose => 'Appuyez n’importe où afin de fermer ce volet.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG ont été transférés avec succès vers votre portefeuille QuantumDAG Mobile.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Un portefeuille avec un solde de $amount QDAG a été détecté.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Appuyez sur confirmer pour transférer les fonds.\n';

  @override
  String get transferConfirmInfoThird =>
      'Le transfert peut prendre quelques secondes.';

  @override
  String get transferError =>
      'Une erreur s’est produite durant le transfert. Veuillez réessayer plus tard.';

  @override
  String get transferHeader => 'Transférer les fonds';

  @override
  String transferIntro(String button) {
    return 'Transférer le contenu d\'un portefeuille papier vers votre portefeuille QuantumDAG Mobile.\n\nAppuyer sur le bouton \"$button\" pour commencer.';
  }

  @override
  String get transferLoading => 'Transfert en cours';

  @override
  String get transferManualHint =>
      'Merci d\'entrer votre phrase secrète ci-dessous.';

  @override
  String get transferNoFunds => 'Cette phrase secrète ne contient pas de QDAG';

  @override
  String get transferQrScanError =>
      'Ce QR code ne contient pas de phrase secrète valide.';

  @override
  String get transferQrScanHint =>
      'Scanner une phrase secrète\nou une clé privée QuantumDAG';

  @override
  String get unconfirmed => 'non confirmé';

  @override
  String get notAccepted => 'rejeté';

  @override
  String get accepted => 'accepté';

  @override
  String get unknown => 'inconnu';

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get unlockBiometrics =>
      'Authentifiez-vous pour déverrouiller le portefeuille';

  @override
  String get unlockPin =>
      'Entrer votre code PIN pour déverrouiller le portefeuille';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Voir les adresses';

  @override
  String get viewTransaction => 'Voir la transaction';

  @override
  String get walletAddresses => 'Adresses du portefeuille';

  @override
  String get walletAddress => 'Adresse du portefeuille';

  @override
  String get walletName => 'Nom du portefeuille';

  @override
  String get walletNameDescription => 'Entrez un nom pour votre portefeuille';

  @override
  String get walletNameHint => 'Nom du portefeuille';

  @override
  String get walletSetupAddressDiscovery => 'Découverte d\'adresses en cours';

  @override
  String get walletSetupMessage => 'Configuration du portefeuille';

  @override
  String get walletsTitle => 'Portefeuilles';

  @override
  String get warning => 'Attention';

  @override
  String welcomeMessage(String version) {
    return 'Bienvenue !\n\nVoici la version $version de QuantumDAG Mobile - le portefeuille mobile de QuantumDAG !';
  }

  @override
  String get welcomeText =>
      'Bienvenue dans QuantumDAG Mobile. Avant de continuer, veuillez créer un nouveau portefeuille ou en importer un déjà existant.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutes',
      one: '1 minute',
    );
    return 'Après $_temp0';
  }

  @override
  String get yes => 'Oui';

  @override
  String get yesButton => 'Oui';

  @override
  String get yesUppercase => 'OUI';

  @override
  String get nodeNotSyncedException => 'Le nœud n\'est pas synchronisé';

  @override
  String get nodeNoUTXOIndexException => 'Le nœud ne possède pas d\'index UTXO';

  @override
  String get nodeSecureConnection => 'Connexion sécurisée';

  @override
  String get qdagUriInvalid => 'URI QuantumDAG invalide';

  @override
  String get compoundUtxos => 'Combiner les transactions';

  @override
  String get compoundRequired => 'Consolider les petits UTXO';

  @override
  String get compoundRequiredDescription =>
      'Vous avez de nombreux petits UTXO. La consolidation les regroupera en moins d’UTXO plus grands afin d’accélérer vos envois et, potentiellement, de réduire les frais. Cette opération crée une ou plusieurs transactions et entraînera des frais de réseau.';

  @override
  String get compoundUtxosDescription => 'Combiner plusieurs UTXOs en un seul';

  @override
  String get compoundUtxosConfirmation => 'Combiner les transactions ?';

  @override
  String get compoundingUtxos => 'Combinaison des transactions en cours';

  @override
  String get compoundingMessage => 'Veuillez patienter...';

  @override
  String get compoundSuccess => 'Combinaison réussie';

  @override
  String get compoundFailure => 'La combinaison des transactions à échoué';

  @override
  String get compoundTooFewUtxos => 'Un minimum de 2 UTXOs sont nécéssaires';

  @override
  String get balance => 'Solde';

  @override
  String get maxSend => 'Envoyer le maximum';

  @override
  String get compoundUppercased => 'COMBINER';

  @override
  String get closeUppercased => 'FERMER';

  @override
  String get scanMoreAddresses => 'Scanner pour trouver plus d\'adresses';

  @override
  String get addressDiscovery => 'Découverte d\'adresses';

  @override
  String get scanningTitle => 'Scan en cours';

  @override
  String get scanningDescription => 'Scan de nouvelles adresses...';

  @override
  String get scanMore => 'SCANNER PLUS';

  @override
  String get scanFailedMessage =>
      'Scan échoué, merci d\'essayer à nouveau plus tard';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Actuel';

  @override
  String get scannedIndex => 'Scanné';

  @override
  String get newIndex => 'Nouveau';

  @override
  String get addressFilterDialogTitle => 'Filtrer l\'adresse';

  @override
  String get addressFilterDialogOptionAllAddresses =>
      'Voir toutes les adresses';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Voir les adresses avec un solde';

  @override
  String get importOption24WordsTitle =>
      'Importer une phrase secrète de 24 mots';

  @override
  String get importOption24WordsDescription =>
      'Compatible avec le portefeuille CLI et Ledger';

  @override
  String get importOption12WordsTitle =>
      'Importer une phrase secrète de 12 mots';

  @override
  String get importOption12WordsDescription =>
      'Compatible avec le portefeuille web et KDX';

  @override
  String get importOptionStandardWalletTitle => 'Import Standard Wallet';

  @override
  String get importOptionStandardWalletDescription =>
      'Standard derivation 12 or 24 word wallets with optional BIP39 passphrase';

  @override
  String get importOptionLegacyWalletTitle => 'Import Legacy Wallet';

  @override
  String get importOptionLegacyWalletDescription =>
      'Legacy derivation 12 word wallets compatible with legacy Web Wallet and KDX';

  @override
  String get importOptionKpubTitle =>
      'Importer un portefeuille en lecture seule';

  @override
  String get importOptionKpubDescription =>
      'Surveille le solde et les transactions d\'un portefeuille à l\'aide de sa clé publique étendue';

  @override
  String get importKpub => 'Importer un portefeuille en lecture seule';

  @override
  String get importKpubHint => 'Veuillez entrer votre clé publique étendue.';

  @override
  String get importKpubClipboardError =>
      'Le presse papier ne contient pas une clé publique étendue valide';

  @override
  String get importKpubQrCodeError =>
      'Le QR code ne contient pas une clé publique étendue valide';

  @override
  String get importKpubInvalidMessage =>
      'Veuillez vérifier que votre clé publique étendue est correctement renseignée !';

  @override
  String get receiveAddressListEmpty => 'L\'adresse de réception est vide';

  @override
  String get changeAddressListEmpty => 'La liste d\'adresses est vide';

  @override
  String get hintAddressListEmpty =>
      'Vérifier le filtre d\'adresses dans le coin en haut à droite';

  @override
  String get invalidSecretPhrase => 'Phrase secrète invalide';

  @override
  String get invalidSecretPhraseDetails =>
      'Le checksum de la phrase secrète renseignée est invalide.';

  @override
  String get invalidSecretPhraseConfirmation => 'Je sais ce que je fais';

  @override
  String get contactSupport => 'Contacter le support';

  @override
  String emailAction(String email) {
    return 'Email $email';
  }

  @override
  String get noteLabel => 'Note:';

  @override
  String get optionalLabel => '(Optionnel)';

  @override
  String get getStarted => 'Commencer';

  @override
  String get selectAddress => 'Sélectionnez l\'adresse';

  @override
  String get chooseReceiveAddress => 'Choose address';

  @override
  String get kpubTitle => 'Clé publique étendue';

  @override
  String get kpubAuth => 'Voir la clé publique étendue';

  @override
  String get kpubDescription =>
      'La clé publique étendue peut être utilisée pour importer votre portefeuille en \"lecture seule\".';

  @override
  String get copyKpub => 'Copier la Kpub';

  @override
  String get kpubCopied => 'Clé publique étendue copiée';

  @override
  String get kpubCopyFailed => 'Échec de copie de la clé publique';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Adresses du portefeuille $addressType copiées dans le presse-papier';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Échec de copie des adresses du portefeuille $addressType ';
  }

  @override
  String get txReport => 'Rapport de transaction';

  @override
  String get txReportSubtitle =>
      'Obtenir un fichier CSV de l\'historique de transaction';

  @override
  String get txReportDetails =>
      'Générer un rapport de transaction, au format CSV, qui contient tout l\'historique de transaction du portefeuille.';

  @override
  String get txReportOptionIgnoreCompound =>
      'Ignorer les transactions combinées';

  @override
  String get txReportOptionIgnoreSelfTxs =>
      'Ignorer les transactions envoyées à soi-même';

  @override
  String get txReportOptionRefreshTxs => 'Rafraichir les transactions';

  @override
  String get txReportGenerate => 'Générer';

  @override
  String get txReportStatusRefreshing => 'Rafraichissement des transactions';

  @override
  String get txReportStatusLoading => 'Chargement des transactions';

  @override
  String get txReportStatusReady => 'Rapport de transaction prêt!';

  @override
  String get txReportGetReport => 'Obtenir le rapport';

  @override
  String get txReportDate => 'Date';

  @override
  String get txReportSentAmount => 'Montant envoyé';

  @override
  String get txReportSentCurrency => 'Devise envoyée';

  @override
  String get txReportReceivedAmount => 'Montant reçu';

  @override
  String get txReportReceivedCurrency => 'Devise reçue';

  @override
  String get txReportFeeAmount => 'Montant des frais';

  @override
  String get txReportFeeCurrency => 'Devise des frais';

  @override
  String get txReportLabel => 'Label';

  @override
  String get txReportDescription => 'Description';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Note';

  @override
  String get txReportLabelCost => 'coût';

  @override
  String get txReportFeeForCompound => 'Frais pour combiner la transaction';

  @override
  String get txReportFeeForSelfSend => 'Frais pour envoyer à sa propre adresse';

  @override
  String get txReportError => 'Échec lors de la génération du rapport';

  @override
  String txReportNoTxs(int numberOf) {
    return '$numberOf transactions trouvées.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs sur $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'Filtre de transaction';

  @override
  String get txFilterDialogOptionAllTxs => 'Afficher toutes les transactions';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Cacher les transactions coinbase refusées';

  @override
  String get requestPasswordHeader => 'Request Password';

  @override
  String get requestPasswordAtLaunch => 'At Launch';

  @override
  String get requestPasswordWhenLocked => 'When Locked';

  @override
  String get requestPasswordWhenSigning => 'When Signing';

  @override
  String get importWalletAdvancedOptions => 'Advanced Options';

  @override
  String get bip39Passphrase => 'BIP39 Passphrase';

  @override
  String get bip39PassphraseWarning =>
      'NOTE: This is not a wallet password, different BIP39 passphrases will open different wallets.';

  @override
  String get bip39PassphraseEnter => 'Enter Passphrase';

  @override
  String get bip39PassphraseConfirm => 'Confirm Passphrase';

  @override
  String get bip39PassphraseMismatch => 'Passphrases do not match!';

  @override
  String get bip39PassphraseNote => 'Wallet with BIP39 passphrase.';

  @override
  String get feePriorityHint => 'Enter Priority Fee';

  @override
  String get feeBaseUppercase => 'BASE FEE';

  @override
  String get feePriorityUppsercase => 'PRIORITY FEE';

  @override
  String get feeUpdateAddressError => 'Failed to recognise destination address';

  @override
  String get feeUpdateRebuildError => 'Failed to rebuild transaction';

  @override
  String get feeUpdateRebuildError2 =>
      'Failed to rebuild transaction with new fee';

  @override
  String get feeUpdateError => 'Failed to update fee';

  @override
  String get feeUpdate => 'Update Fee';

  @override
  String get feeUpdateTitle => 'Updating fee';

  @override
  String get feeSheetRecommendedPriority => 'Recommended Priority Fees';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'New priority fee must be at least $amount $symbol';
  }

  @override
  String get txPending => 'PENDING';

  @override
  String get txPendingMessage => 'This transaction is pending';

  @override
  String get txPendingTitle => 'Pending Transaction';

  @override
  String get txPendingContent =>
      'There is a pending transactions in the mempool.';

  @override
  String get txPendingActionUpdateFee => 'Update Tx Fee';

  @override
  String get txPendingActionRbf => 'Replace By Fee';

  @override
  String get txInMempool => 'in mempool';

  @override
  String get utxoSelectionTitle => 'Select UTXOs';

  @override
  String get utxoSelectionHint => 'Please select more UTXOs';

  @override
  String get importRestoreWithPassphrase =>
      'Restore existing wallet with passphrase';

  @override
  String get walletSetupQuantumSafeKeys => 'Deriving quantum-safe keys';

  @override
  String get receiveAddressType => 'Default address type';

  @override
  String get newAddressType => 'New address type';

  @override
  String get addressFormP2pk => 'Schnorr, not quantum-safe (P2PK)';

  @override
  String get addressFormP2pkh => 'Schnorr, not quantum-safe (P2PKH)';

  @override
  String get addressFormP2sh => 'Schnorr, not quantum-safe (P2SH)';

  @override
  String addressFormMldsaP2pkh(String level) {
    return 'Quantum-safe ($level P2PKH)';
  }

  @override
  String addressFormMldsaP2sh(String level) {
    return 'Quantum-safe ($level P2SH)';
  }

  @override
  String get addressFormMultisig => 'Multisig';

  @override
  String addressFormMldsaMultisig(String level) {
    return 'Quantum-safe multisig ($level)';
  }

  @override
  String get addressTypeHeader => 'Address type';

  @override
  String get quantumSafeSweep => 'Move to quantum-safe address';

  @override
  String get quantumSafeSweepDescription =>
      'Send your coins to your own ML-DSA-87 address';

  @override
  String get quantumSafeSweepExplanation =>
      'Coins at P2PK addresses have their public key on-chain already, and P2PKH and P2SH addresses reveal it when they are spent, so a large enough quantum computer could take them. This sends them to your own quantum-safe ML-DSA-87 address, in as few transactions as the mass limit allows.';

  @override
  String get quantumSafeSweepNothing => 'There are no coins to move.';

  @override
  String get quantumSafeSweepSuccess =>
      'Coins sent to your quantum-safe address';

  @override
  String get quantumSafeSweepFailure => 'Failed to move coins';

  @override
  String get quantumSafeSweepUppercased => 'MOVE';

  @override
  String get introNetwork => 'Network';

  @override
  String get mainnet => 'Mainnet';

  @override
  String get testnet => 'Testnet';

  @override
  String get sendErrorCoinsTooNew =>
      'Some of these coins are too new to spend yet. Nodes relay a coin only after about 1000 DAA score units. Please try again in a few minutes.';

  @override
  String get amountNotSpendableShort => 'Not spendable yet';

  @override
  String get amountNotSpendableYet =>
      'Part of your balance can\'t be spent yet. New coins can be spent a few minutes after they arrive.';

  @override
  String get multisigHeader => 'Multisig';

  @override
  String get multisigIntro =>
      'A multisig wallet needs signatures from several cosigners to spend. This wallet\'s recovery phrase can be one of them: share your multisig key with the other cosigners and add theirs. It works with qdagwallet multisig wallets.';

  @override
  String get multisigUnsupported =>
      'Multisig needs a wallet with a recovery phrase on this phone.';

  @override
  String get multisigYourKey => 'Your multisig key';

  @override
  String get multisigKeyCopied => 'Multisig key copied';

  @override
  String get multisigCreate => 'Create multisig wallet';

  @override
  String get multisigCreateTitle => 'New multisig wallet';

  @override
  String get multisigCosignerKeysHint =>
      'The other cosigners\' multisig keys (kpub…), one per line';

  @override
  String get multisigRequiredSignatures => 'Required signatures';

  @override
  String get multisigEcdsa => 'ECDSA keys (qdagwallet create --ecdsa)';

  @override
  String multisigInvalidKey(String key) {
    return 'Not a multisig key: $key';
  }

  @override
  String get multisigDuplicateKey => 'A cosigner key appears twice';

  @override
  String get multisigNeedCosigners => 'Add at least one other cosigner\'s key';

  @override
  String get multisigCreated => 'Multisig wallet created';

  @override
  String multisigRequiredOf(String required, String total) {
    return '$required of $total signatures';
  }

  @override
  String get multisigCosigners => 'Cosigners';

  @override
  String get multisigYou => 'you';

  @override
  String get multisigTransactions => 'Multisig transactions';

  @override
  String get multisigNoTransactions =>
      'No transactions are waiting for signatures.';

  @override
  String get multisigSignFromCosigner => 'Sign a cosigner\'s transaction';

  @override
  String get multisigPasteHint =>
      'Copy the transaction a cosigner shared first; it is read from the clipboard.';

  @override
  String get multisigClipboardEmpty => 'The clipboard has no transaction';

  @override
  String get multisigShareMldsaKeys => 'Share quantum-safe keys';

  @override
  String get multisigImportMldsaKeys => 'Import quantum-safe keys';

  @override
  String multisigMldsaStatus(String count, String total, String level) {
    return '$level keys of $count of $total cosigners';
  }

  @override
  String get multisigMldsaUnsupported =>
      'Quantum-safe multisig allows at most 11 cosigners.';

  @override
  String multisigMldsaImported(String count, String level) {
    return 'Imported the $level keys of $count cosigners';
  }

  @override
  String get multisigMldsaNotReady =>
      'Your quantum-safe keys are still being derived. Try again in a moment.';

  @override
  String get multisigTransactionTitle => 'Multisig transaction';

  @override
  String multisigSignatures(String have, String need) {
    return 'Signatures: $have of $need';
  }

  @override
  String get multisigSign => 'Sign';

  @override
  String get multisigSignedByYou => 'You have signed this transaction';

  @override
  String get multisigShare => 'Share with cosigners';

  @override
  String get multisigShareSubject => 'QuantumDAG multisig transaction to sign';

  @override
  String get multisigCopied => 'Transaction copied';

  @override
  String get multisigAddSignatures => 'Add cosigner signatures';

  @override
  String multisigSignaturesAdded(String count) {
    return 'Added $count signatures';
  }

  @override
  String get multisigBroadcast => 'Broadcast';

  @override
  String get multisigBroadcasted => 'Transaction sent';

  @override
  String get multisigDelete => 'Delete';

  @override
  String get multisigDeleteConfirm =>
      'Delete this transaction? The signatures collected so far are lost.';

  @override
  String get multisigNotSigner =>
      'This wallet is not a signer of this transaction';

  @override
  String get multisigNotSupported =>
      'This is not available for multisig wallets yet.';

  @override
  String get multisigInvalidTransaction => 'That is not a multisig transaction';

  @override
  String get multisigNotThisWallet =>
      'That transaction spends coins of another wallet';

  @override
  String get multisigSendSigned =>
      'Signed. Share the transaction with your cosigners to collect the remaining signatures.';

  @override
  String get multisigToAddress => 'To';

  @override
  String get multisigChangeOutput => 'Change';

  @override
  String multisigError(String message) {
    return 'Multisig error: $message';
  }

  @override
  String get statusNodeDown =>
      'Can\'t reach the node. Balances aren\'t updating and transactions can\'t be sent until it\'s back.';

  @override
  String get statusNodeBehind =>
      'The node is still syncing with the network. Balances and transactions may be out of date until it catches up.';

  @override
  String get statusExplorerBehind =>
      'The explorer is behind the network. Recent transactions may be missing from the history for now.';

  @override
  String get statusExplorerDown =>
      'Can\'t load the transaction history. It may be incomplete.';

  @override
  String get historyFetchFailed => 'Couldn\'t load the transaction history.';

  @override
  String get utxoFetchFailed => 'Couldn\'t load your coins from the node.';

  @override
  String nodeWrongNetworkException(String network) {
    return 'This is not a QuantumDAG node: its network is $network';
  }

  @override
  String get blockExplorerNone => 'None: history from the node';

  @override
  String get blockExplorerDescription =>
      'The address of a QuantumDAG explorer website for this network. Leave it empty to read the transaction history from your node, which only keeps recent transactions.';

  @override
  String get blockExplorerHint => 'https://explorer.example.com';

  @override
  String get blockExplorerInvalid => 'Not a valid web address';

  @override
  String get introNode => 'Node';

  @override
  String walletSetupHistoryScan(String percent) {
    return 'Searching recent transactions, $percent %';
  }

  @override
  String get walletSetupNodeUnreachable =>
      'Couldn\'t search the network for this wallet\'s earlier addresses. Once connected to a node, use Address Discovery in the advanced settings.';

  @override
  String get save => 'Save';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get licenses => 'Open-Source Licenses';

  @override
  String get licenseOther => 'Other license';
}
