import 'dart:typed_data';

import 'package:quantumdag_mobile/qdag/qdag.dart';

import 'qdag_vectors.dart';

/// The ML-DSA key pools of the vector wallet's cosigners, of every level.
Map<MlDsaLevel, Map<String, MLDSACosignerPool>> vectorMldsaPools() => {
  for (final level in MlDsaLevel.values)
    level: {
      for (final c in qdagMultisigList('cosigners'))
        c['extendedPublicKey'] as String: MLDSACosignerPool(
          external: vectorMldsaHashes(c, level, 0),
          internal: vectorMldsaHashes(c, level, 1),
        ),
    },
};

/// The key hashes of [level] of a vector cosigner on a key chain.
List<Uint8List> vectorMldsaHashes(
  Map<String, dynamic> cosigner,
  MlDsaLevel level,
  int keychain,
) => [
  for (final hash
      in (cosigner[keychain == 0
                  ? 'mldsaExternalHashes'
                  : 'mldsaInternalHashes']
              as Map)['${level.number}']
          as List)
    hexToBytes(hash as String),
];

MlDsaLevel vectorLevel(Map<String, dynamic> v) =>
    MlDsaLevel.values.firstWhere((level) => level.number == v['level']);
