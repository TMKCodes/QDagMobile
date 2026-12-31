// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Address {

 String get encoded; AddressPrefix get prefix;
/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressCopyWith<Address> get copyWith => _$AddressCopyWithImpl<Address>(this as Address, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Address&&(identical(other.encoded, encoded) || other.encoded == encoded)&&(identical(other.prefix, prefix) || other.prefix == prefix));
}


@override
int get hashCode => Object.hash(runtimeType,encoded,prefix);



}

/// @nodoc
abstract mixin class $AddressCopyWith<$Res>  {
  factory $AddressCopyWith(Address value, $Res Function(Address) _then) = _$AddressCopyWithImpl;
@useResult
$Res call({
 AddressPrefix prefix
});




}
/// @nodoc
class _$AddressCopyWithImpl<$Res>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._self, this._then);

  final Address _self;
  final $Res Function(Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? prefix = null,}) {
  return _then(_self.copyWith(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,
  ));
}

}


/// Adds pattern-matching-related methods to [Address].
extension AddressPatterns on Address {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AddressPublicKey value)?  publicKey,TResult Function( _AddressPubKeyECDSA value)?  pubKeyECDSA,TResult Function( _AddressPubKeyHash value)?  pubKeyHash,TResult Function( _AddressPubKeyHashECDSA value)?  pubKeyHashECDSA,TResult Function( _AddressPubKeyHashMLDSA value)?  pubKeyHashMLDSA,TResult Function( _AddressScriptHash value)?  scriptHash,TResult Function( _AddressMultiSig value)?  multiSig,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressPublicKey() when publicKey != null:
return publicKey(_that);case _AddressPubKeyECDSA() when pubKeyECDSA != null:
return pubKeyECDSA(_that);case _AddressPubKeyHash() when pubKeyHash != null:
return pubKeyHash(_that);case _AddressPubKeyHashECDSA() when pubKeyHashECDSA != null:
return pubKeyHashECDSA(_that);case _AddressPubKeyHashMLDSA() when pubKeyHashMLDSA != null:
return pubKeyHashMLDSA(_that);case _AddressScriptHash() when scriptHash != null:
return scriptHash(_that);case _AddressMultiSig() when multiSig != null:
return multiSig(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AddressPublicKey value)  publicKey,required TResult Function( _AddressPubKeyECDSA value)  pubKeyECDSA,required TResult Function( _AddressPubKeyHash value)  pubKeyHash,required TResult Function( _AddressPubKeyHashECDSA value)  pubKeyHashECDSA,required TResult Function( _AddressPubKeyHashMLDSA value)  pubKeyHashMLDSA,required TResult Function( _AddressScriptHash value)  scriptHash,required TResult Function( _AddressMultiSig value)  multiSig,}){
final _that = this;
switch (_that) {
case _AddressPublicKey():
return publicKey(_that);case _AddressPubKeyECDSA():
return pubKeyECDSA(_that);case _AddressPubKeyHash():
return pubKeyHash(_that);case _AddressPubKeyHashECDSA():
return pubKeyHashECDSA(_that);case _AddressPubKeyHashMLDSA():
return pubKeyHashMLDSA(_that);case _AddressScriptHash():
return scriptHash(_that);case _AddressMultiSig():
return multiSig(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AddressPublicKey value)?  publicKey,TResult? Function( _AddressPubKeyECDSA value)?  pubKeyECDSA,TResult? Function( _AddressPubKeyHash value)?  pubKeyHash,TResult? Function( _AddressPubKeyHashECDSA value)?  pubKeyHashECDSA,TResult? Function( _AddressPubKeyHashMLDSA value)?  pubKeyHashMLDSA,TResult? Function( _AddressScriptHash value)?  scriptHash,TResult? Function( _AddressMultiSig value)?  multiSig,}){
final _that = this;
switch (_that) {
case _AddressPublicKey() when publicKey != null:
return publicKey(_that);case _AddressPubKeyECDSA() when pubKeyECDSA != null:
return pubKeyECDSA(_that);case _AddressPubKeyHash() when pubKeyHash != null:
return pubKeyHash(_that);case _AddressPubKeyHashECDSA() when pubKeyHashECDSA != null:
return pubKeyHashECDSA(_that);case _AddressPubKeyHashMLDSA() when pubKeyHashMLDSA != null:
return pubKeyHashMLDSA(_that);case _AddressScriptHash() when scriptHash != null:
return scriptHash(_that);case _AddressMultiSig() when multiSig != null:
return multiSig(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AddressPrefix prefix,  Uint8List publicKey)?  publicKey,TResult Function( AddressPrefix prefix,  Uint8List publicKey)?  pubKeyECDSA,TResult Function( AddressPrefix prefix,  Uint8List hash)?  pubKeyHash,TResult Function( AddressPrefix prefix,  Uint8List hash)?  pubKeyHashECDSA,TResult Function( AddressPrefix prefix,  MlDsaLevel level,  Uint8List hash)?  pubKeyHashMLDSA,TResult Function( AddressPrefix prefix,  Uint8List hash)?  scriptHash,TResult Function( AddressPrefix prefix,  Uint8List script)?  multiSig,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressPublicKey() when publicKey != null:
return publicKey(_that.prefix,_that.publicKey);case _AddressPubKeyECDSA() when pubKeyECDSA != null:
return pubKeyECDSA(_that.prefix,_that.publicKey);case _AddressPubKeyHash() when pubKeyHash != null:
return pubKeyHash(_that.prefix,_that.hash);case _AddressPubKeyHashECDSA() when pubKeyHashECDSA != null:
return pubKeyHashECDSA(_that.prefix,_that.hash);case _AddressPubKeyHashMLDSA() when pubKeyHashMLDSA != null:
return pubKeyHashMLDSA(_that.prefix,_that.level,_that.hash);case _AddressScriptHash() when scriptHash != null:
return scriptHash(_that.prefix,_that.hash);case _AddressMultiSig() when multiSig != null:
return multiSig(_that.prefix,_that.script);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AddressPrefix prefix,  Uint8List publicKey)  publicKey,required TResult Function( AddressPrefix prefix,  Uint8List publicKey)  pubKeyECDSA,required TResult Function( AddressPrefix prefix,  Uint8List hash)  pubKeyHash,required TResult Function( AddressPrefix prefix,  Uint8List hash)  pubKeyHashECDSA,required TResult Function( AddressPrefix prefix,  MlDsaLevel level,  Uint8List hash)  pubKeyHashMLDSA,required TResult Function( AddressPrefix prefix,  Uint8List hash)  scriptHash,required TResult Function( AddressPrefix prefix,  Uint8List script)  multiSig,}) {final _that = this;
switch (_that) {
case _AddressPublicKey():
return publicKey(_that.prefix,_that.publicKey);case _AddressPubKeyECDSA():
return pubKeyECDSA(_that.prefix,_that.publicKey);case _AddressPubKeyHash():
return pubKeyHash(_that.prefix,_that.hash);case _AddressPubKeyHashECDSA():
return pubKeyHashECDSA(_that.prefix,_that.hash);case _AddressPubKeyHashMLDSA():
return pubKeyHashMLDSA(_that.prefix,_that.level,_that.hash);case _AddressScriptHash():
return scriptHash(_that.prefix,_that.hash);case _AddressMultiSig():
return multiSig(_that.prefix,_that.script);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AddressPrefix prefix,  Uint8List publicKey)?  publicKey,TResult? Function( AddressPrefix prefix,  Uint8List publicKey)?  pubKeyECDSA,TResult? Function( AddressPrefix prefix,  Uint8List hash)?  pubKeyHash,TResult? Function( AddressPrefix prefix,  Uint8List hash)?  pubKeyHashECDSA,TResult? Function( AddressPrefix prefix,  MlDsaLevel level,  Uint8List hash)?  pubKeyHashMLDSA,TResult? Function( AddressPrefix prefix,  Uint8List hash)?  scriptHash,TResult? Function( AddressPrefix prefix,  Uint8List script)?  multiSig,}) {final _that = this;
switch (_that) {
case _AddressPublicKey() when publicKey != null:
return publicKey(_that.prefix,_that.publicKey);case _AddressPubKeyECDSA() when pubKeyECDSA != null:
return pubKeyECDSA(_that.prefix,_that.publicKey);case _AddressPubKeyHash() when pubKeyHash != null:
return pubKeyHash(_that.prefix,_that.hash);case _AddressPubKeyHashECDSA() when pubKeyHashECDSA != null:
return pubKeyHashECDSA(_that.prefix,_that.hash);case _AddressPubKeyHashMLDSA() when pubKeyHashMLDSA != null:
return pubKeyHashMLDSA(_that.prefix,_that.level,_that.hash);case _AddressScriptHash() when scriptHash != null:
return scriptHash(_that.prefix,_that.hash);case _AddressMultiSig() when multiSig != null:
return multiSig(_that.prefix,_that.script);case _:
  return null;

}
}

}

