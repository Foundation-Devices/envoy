// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Utxo implements DiagnosticableTreeMixin {

 String get txid; int get vout; int get value;
/// Create a copy of Utxo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UtxoCopyWith<Utxo> get copyWith => _$UtxoCopyWithImpl<Utxo>(this as Utxo, _$identity);

  /// Serializes this Utxo to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'Utxo'))
    ..add(DiagnosticsProperty('txid', txid))..add(DiagnosticsProperty('vout', vout))..add(DiagnosticsProperty('value', value));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Utxo&&(identical(other.txid, txid) || other.txid == txid)&&(identical(other.vout, vout) || other.vout == vout)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,txid,vout,value);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'Utxo(txid: $txid, vout: $vout, value: $value)';
}


}

/// @nodoc
abstract mixin class $UtxoCopyWith<$Res>  {
  factory $UtxoCopyWith(Utxo value, $Res Function(Utxo) _then) = _$UtxoCopyWithImpl;
@useResult
$Res call({
 String txid, int vout, int value
});




}
/// @nodoc
class _$UtxoCopyWithImpl<$Res>
    implements $UtxoCopyWith<$Res> {
  _$UtxoCopyWithImpl(this._self, this._then);

  final Utxo _self;
  final $Res Function(Utxo) _then;

/// Create a copy of Utxo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? txid = null,Object? vout = null,Object? value = null,}) {
  return _then(_self.copyWith(
txid: null == txid ? _self.txid : txid // ignore: cast_nullable_to_non_nullable
as String,vout: null == vout ? _self.vout : vout // ignore: cast_nullable_to_non_nullable
as int,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Utxo].
extension UtxoPatterns on Utxo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Utxo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Utxo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Utxo value)  $default,){
final _that = this;
switch (_that) {
case _Utxo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Utxo value)?  $default,){
final _that = this;
switch (_that) {
case _Utxo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String txid,  int vout,  int value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Utxo() when $default != null:
return $default(_that.txid,_that.vout,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String txid,  int vout,  int value)  $default,) {final _that = this;
switch (_that) {
case _Utxo():
return $default(_that.txid,_that.vout,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String txid,  int vout,  int value)?  $default,) {final _that = this;
switch (_that) {
case _Utxo() when $default != null:
return $default(_that.txid,_that.vout,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Utxo with DiagnosticableTreeMixin implements Utxo {
  const _Utxo({required this.txid, required this.vout, required this.value});
  factory _Utxo.fromJson(Map<String, dynamic> json) => _$UtxoFromJson(json);

@override final  String txid;
@override final  int vout;
@override final  int value;

/// Create a copy of Utxo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UtxoCopyWith<_Utxo> get copyWith => __$UtxoCopyWithImpl<_Utxo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UtxoToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'Utxo'))
    ..add(DiagnosticsProperty('txid', txid))..add(DiagnosticsProperty('vout', vout))..add(DiagnosticsProperty('value', value));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Utxo&&(identical(other.txid, txid) || other.txid == txid)&&(identical(other.vout, vout) || other.vout == vout)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,txid,vout,value);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'Utxo(txid: $txid, vout: $vout, value: $value)';
}


}

/// @nodoc
abstract mixin class _$UtxoCopyWith<$Res> implements $UtxoCopyWith<$Res> {
  factory _$UtxoCopyWith(_Utxo value, $Res Function(_Utxo) _then) = __$UtxoCopyWithImpl;
@override @useResult
$Res call({
 String txid, int vout, int value
});




}
/// @nodoc
class __$UtxoCopyWithImpl<$Res>
    implements _$UtxoCopyWith<$Res> {
  __$UtxoCopyWithImpl(this._self, this._then);

  final _Utxo _self;
  final $Res Function(_Utxo) _then;

/// Create a copy of Utxo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? txid = null,Object? vout = null,Object? value = null,}) {
  return _then(_Utxo(
txid: null == txid ? _self.txid : txid // ignore: cast_nullable_to_non_nullable
as String,vout: null == vout ? _self.vout : vout // ignore: cast_nullable_to_non_nullable
as int,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
