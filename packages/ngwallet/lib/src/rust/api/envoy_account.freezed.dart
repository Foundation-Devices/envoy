// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'envoy_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EnvoyAccount {

 String get name; String get color; String? get deviceSerial; String? get dateAdded; AddressType get preferredAddressType; bool get seedHasPassphrase; int get index; List<NgDescriptor> get descriptors; String? get dateSynced; Network get network; String get id; List<(String, AddressType)> get nextAddress; BigInt get balance; BigInt get unlockedBalance; bool get isHot; List<BitcoinTransaction> get transactions; List<Output> get utxo; List<String> get tags; String get xfp; List<(AddressType, String)> get externalPublicDescriptors; bool get archived;
/// Create a copy of EnvoyAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnvoyAccountCopyWith<EnvoyAccount> get copyWith => _$EnvoyAccountCopyWithImpl<EnvoyAccount>(this as EnvoyAccount, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnvoyAccount&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.deviceSerial, deviceSerial) || other.deviceSerial == deviceSerial)&&(identical(other.dateAdded, dateAdded) || other.dateAdded == dateAdded)&&(identical(other.preferredAddressType, preferredAddressType) || other.preferredAddressType == preferredAddressType)&&(identical(other.seedHasPassphrase, seedHasPassphrase) || other.seedHasPassphrase == seedHasPassphrase)&&(identical(other.index, index) || other.index == index)&&const DeepCollectionEquality().equals(other.descriptors, descriptors)&&(identical(other.dateSynced, dateSynced) || other.dateSynced == dateSynced)&&(identical(other.network, network) || other.network == network)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.nextAddress, nextAddress)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.unlockedBalance, unlockedBalance) || other.unlockedBalance == unlockedBalance)&&(identical(other.isHot, isHot) || other.isHot == isHot)&&const DeepCollectionEquality().equals(other.transactions, transactions)&&const DeepCollectionEquality().equals(other.utxo, utxo)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.xfp, xfp) || other.xfp == xfp)&&const DeepCollectionEquality().equals(other.externalPublicDescriptors, externalPublicDescriptors)&&(identical(other.archived, archived) || other.archived == archived));
}


@override
int get hashCode => Object.hashAll([runtimeType,name,color,deviceSerial,dateAdded,preferredAddressType,seedHasPassphrase,index,const DeepCollectionEquality().hash(descriptors),dateSynced,network,id,const DeepCollectionEquality().hash(nextAddress),balance,unlockedBalance,isHot,const DeepCollectionEquality().hash(transactions),const DeepCollectionEquality().hash(utxo),const DeepCollectionEquality().hash(tags),xfp,const DeepCollectionEquality().hash(externalPublicDescriptors),archived]);

@override
String toString() {
  return 'EnvoyAccount(name: $name, color: $color, deviceSerial: $deviceSerial, dateAdded: $dateAdded, preferredAddressType: $preferredAddressType, seedHasPassphrase: $seedHasPassphrase, index: $index, descriptors: $descriptors, dateSynced: $dateSynced, network: $network, id: $id, nextAddress: $nextAddress, balance: $balance, unlockedBalance: $unlockedBalance, isHot: $isHot, transactions: $transactions, utxo: $utxo, tags: $tags, xfp: $xfp, externalPublicDescriptors: $externalPublicDescriptors, archived: $archived)';
}


}

