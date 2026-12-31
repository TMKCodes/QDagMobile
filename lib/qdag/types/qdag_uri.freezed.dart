// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qdag_uri.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QdagUriParam {

 String get key; String get value;
/// Create a copy of QdagUriParam
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QdagUriParamCopyWith<QdagUriParam> get copyWith => _$QdagUriParamCopyWithImpl<QdagUriParam>(this as QdagUriParam, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QdagUriParam&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,key,value);

@override
String toString() {
  return 'QdagUriParam(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class $QdagUriParamCopyWith<$Res>  {
  factory $QdagUriParamCopyWith(QdagUriParam value, $Res Function(QdagUriParam) _then) = _$QdagUriParamCopyWithImpl;
@useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class _$QdagUriParamCopyWithImpl<$Res>
    implements $QdagUriParamCopyWith<$Res> {
  _$QdagUriParamCopyWithImpl(this._self, this._then);

  final QdagUriParam _self;
  final $Res Function(QdagUriParam) _then;

/// Create a copy of QdagUriParam
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? value = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QdagUriParam].
extension QdagUriParamPatterns on QdagUriParam {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QdagUriParam value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QdagUriParam() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QdagUriParam value)  $default,){
final _that = this;
switch (_that) {
case _QdagUriParam():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QdagUriParam value)?  $default,){
final _that = this;
switch (_that) {
case _QdagUriParam() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QdagUriParam() when $default != null:
return $default(_that.key,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String value)  $default,) {final _that = this;
switch (_that) {
case _QdagUriParam():
return $default(_that.key,_that.value);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String value)?  $default,) {final _that = this;
switch (_that) {
case _QdagUriParam() when $default != null:
return $default(_that.key,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _QdagUriParam extends QdagUriParam {
  const _QdagUriParam({required this.key, required this.value}): super._();
  

@override final  String key;
@override final  String value;

/// Create a copy of QdagUriParam
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QdagUriParamCopyWith<_QdagUriParam> get copyWith => __$QdagUriParamCopyWithImpl<_QdagUriParam>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QdagUriParam&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,key,value);

@override
String toString() {
  return 'QdagUriParam(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class _$QdagUriParamCopyWith<$Res> implements $QdagUriParamCopyWith<$Res> {
  factory _$QdagUriParamCopyWith(_QdagUriParam value, $Res Function(_QdagUriParam) _then) = __$QdagUriParamCopyWithImpl;
@override @useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class __$QdagUriParamCopyWithImpl<$Res>
    implements _$QdagUriParamCopyWith<$Res> {
  __$QdagUriParamCopyWithImpl(this._self, this._then);

  final _QdagUriParam _self;
  final $Res Function(_QdagUriParam) _then;

/// Create a copy of QdagUriParam
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,}) {
  return _then(_QdagUriParam(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$QdagUri {

 Address get address; Amount? get amount; String? get label; String? get message; IList<QdagUriParam> get others;
/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QdagUriCopyWith<QdagUri> get copyWith => _$QdagUriCopyWithImpl<QdagUri>(this as QdagUri, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QdagUri&&(identical(other.address, address) || other.address == address)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.label, label) || other.label == label)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.others, others));
}


@override
int get hashCode => Object.hash(runtimeType,address,amount,label,message,const DeepCollectionEquality().hash(others));



}

/// @nodoc
abstract mixin class $QdagUriCopyWith<$Res>  {
  factory $QdagUriCopyWith(QdagUri value, $Res Function(QdagUri) _then) = _$QdagUriCopyWithImpl;
@useResult
$Res call({
 Address address, Amount? amount, String? label, String? message, IList<QdagUriParam> others
});


$AddressCopyWith<$Res> get address;$AmountCopyWith<$Res>? get amount;

}
/// @nodoc
class _$QdagUriCopyWithImpl<$Res>
    implements $QdagUriCopyWith<$Res> {
  _$QdagUriCopyWithImpl(this._self, this._then);

  final QdagUri _self;
  final $Res Function(QdagUri) _then;

/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = null,Object? amount = freezed,Object? label = freezed,Object? message = freezed,Object? others = null,}) {
  return _then(_self.copyWith(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Amount?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,others: null == others ? _self.others : others // ignore: cast_nullable_to_non_nullable
as IList<QdagUriParam>,
  ));
}
/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AmountCopyWith<$Res>? get amount {
    if (_self.amount == null) {
    return null;
  }

  return $AmountCopyWith<$Res>(_self.amount!, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [QdagUri].
extension QdagUriPatterns on QdagUri {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QdagUri value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QdagUri() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QdagUri value)  $default,){
final _that = this;
switch (_that) {
case _QdagUri():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QdagUri value)?  $default,){
final _that = this;
switch (_that) {
case _QdagUri() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Address address,  Amount? amount,  String? label,  String? message,  IList<QdagUriParam> others)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QdagUri() when $default != null:
return $default(_that.address,_that.amount,_that.label,_that.message,_that.others);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Address address,  Amount? amount,  String? label,  String? message,  IList<QdagUriParam> others)  $default,) {final _that = this;
switch (_that) {
case _QdagUri():
return $default(_that.address,_that.amount,_that.label,_that.message,_that.others);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Address address,  Amount? amount,  String? label,  String? message,  IList<QdagUriParam> others)?  $default,) {final _that = this;
switch (_that) {
case _QdagUri() when $default != null:
return $default(_that.address,_that.amount,_that.label,_that.message,_that.others);case _:
  return null;

}
}

}

/// @nodoc


class _QdagUri extends QdagUri {
  const _QdagUri({required this.address, this.amount, this.label, this.message, this.others = const IListConst([])}): super._();
  

@override final  Address address;
@override final  Amount? amount;
@override final  String? label;
@override final  String? message;
@override@JsonKey() final  IList<QdagUriParam> others;

/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QdagUriCopyWith<_QdagUri> get copyWith => __$QdagUriCopyWithImpl<_QdagUri>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QdagUri&&(identical(other.address, address) || other.address == address)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.label, label) || other.label == label)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.others, others));
}


@override
int get hashCode => Object.hash(runtimeType,address,amount,label,message,const DeepCollectionEquality().hash(others));



}

/// @nodoc
abstract mixin class _$QdagUriCopyWith<$Res> implements $QdagUriCopyWith<$Res> {
  factory _$QdagUriCopyWith(_QdagUri value, $Res Function(_QdagUri) _then) = __$QdagUriCopyWithImpl;
@override @useResult
$Res call({
 Address address, Amount? amount, String? label, String? message, IList<QdagUriParam> others
});


@override $AddressCopyWith<$Res> get address;@override $AmountCopyWith<$Res>? get amount;

}
/// @nodoc
class __$QdagUriCopyWithImpl<$Res>
    implements _$QdagUriCopyWith<$Res> {
  __$QdagUriCopyWithImpl(this._self, this._then);

  final _QdagUri _self;
  final $Res Function(_QdagUri) _then;

/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = null,Object? amount = freezed,Object? label = freezed,Object? message = freezed,Object? others = null,}) {
  return _then(_QdagUri(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Amount?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,others: null == others ? _self.others : others // ignore: cast_nullable_to_non_nullable
as IList<QdagUriParam>,
  ));
}

/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of QdagUri
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AmountCopyWith<$Res>? get amount {
    if (_self.amount == null) {
    return null;
  }

  return $AmountCopyWith<$Res>(_self.amount!, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}

// dart format on