/// @nodoc


class _AddressPublicKey extends Address {
   _AddressPublicKey({required this.prefix, required this.publicKey}): assert(publicKey.length == kPublicKeyLength),super._();
  

@override final  AddressPrefix prefix;
 final  Uint8List publicKey;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressPublicKeyCopyWith<_AddressPublicKey> get copyWith => __$AddressPublicKeyCopyWithImpl<_AddressPublicKey>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressPublicKey&&(identical(other.prefix, prefix) || other.prefix == prefix)&&const DeepCollectionEquality().equals(other.publicKey, publicKey));
}


@override
int get hashCode => Object.hash(runtimeType,prefix,const DeepCollectionEquality().hash(publicKey));



}

/// @nodoc
abstract mixin class _$AddressPublicKeyCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressPublicKeyCopyWith(_AddressPublicKey value, $Res Function(_AddressPublicKey) _then) = __$AddressPublicKeyCopyWithImpl;
@override @useResult
$Res call({
 AddressPrefix prefix, Uint8List publicKey
});




}
/// @nodoc
class __$AddressPublicKeyCopyWithImpl<$Res>
    implements _$AddressPublicKeyCopyWith<$Res> {
  __$AddressPublicKeyCopyWithImpl(this._self, this._then);

  final _AddressPublicKey _self;
  final $Res Function(_AddressPublicKey) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefix = null,Object? publicKey = null,}) {
  return _then(_AddressPublicKey(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class _AddressPubKeyECDSA extends Address {
   _AddressPubKeyECDSA({required this.prefix, required this.publicKey}): assert(publicKey.length == kPublicKeySizeECDSA),super._();
  

@override final  AddressPrefix prefix;
 final  Uint8List publicKey;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressPubKeyECDSACopyWith<_AddressPubKeyECDSA> get copyWith => __$AddressPubKeyECDSACopyWithImpl<_AddressPubKeyECDSA>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressPubKeyECDSA&&(identical(other.prefix, prefix) || other.prefix == prefix)&&const DeepCollectionEquality().equals(other.publicKey, publicKey));
}


@override
int get hashCode => Object.hash(runtimeType,prefix,const DeepCollectionEquality().hash(publicKey));



}

/// @nodoc
abstract mixin class _$AddressPubKeyECDSACopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressPubKeyECDSACopyWith(_AddressPubKeyECDSA value, $Res Function(_AddressPubKeyECDSA) _then) = __$AddressPubKeyECDSACopyWithImpl;
@override @useResult
$Res call({
 AddressPrefix prefix, Uint8List publicKey
});




}
/// @nodoc
class __$AddressPubKeyECDSACopyWithImpl<$Res>
    implements _$AddressPubKeyECDSACopyWith<$Res> {
  __$AddressPubKeyECDSACopyWithImpl(this._self, this._then);

  final _AddressPubKeyECDSA _self;
  final $Res Function(_AddressPubKeyECDSA) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefix = null,Object? publicKey = null,}) {
  return _then(_AddressPubKeyECDSA(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class _AddressPubKeyHash extends Address {
   _AddressPubKeyHash({required this.prefix, required this.hash}): assert(hash.length == kAddressHashSize),super._();
  

@override final  AddressPrefix prefix;
 final  Uint8List hash;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressPubKeyHashCopyWith<_AddressPubKeyHash> get copyWith => __$AddressPubKeyHashCopyWithImpl<_AddressPubKeyHash>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressPubKeyHash&&(identical(other.prefix, prefix) || other.prefix == prefix)&&const DeepCollectionEquality().equals(other.hash, hash));
}


@override
int get hashCode => Object.hash(runtimeType,prefix,const DeepCollectionEquality().hash(hash));



}

/// @nodoc
abstract mixin class _$AddressPubKeyHashCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressPubKeyHashCopyWith(_AddressPubKeyHash value, $Res Function(_AddressPubKeyHash) _then) = __$AddressPubKeyHashCopyWithImpl;
@override @useResult
$Res call({
 AddressPrefix prefix, Uint8List hash
});




}
/// @nodoc
class __$AddressPubKeyHashCopyWithImpl<$Res>
    implements _$AddressPubKeyHashCopyWith<$Res> {
  __$AddressPubKeyHashCopyWithImpl(this._self, this._then);

  final _AddressPubKeyHash _self;
  final $Res Function(_AddressPubKeyHash) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefix = null,Object? hash = null,}) {
  return _then(_AddressPubKeyHash(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class _AddressPubKeyHashECDSA extends Address {
   _AddressPubKeyHashECDSA({required this.prefix, required this.hash}): assert(hash.length == kAddressHashSize),super._();
  

@override final  AddressPrefix prefix;
 final  Uint8List hash;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressPubKeyHashECDSACopyWith<_AddressPubKeyHashECDSA> get copyWith => __$AddressPubKeyHashECDSACopyWithImpl<_AddressPubKeyHashECDSA>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressPubKeyHashECDSA&&(identical(other.prefix, prefix) || other.prefix == prefix)&&const DeepCollectionEquality().equals(other.hash, hash));
}


@override
int get hashCode => Object.hash(runtimeType,prefix,const DeepCollectionEquality().hash(hash));



}

/// @nodoc
abstract mixin class _$AddressPubKeyHashECDSACopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressPubKeyHashECDSACopyWith(_AddressPubKeyHashECDSA value, $Res Function(_AddressPubKeyHashECDSA) _then) = __$AddressPubKeyHashECDSACopyWithImpl;
@override @useResult
$Res call({
 AddressPrefix prefix, Uint8List hash
});




}
/// @nodoc
class __$AddressPubKeyHashECDSACopyWithImpl<$Res>
    implements _$AddressPubKeyHashECDSACopyWith<$Res> {
  __$AddressPubKeyHashECDSACopyWithImpl(this._self, this._then);

  final _AddressPubKeyHashECDSA _self;
  final $Res Function(_AddressPubKeyHashECDSA) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefix = null,Object? hash = null,}) {
  return _then(_AddressPubKeyHashECDSA(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class _AddressPubKeyHashMLDSA extends Address {
   _AddressPubKeyHashMLDSA({required this.prefix, required this.level, required this.hash}): assert(hash.length == kAddressHashSize),super._();
  

@override final  AddressPrefix prefix;
 final  MlDsaLevel level;
 final  Uint8List hash;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressPubKeyHashMLDSACopyWith<_AddressPubKeyHashMLDSA> get copyWith => __$AddressPubKeyHashMLDSACopyWithImpl<_AddressPubKeyHashMLDSA>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressPubKeyHashMLDSA&&(identical(other.prefix, prefix) || other.prefix == prefix)&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other.hash, hash));
}


@override
int get hashCode => Object.hash(runtimeType,prefix,level,const DeepCollectionEquality().hash(hash));



}

