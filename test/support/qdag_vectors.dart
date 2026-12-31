import 'dart:convert';
import 'dart:io';

/// Vectors computed by QDAG's own packages, generated with
/// `go run ./tools/qdag_harness vectors > test/fixtures/qdag_vectors.json`.
final Map<String, dynamic> qdagVectors =
    jsonDecode(File('test/fixtures/qdag_vectors.json').readAsStringSync())
        as Map<String, dynamic>;

List<Map<String, dynamic>> qdagList(String key) =>
    (qdagVectors[key] as List).cast<Map<String, dynamic>>();

/// Multisig vectors, from `go run ./tools/qdag_harness multisig-vectors`.
final Map<String, dynamic> qdagMultisigVectors =
    jsonDecode(
          File('test/fixtures/qdag_multisig_vectors.json').readAsStringSync(),
        )
        as Map<String, dynamic>;

List<Map<String, dynamic>> qdagMultisigList(String key) =>
    (qdagMultisigVectors[key] as List).cast<Map<String, dynamic>>();