/// @nodoc
abstract mixin class $EnvoyAccountCopyWith<$Res>  {
  factory $EnvoyAccountCopyWith(EnvoyAccount value, $Res Function(EnvoyAccount) _then) = _$EnvoyAccountCopyWithImpl;
@useResult
$Res call({
 String name, String color, String? deviceSerial, String? dateAdded, AddressType preferredAddressType, bool seedHasPassphrase, int index, List<NgDescriptor> descriptors, String? dateSynced, Network network, String id, List<(String, AddressType)> nextAddress, BigInt balance, BigInt unlockedBalance, bool isHot, List<BitcoinTransaction> transactions, List<Output> utxo, List<String> tags, String xfp, List<(AddressType, String)> externalPublicDescriptors, bool archived
});




}
/// @nodoc
class _$EnvoyAccountCopyWithImpl<$Res>
    implements $EnvoyAccountCopyWith<$Res> {
  _$EnvoyAccountCopyWithImpl(this._self, this._then);

  final EnvoyAccount _self;
  final $Res Function(EnvoyAccount) _then;

/// Create a copy of EnvoyAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? color = null,Object? deviceSerial = freezed,Object? dateAdded = freezed,Object? preferredAddressType = null,Object? seedHasPassphrase = null,Object? index = null,Object? descriptors = null,Object? dateSynced = freezed,Object? network = null,Object? id = null,Object? nextAddress = null,Object? balance = null,Object? unlockedBalance = null,Object? isHot = null,Object? transactions = null,Object? utxo = null,Object? tags = null,Object? xfp = null,Object? externalPublicDescriptors = null,Object? archived = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,dateAdded: freezed == dateAdded ? _self.dateAdded : dateAdded // ignore: cast_nullable_to_non_nullable
as String?,preferredAddressType: null == preferredAddressType ? _self.preferredAddressType : preferredAddressType // ignore: cast_nullable_to_non_nullable
as AddressType,seedHasPassphrase: null == seedHasPassphrase ? _self.seedHasPassphrase : seedHasPassphrase // ignore: cast_nullable_to_non_nullable
as bool,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,descriptors: null == descriptors ? _self.descriptors : descriptors // ignore: cast_nullable_to_non_nullable
as List<NgDescriptor>,dateSynced: freezed == dateSynced ? _self.dateSynced : dateSynced // ignore: cast_nullable_to_non_nullable
as String?,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as Network,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nextAddress: null == nextAddress ? _self.nextAddress : nextAddress // ignore: cast_nullable_to_non_nullable
as List<(String, AddressType)>,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as BigInt,unlockedBalance: null == unlockedBalance ? _self.unlockedBalance : unlockedBalance // ignore: cast_nullable_to_non_nullable
as BigInt,isHot: null == isHot ? _self.isHot : isHot // ignore: cast_nullable_to_non_nullable
as bool,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<BitcoinTransaction>,utxo: null == utxo ? _self.utxo : utxo // ignore: cast_nullable_to_non_nullable
as List<Output>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,xfp: null == xfp ? _self.xfp : xfp // ignore: cast_nullable_to_non_nullable
as String,externalPublicDescriptors: null == externalPublicDescriptors ? _self.externalPublicDescriptors : externalPublicDescriptors // ignore: cast_nullable_to_non_nullable
as List<(AddressType, String)>,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EnvoyAccount].
extension EnvoyAccountPatterns on EnvoyAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnvoyAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnvoyAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnvoyAccount value)  $default,){
final _that = this;
switch (_that) {
case _EnvoyAccount():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnvoyAccount value)?  $default,){
final _that = this;
switch (_that) {
case _EnvoyAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String color,  String? deviceSerial,  String? dateAdded,  AddressType preferredAddressType,  bool seedHasPassphrase,  int index,  List<NgDescriptor> descriptors,  String? dateSynced,  Network network,  String id,  List<(String, AddressType)> nextAddress,  BigInt balance,  BigInt unlockedBalance,  bool isHot,  List<BitcoinTransaction> transactions,  List<Output> utxo,  List<String> tags,  String xfp,  List<(AddressType, String)> externalPublicDescriptors,  bool archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnvoyAccount() when $default != null:
return $default(_that.name,_that.color,_that.deviceSerial,_that.dateAdded,_that.preferredAddressType,_that.seedHasPassphrase,_that.index,_that.descriptors,_that.dateSynced,_that.network,_that.id,_that.nextAddress,_that.balance,_that.unlockedBalance,_that.isHot,_that.transactions,_that.utxo,_that.tags,_that.xfp,_that.externalPublicDescriptors,_that.archived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String color,  String? deviceSerial,  String? dateAdded,  AddressType preferredAddressType,  bool seedHasPassphrase,  int index,  List<NgDescriptor> descriptors,  String? dateSynced,  Network network,  String id,  List<(String, AddressType)> nextAddress,  BigInt balance,  BigInt unlockedBalance,  bool isHot,  List<BitcoinTransaction> transactions,  List<Output> utxo,  List<String> tags,  String xfp,  List<(AddressType, String)> externalPublicDescriptors,  bool archived)  $default,) {final _that = this;
switch (_that) {
case _EnvoyAccount():
return $default(_that.name,_that.color,_that.deviceSerial,_that.dateAdded,_that.preferredAddressType,_that.seedHasPassphrase,_that.index,_that.descriptors,_that.dateSynced,_that.network,_that.id,_that.nextAddress,_that.balance,_that.unlockedBalance,_that.isHot,_that.transactions,_that.utxo,_that.tags,_that.xfp,_that.externalPublicDescriptors,_that.archived);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String color,  String? deviceSerial,  String? dateAdded,  AddressType preferredAddressType,  bool seedHasPassphrase,  int index,  List<NgDescriptor> descriptors,  String? dateSynced,  Network network,  String id,  List<(String, AddressType)> nextAddress,  BigInt balance,  BigInt unlockedBalance,  bool isHot,  List<BitcoinTransaction> transactions,  List<Output> utxo,  List<String> tags,  String xfp,  List<(AddressType, String)> externalPublicDescriptors,  bool archived)?  $default,) {final _that = this;
switch (_that) {
case _EnvoyAccount() when $default != null:
return $default(_that.name,_that.color,_that.deviceSerial,_that.dateAdded,_that.preferredAddressType,_that.seedHasPassphrase,_that.index,_that.descriptors,_that.dateSynced,_that.network,_that.id,_that.nextAddress,_that.balance,_that.unlockedBalance,_that.isHot,_that.transactions,_that.utxo,_that.tags,_that.xfp,_that.externalPublicDescriptors,_that.archived);case _:
  return null;

}
}

}