/// @nodoc
abstract mixin class _$AddressPubKeyHashMLDSACopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressPubKeyHashMLDSACopyWith(_AddressPubKeyHashMLDSA value, $Res Function(_AddressPubKeyHashMLDSA) _then) = __$AddressPubKeyHashMLDSACopyWithImpl;
@override @useResult
$Res call({
 AddressPrefix prefix, MlDsaLevel level, Uint8List hash
});




}
/// @nodoc
class __$AddressPubKeyHashMLDSACopyWithImpl<$Res>
    implements _$AddressPubKeyHashMLDSACopyWith<$Res> {
  __$AddressPubKeyHashMLDSACopyWithImpl(this._self, this._then);

  final _AddressPubKeyHashMLDSA _self;
  final $Res Function(_AddressPubKeyHashMLDSA) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefix = null,Object? level = null,Object? hash = null,}) {
  return _then(_AddressPubKeyHashMLDSA(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as MlDsaLevel,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class _AddressScriptHash extends Address {
   _AddressScriptHash({required this.prefix, required this.hash}): assert(hash.length == kAddressHashSize),super._();
  

@override final  AddressPrefix prefix;
 final  Uint8List hash;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressScriptHashCopyWith<_AddressScriptHash> get copyWith => __$AddressScriptHashCopyWithImpl<_AddressScriptHash>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressScriptHash&&(identical(other.prefix, prefix) || other.prefix == prefix)&&const DeepCollectionEquality().equals(other.hash, hash));
}


@override
int get hashCode => Object.hash(runtimeType,prefix,const DeepCollectionEquality().hash(hash));



}

/// @nodoc
abstract mixin class _$AddressScriptHashCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressScriptHashCopyWith(_AddressScriptHash value, $Res Function(_AddressScriptHash) _then) = __$AddressScriptHashCopyWithImpl;
@override @useResult
$Res call({
 AddressPrefix prefix, Uint8List hash
});




}
/// @nodoc
class __$AddressScriptHashCopyWithImpl<$Res>
    implements _$AddressScriptHashCopyWith<$Res> {
  __$AddressScriptHashCopyWithImpl(this._self, this._then);

  final _AddressScriptHash _self;
  final $Res Function(_AddressScriptHash) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefix = null,Object? hash = null,}) {
  return _then(_AddressScriptHash(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class _AddressMultiSig extends Address {
   _AddressMultiSig({required this.prefix, required this.script}): assert(script.isNotEmpty),super._();
  

@override final  AddressPrefix prefix;
 final  Uint8List script;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressMultiSigCopyWith<_AddressMultiSig> get copyWith => __$AddressMultiSigCopyWithImpl<_AddressMultiSig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressMultiSig&&(identical(other.prefix, prefix) || other.prefix == prefix)&&const DeepCollectionEquality().equals(other.script, script));
}


@override
int get hashCode => Object.hash(runtimeType,prefix,const DeepCollectionEquality().hash(script));



}

/// @nodoc
abstract mixin class _$AddressMultiSigCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressMultiSigCopyWith(_AddressMultiSig value, $Res Function(_AddressMultiSig) _then) = __$AddressMultiSigCopyWithImpl;
@override @useResult
$Res call({
 AddressPrefix prefix, Uint8List script
});




}
/// @nodoc
class __$AddressMultiSigCopyWithImpl<$Res>
    implements _$AddressMultiSigCopyWith<$Res> {
  __$AddressMultiSigCopyWithImpl(this._self, this._then);

  final _AddressMultiSig _self;
  final $Res Function(_AddressMultiSig) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefix = null,Object? script = null,}) {
  return _then(_AddressMultiSig(
prefix: null == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as AddressPrefix,script: null == script ? _self.script : script // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

// dart format on
