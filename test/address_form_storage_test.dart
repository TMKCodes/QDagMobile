import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';

void main() {
  test('stored form names stay readable', () {
    for (final name in [
      'p2pk', 'p2pkh', 'p2sh', 'mldsa44P2pkh', 'mldsa44P2sh', 'multisig',
      'mldsa44Multisig', //
    ]) {
      expect(AddressForm.tryParse(name)?.name, name);
    }
    for (final form in AddressForm.values) {
      expect(AddressForm.tryParse(jsonDecode(jsonEncode(form.name))), form);
    }
    expect(AddressForm.tryParse('mldsa99P2pkh'), isNull);
  });

  test('ML-DSA-87 is the default form and offered first', () {
    expect(AddressForm.defaultReceiveForm, AddressForm.mldsa87P2pkh);
    expect(AddressForm.mldsaForms.first, AddressForm.defaultReceiveForm);
    expect(
      MlDsaLevel.strongestFirst,
      MlDsaLevel.values.toList()..sort((a, b) => b.compareTo(a)),
    );
  });

  test('the forms of a level know it', () {
    for (final level in MlDsaLevel.values) {
      for (final form in [
        AddressForm.mldsaP2pkh(level),
        AddressForm.mldsaP2sh(level),
        AddressForm.mldsaMultisig(level),
      ]) {
        expect(form.mldsaLevel, level);
      }
    }
    expect(AddressForm.p2pk.mldsaLevel, isNull);
  });
}