/// @nodoc


class _EnvoyAccount implements EnvoyAccount {
  const _EnvoyAccount({required this.name, required this.color, this.deviceSerial, this.dateAdded, required this.preferredAddressType, required this.seedHasPassphrase, required this.index, required final  List<NgDescriptor> descriptors, this.dateSynced, required this.network, required this.id, required final  List<(String, AddressType)> nextAddress, required this.balance, required this.unlockedBalance, required this.isHot, required final  List<BitcoinTransaction> transactions, required final  List<Output> utxo, required final  List<String> tags, required this.xfp, required final  List<(AddressType, String)> externalPublicDescriptors, required this.archived}): _descriptors = descriptors,_nextAddress = nextAddress,_transactions = transactions,_utxo = utxo,_tags = tags,_externalPublicDescriptors = externalPublicDescriptors;


@override final  String name;
@override final  String color;
@override final  String? deviceSerial;
@override final  String? dateAdded;
@override final  AddressType preferredAddressType;
@override final  bool seedHasPassphrase;
@override final  int index;
 final  List<NgDescriptor> _descriptors;
@override List<NgDescriptor> get descriptors {
  if (_descriptors is EqualUnmodifiableListView) return _descriptors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_descriptors);
}

@override final  String? dateSynced;
@override final  Network network;
@override final  String id;
 final  List<(String, AddressType)> _nextAddress;
@override List<(String, AddressType)> get nextAddress {
  if (_nextAddress is EqualUnmodifiableListView) return _nextAddress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nextAddress);
}

@override final  BigInt balance;
@override final  BigInt unlockedBalance;
@override final  bool isHot;
 final  List<BitcoinTransaction> _transactions;
@override List<BitcoinTransaction> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

 final  List<Output> _utxo;
@override List<Output> get utxo {
  if (_utxo is EqualUnmodifiableListView) return _utxo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_utxo);
}

 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String xfp;
 final  List<(AddressType, String)> _externalPublicDescriptors;
@override List<(AddressType, String)> get externalPublicDescriptors {
  if (_externalPublicDescriptors is EqualUnmodifiableListView) return _externalPublicDescriptors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_externalPublicDescriptors);
}

@override final  bool archived;

/// Create a copy of EnvoyAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnvoyAccountCopyWith<_EnvoyAccount> get copyWith => __$EnvoyAccountCopyWithImpl<_EnvoyAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnvoyAccount&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.deviceSerial, deviceSerial) || other.deviceSerial == deviceSerial)&&(identical(other.dateAdded, dateAdded) || other.dateAdded == dateAdded)&&(identical(other.preferredAddressType, preferredAddressType) || other.preferredAddressType == preferredAddressType)&&(identical(other.seedHasPassphrase, seedHasPassphrase) || other.seedHasPassphrase == seedHasPassphrase)&&(identical(other.index, index) || other.index == index)&&const DeepCollectionEquality().equals(other._descriptors, _descriptors)&&(identical(other.dateSynced, dateSynced) || other.dateSynced == dateSynced)&&(identical(other.network, network) || other.network == network)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._nextAddress, _nextAddress)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.unlockedBalance, unlockedBalance) || other.unlockedBalance == unlockedBalance)&&(identical(other.isHot, isHot) || other.isHot == isHot)&&const DeepCollectionEquality().equals(other._transactions, _transactions)&&const DeepCollectionEquality().equals(other._utxo, _utxo)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.xfp, xfp) || other.xfp == xfp)&&const DeepCollectionEquality().equals(other._externalPublicDescriptors, _externalPublicDescriptors)&&(identical(other.archived, archived) || other.archived == archived));
}


