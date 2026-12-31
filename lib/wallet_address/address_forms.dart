import '../qdag/qdag.dart';
import 'mldsa_key_pool.dart';

/// Derives every form of a wallet address from its canonical P2PK address -
/// whose payload is the key at the path - and, for ML-DSA, the wallet's key
/// pools.
class AddressFormResolver {
  /// P2PKH and P2SH(P2PKH) of the wallet's secp256k1 keys. Legacy (KDX)
  /// wallets only have P2PK.
  final bool secp256k1Forms;

  /// ML-DSA hashes; null for wallets that cannot have ML-DSA keys
  /// (legacy and view-only).
  final MlDsaKeyPools? mldsaPools;

  const AddressFormResolver({
    required this.secp256k1Forms,
    this.mldsaPools,
  });

  static const p2pkOnly = AddressFormResolver(secp256k1Forms: false);

  /// The wallet's forms in the order they are offered: ML-DSA, strongest
  /// first, then the secp256k1 forms.
  List<AddressForm> get forms => [
        if (mldsaPools case final pools?)
          for (final form in AddressForm.mldsaForms)
            if (!pools[form.mldsaLevel!].isEmpty) form,
        AddressForm.p2pk,
        if (secp256k1Forms) ...[AddressForm.p2pkh, AddressForm.p2sh],
      ];

  /// The [form] address at the path, or null when the wallet doesn't have it
  /// (yet, for an ML-DSA index beyond its pool).
  Address? addressFor(
    Address canonical, {
    required int typeIndex,
    required int index,
    required AddressForm form,
  }) {
    switch (form) {
      case AddressForm.p2pk:
        return canonical;
      case AddressForm.p2pkh:
      case AddressForm.p2sh:
        if (!secp256k1Forms) return null;
        return secp256k1AddressFor(
          form,
          canonical.scriptAddress(),
          canonical.prefix,
        );
      case AddressForm.mldsa44P2pkh:
      case AddressForm.mldsa44P2sh:
      case AddressForm.mldsa65P2pkh:
      case AddressForm.mldsa65P2sh:
      case AddressForm.mldsa87P2pkh:
      case AddressForm.mldsa87P2sh:
        final hash = mldsaPools?[form.mldsaLevel!]
            .hashAt(typeIndex: typeIndex, index: index);
        if (hash == null) return null;
        return mldsaAddressFor(form, hash, canonical.prefix);
      case AddressForm.multisig:
      case AddressForm.mldsa44Multisig:
      case AddressForm.mldsa65Multisig:
      case AddressForm.mldsa87Multisig:
        // Only a multisig wallet has these (MultiSigFormResolver).
        return null;
    }
  }

  Map<AddressForm, Address> addressesFor(
    Address canonical, {
    required int typeIndex,
    required int index,
  }) =>
      {
        for (final form in forms)
          if (addressFor(canonical,
                  typeIndex: typeIndex, index: index, form: form)
              case final address?)
            form: address,
      };
}

/// A multisig wallet's forms: the canonical address is the direct multisig
/// address of this cosigner's space, and once every cosigner's keys of
/// an ML-DSA level reach an index, the P2SH of their multisig script too.
class MultiSigFormResolver extends AddressFormResolver {
  final MultiSigWalletView wallet;

  MultiSigFormResolver(this.wallet) : super(secp256k1Forms: false);

  /// The form of each level every cosigner's keys have been imported of,
  /// strongest first, then the direct form.
  @override
  late final List<AddressForm> forms = [
    for (final level in MlDsaLevel.strongestFirst)
      if (wallet.mldsaRedeemScriptAt(level, keychain: 0, index: 0) != null)
        AddressForm.mldsaMultisig(level),
    AddressForm.multisig,
  ];

  @override
  Address? addressFor(
    Address canonical, {
    required int typeIndex,
    required int index,
    required AddressForm form,
  }) =>
      switch (form) {
        AddressForm.multisig => canonical,
        _ when form.isMLDSAMultiSig => wallet.mldsaAddressAt(
            form.mldsaLevel!,
            keychain: typeIndex,
            index: index,
          ),
        _ => null,
      };
}