@override
int get hashCode => Object.hashAll([runtimeType,name,color,deviceSerial,dateAdded,preferredAddressType,seedHasPassphrase,index,const DeepCollectionEquality().hash(_descriptors),dateSynced,network,id,const DeepCollectionEquality().hash(_nextAddress),balance,unlockedBalance,isHot,const DeepCollectionEquality().hash(_transactions),const DeepCollectionEquality().hash(_utxo),const DeepCollectionEquality().hash(_tags),xfp,const DeepCollectionEquality().hash(_externalPublicDescriptors),archived]);

@override
String toString() {
  return 'EnvoyAccount(name: $name, color: $color, deviceSerial: $deviceSerial, dateAdded: $dateAdded, preferredAddressType: $preferredAddressType, seedHasPassphrase: $seedHasPassphrase, index: $index, descriptors: $descriptors, dateSynced: $dateSynced, network: $network, id: $id, nextAddress: $nextAddress, balance: $balance, unlockedBalance: $unlockedBalance, isHot: $isHot, transactions: $transactions, utxo: $utxo, tags: $tags, xfp: $xfp, externalPublicDescriptors: $externalPublicDescriptors, archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$EnvoyAccountCopyWith<$Res> implements $EnvoyAccountCopyWith<$Res> {
  factory _$EnvoyAccountCopyWith(_EnvoyAccount value, $Res Function(_EnvoyAccount) _then) = __$EnvoyAccountCopyWithImpl;
@override @useResult
$Res call({
 String name, String color, String? deviceSerial, String? dateAdded, AddressType preferredAddressType, bool seedHasPassphrase, int index, List<NgDescriptor> descriptors, String? dateSynced, Network network, String id, List<(String, AddressType)> nextAddress, BigInt balance, BigInt unlockedBalance, bool isHot, List<BitcoinTransaction> transactions, List<Output> utxo, List<String> tags, String xfp, List<(AddressType, String)> externalPublicDescriptors, bool archived
});




}
/// @nodoc
class __$EnvoyAccountCopyWithImpl<$Res>
    implements _$EnvoyAccountCopyWith<$Res> {
  __$EnvoyAccountCopyWithImpl(this._self, this._then);

  final _EnvoyAccount _self;
  final $Res Function(_EnvoyAccount) _then;

/// Create a copy of EnvoyAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? color = null,Object? deviceSerial = freezed,Object? dateAdded = freezed,Object? preferredAddressType = null,Object? seedHasPassphrase = null,Object? index = null,Object? descriptors = null,Object? dateSynced = freezed,Object? network = null,Object? id = null,Object? nextAddress = null,Object? balance = null,Object? unlockedBalance = null,Object? isHot = null,Object? transactions = null,Object? utxo = null,Object? tags = null,Object? xfp = null,Object? externalPublicDescriptors = null,Object? archived = null,}) {
  return _then(_EnvoyAccount(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,dateAdded: freezed == dateAdded ? _self.dateAdded : dateAdded // ignore: cast_nullable_to_non_nullable
as String?,preferredAddressType: null == preferredAddressType ? _self.preferredAddressType : preferredAddressType // ignore: cast_nullable_to_non_nullable
as AddressType,seedHasPassphrase: null == seedHasPassphrase ? _self.seedHasPassphrase : seedHasPassphrase // ignore: cast_nullable_to_non_nullable
as bool,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,descriptors: null == descriptors ? _self._descriptors : descriptors // ignore: cast_nullable_to_non_nullable
as List<NgDescriptor>,dateSynced: freezed == dateSynced ? _self.dateSynced : dateSynced // ignore: cast_nullable_to_non_nullable
as String?,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as Network,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nextAddress: null == nextAddress ? _self._nextAddress : nextAddress // ignore: cast_nullable_to_non_nullable
as List<(String, AddressType)>,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as BigInt,unlockedBalance: null == unlockedBalance ? _self.unlockedBalance : unlockedBalance // ignore: cast_nullable_to_non_nullable
as BigInt,isHot: null == isHot ? _self.isHot : isHot // ignore: cast_nullable_to_non_nullable
as bool,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<BitcoinTransaction>,utxo: null == utxo ? _self._utxo : utxo // ignore: cast_nullable_to_non_nullable
as List<Output>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,xfp: null == xfp ? _self.xfp : xfp // ignore: cast_nullable_to_non_nullable
as String,externalPublicDescriptors: null == externalPublicDescriptors ? _self._externalPublicDescriptors : externalPublicDescriptors // ignore: cast_nullable_to_non_nullable
as List<(AddressType, String)>,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
