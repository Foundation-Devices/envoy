// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'errors.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BroadcastError {

 String get field0;
/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastErrorCopyWith<BroadcastError> get copyWith => _$BroadcastErrorCopyWithImpl<BroadcastError>(this as BroadcastError, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastError&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'BroadcastError(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $BroadcastErrorCopyWith<$Res>  {
  factory $BroadcastErrorCopyWith(BroadcastError value, $Res Function(BroadcastError) _then) = _$BroadcastErrorCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$BroadcastErrorCopyWithImpl<$Res>
    implements $BroadcastErrorCopyWith<$Res> {
  _$BroadcastErrorCopyWithImpl(this._self, this._then);

  final BroadcastError _self;
  final $Res Function(BroadcastError) _then;

/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field0 = null,}) {
  return _then(_self.copyWith(
field0: null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BroadcastError].
extension BroadcastErrorPatterns on BroadcastError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BroadcastError_NetworkError value)?  networkError,TResult Function( BroadcastError_ConsensusError value)?  consensusError,TResult Function( BroadcastError_Message value)?  message,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BroadcastError_NetworkError() when networkError != null:
return networkError(_that);case BroadcastError_ConsensusError() when consensusError != null:
return consensusError(_that);case BroadcastError_Message() when message != null:
return message(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BroadcastError_NetworkError value)  networkError,required TResult Function( BroadcastError_ConsensusError value)  consensusError,required TResult Function( BroadcastError_Message value)  message,}){
final _that = this;
switch (_that) {
case BroadcastError_NetworkError():
return networkError(_that);case BroadcastError_ConsensusError():
return consensusError(_that);case BroadcastError_Message():
return message(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BroadcastError_NetworkError value)?  networkError,TResult? Function( BroadcastError_ConsensusError value)?  consensusError,TResult? Function( BroadcastError_Message value)?  message,}){
final _that = this;
switch (_that) {
case BroadcastError_NetworkError() when networkError != null:
return networkError(_that);case BroadcastError_ConsensusError() when consensusError != null:
return consensusError(_that);case BroadcastError_Message() when message != null:
return message(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  networkError,TResult Function( String field0)?  consensusError,TResult Function( String field0)?  message,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BroadcastError_NetworkError() when networkError != null:
return networkError(_that.field0);case BroadcastError_ConsensusError() when consensusError != null:
return consensusError(_that.field0);case BroadcastError_Message() when message != null:
return message(_that.field0);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  networkError,required TResult Function( String field0)  consensusError,required TResult Function( String field0)  message,}) {final _that = this;
switch (_that) {
case BroadcastError_NetworkError():
return networkError(_that.field0);case BroadcastError_ConsensusError():
return consensusError(_that.field0);case BroadcastError_Message():
return message(_that.field0);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  networkError,TResult? Function( String field0)?  consensusError,TResult? Function( String field0)?  message,}) {final _that = this;
switch (_that) {
case BroadcastError_NetworkError() when networkError != null:
return networkError(_that.field0);case BroadcastError_ConsensusError() when consensusError != null:
return consensusError(_that.field0);case BroadcastError_Message() when message != null:
return message(_that.field0);case _:
  return null;

}
}

}

/// @nodoc


class BroadcastError_NetworkError extends BroadcastError {
  const BroadcastError_NetworkError(this.field0): super._();


@override final  String field0;

/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastError_NetworkErrorCopyWith<BroadcastError_NetworkError> get copyWith => _$BroadcastError_NetworkErrorCopyWithImpl<BroadcastError_NetworkError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastError_NetworkError&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'BroadcastError.networkError(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $BroadcastError_NetworkErrorCopyWith<$Res> implements $BroadcastErrorCopyWith<$Res> {
  factory $BroadcastError_NetworkErrorCopyWith(BroadcastError_NetworkError value, $Res Function(BroadcastError_NetworkError) _then) = _$BroadcastError_NetworkErrorCopyWithImpl;
@override @useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$BroadcastError_NetworkErrorCopyWithImpl<$Res>
    implements $BroadcastError_NetworkErrorCopyWith<$Res> {
  _$BroadcastError_NetworkErrorCopyWithImpl(this._self, this._then);

  final BroadcastError_NetworkError _self;
  final $Res Function(BroadcastError_NetworkError) _then;

/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(BroadcastError_NetworkError(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BroadcastError_ConsensusError extends BroadcastError {
  const BroadcastError_ConsensusError(this.field0): super._();


@override final  String field0;

/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastError_ConsensusErrorCopyWith<BroadcastError_ConsensusError> get copyWith => _$BroadcastError_ConsensusErrorCopyWithImpl<BroadcastError_ConsensusError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastError_ConsensusError&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'BroadcastError.consensusError(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $BroadcastError_ConsensusErrorCopyWith<$Res> implements $BroadcastErrorCopyWith<$Res> {
  factory $BroadcastError_ConsensusErrorCopyWith(BroadcastError_ConsensusError value, $Res Function(BroadcastError_ConsensusError) _then) = _$BroadcastError_ConsensusErrorCopyWithImpl;
@override @useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$BroadcastError_ConsensusErrorCopyWithImpl<$Res>
    implements $BroadcastError_ConsensusErrorCopyWith<$Res> {
  _$BroadcastError_ConsensusErrorCopyWithImpl(this._self, this._then);

  final BroadcastError_ConsensusError _self;
  final $Res Function(BroadcastError_ConsensusError) _then;

/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(BroadcastError_ConsensusError(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BroadcastError_Message extends BroadcastError {
  const BroadcastError_Message(this.field0): super._();


@override final  String field0;

/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastError_MessageCopyWith<BroadcastError_Message> get copyWith => _$BroadcastError_MessageCopyWithImpl<BroadcastError_Message>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastError_Message&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'BroadcastError.message(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $BroadcastError_MessageCopyWith<$Res> implements $BroadcastErrorCopyWith<$Res> {
  factory $BroadcastError_MessageCopyWith(BroadcastError_Message value, $Res Function(BroadcastError_Message) _then) = _$BroadcastError_MessageCopyWithImpl;
@override @useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$BroadcastError_MessageCopyWithImpl<$Res>
    implements $BroadcastError_MessageCopyWith<$Res> {
  _$BroadcastError_MessageCopyWithImpl(this._self, this._then);

  final BroadcastError_Message _self;
  final $Res Function(BroadcastError_Message) _then;

/// Create a copy of BroadcastError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(BroadcastError_Message(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$RBFBumpFeeError {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError()';
}


}

/// @nodoc
class $RBFBumpFeeErrorCopyWith<$Res>  {
$RBFBumpFeeErrorCopyWith(RBFBumpFeeError _, $Res Function(RBFBumpFeeError) __);
}


/// Adds pattern-matching-related methods to [RBFBumpFeeError].
extension RBFBumpFeeErrorPatterns on RBFBumpFeeError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RBFBumpFeeError_InsufficientFunds value)?  insufficientFunds,TResult Function( RBFBumpFeeError_ComposeBumpTxError value)?  composeBumpTxError,TResult Function( RBFBumpFeeError_ComposeTxError value)?  composeTxError,TResult Function( RBFBumpFeeError_ChangeOutputLocked value)?  changeOutputLocked,TResult Function( RBFBumpFeeError_UnknownUtxo value)?  unknownUtxo,TResult Function( RBFBumpFeeError_TransactionNotFound value)?  transactionNotFound,TResult Function( RBFBumpFeeError_TransactionConfirmed value)?  transactionConfirmed,TResult Function( RBFBumpFeeError_IrreplaceableTransaction value)?  irreplaceableTransaction,TResult Function( RBFBumpFeeError_FeeRateUnavailable value)?  feeRateUnavailable,TResult Function( RBFBumpFeeError_UnableToAccessWallet value)?  unableToAccessWallet,TResult Function( RBFBumpFeeError_UnableToAddForeignUtxo value)?  unableToAddForeignUtxo,TResult Function( RBFBumpFeeError_WalletNotAvailable value)?  walletNotAvailable,TResult Function( RBFBumpFeeError_LockedUtxoSelected value)?  lockedUtxoSelected,TResult Function( RBFBumpFeeError_UnrecordedTransaction value)?  unrecordedTransaction,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RBFBumpFeeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds(_that);case RBFBumpFeeError_ComposeBumpTxError() when composeBumpTxError != null:
return composeBumpTxError(_that);case RBFBumpFeeError_ComposeTxError() when composeTxError != null:
return composeTxError(_that);case RBFBumpFeeError_ChangeOutputLocked() when changeOutputLocked != null:
return changeOutputLocked(_that);case RBFBumpFeeError_UnknownUtxo() when unknownUtxo != null:
return unknownUtxo(_that);case RBFBumpFeeError_TransactionNotFound() when transactionNotFound != null:
return transactionNotFound(_that);case RBFBumpFeeError_TransactionConfirmed() when transactionConfirmed != null:
return transactionConfirmed(_that);case RBFBumpFeeError_IrreplaceableTransaction() when irreplaceableTransaction != null:
return irreplaceableTransaction(_that);case RBFBumpFeeError_FeeRateUnavailable() when feeRateUnavailable != null:
return feeRateUnavailable(_that);case RBFBumpFeeError_UnableToAccessWallet() when unableToAccessWallet != null:
return unableToAccessWallet(_that);case RBFBumpFeeError_UnableToAddForeignUtxo() when unableToAddForeignUtxo != null:
return unableToAddForeignUtxo(_that);case RBFBumpFeeError_WalletNotAvailable() when walletNotAvailable != null:
return walletNotAvailable(_that);case RBFBumpFeeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that);case RBFBumpFeeError_UnrecordedTransaction() when unrecordedTransaction != null:
return unrecordedTransaction(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RBFBumpFeeError_InsufficientFunds value)  insufficientFunds,required TResult Function( RBFBumpFeeError_ComposeBumpTxError value)  composeBumpTxError,required TResult Function( RBFBumpFeeError_ComposeTxError value)  composeTxError,required TResult Function( RBFBumpFeeError_ChangeOutputLocked value)  changeOutputLocked,required TResult Function( RBFBumpFeeError_UnknownUtxo value)  unknownUtxo,required TResult Function( RBFBumpFeeError_TransactionNotFound value)  transactionNotFound,required TResult Function( RBFBumpFeeError_TransactionConfirmed value)  transactionConfirmed,required TResult Function( RBFBumpFeeError_IrreplaceableTransaction value)  irreplaceableTransaction,required TResult Function( RBFBumpFeeError_FeeRateUnavailable value)  feeRateUnavailable,required TResult Function( RBFBumpFeeError_UnableToAccessWallet value)  unableToAccessWallet,required TResult Function( RBFBumpFeeError_UnableToAddForeignUtxo value)  unableToAddForeignUtxo,required TResult Function( RBFBumpFeeError_WalletNotAvailable value)  walletNotAvailable,required TResult Function( RBFBumpFeeError_LockedUtxoSelected value)  lockedUtxoSelected,required TResult Function( RBFBumpFeeError_UnrecordedTransaction value)  unrecordedTransaction,}){
final _that = this;
switch (_that) {
case RBFBumpFeeError_InsufficientFunds():
return insufficientFunds(_that);case RBFBumpFeeError_ComposeBumpTxError():
return composeBumpTxError(_that);case RBFBumpFeeError_ComposeTxError():
return composeTxError(_that);case RBFBumpFeeError_ChangeOutputLocked():
return changeOutputLocked(_that);case RBFBumpFeeError_UnknownUtxo():
return unknownUtxo(_that);case RBFBumpFeeError_TransactionNotFound():
return transactionNotFound(_that);case RBFBumpFeeError_TransactionConfirmed():
return transactionConfirmed(_that);case RBFBumpFeeError_IrreplaceableTransaction():
return irreplaceableTransaction(_that);case RBFBumpFeeError_FeeRateUnavailable():
return feeRateUnavailable(_that);case RBFBumpFeeError_UnableToAccessWallet():
return unableToAccessWallet(_that);case RBFBumpFeeError_UnableToAddForeignUtxo():
return unableToAddForeignUtxo(_that);case RBFBumpFeeError_WalletNotAvailable():
return walletNotAvailable(_that);case RBFBumpFeeError_LockedUtxoSelected():
return lockedUtxoSelected(_that);case RBFBumpFeeError_UnrecordedTransaction():
return unrecordedTransaction(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RBFBumpFeeError_InsufficientFunds value)?  insufficientFunds,TResult? Function( RBFBumpFeeError_ComposeBumpTxError value)?  composeBumpTxError,TResult? Function( RBFBumpFeeError_ComposeTxError value)?  composeTxError,TResult? Function( RBFBumpFeeError_ChangeOutputLocked value)?  changeOutputLocked,TResult? Function( RBFBumpFeeError_UnknownUtxo value)?  unknownUtxo,TResult? Function( RBFBumpFeeError_TransactionNotFound value)?  transactionNotFound,TResult? Function( RBFBumpFeeError_TransactionConfirmed value)?  transactionConfirmed,TResult? Function( RBFBumpFeeError_IrreplaceableTransaction value)?  irreplaceableTransaction,TResult? Function( RBFBumpFeeError_FeeRateUnavailable value)?  feeRateUnavailable,TResult? Function( RBFBumpFeeError_UnableToAccessWallet value)?  unableToAccessWallet,TResult? Function( RBFBumpFeeError_UnableToAddForeignUtxo value)?  unableToAddForeignUtxo,TResult? Function( RBFBumpFeeError_WalletNotAvailable value)?  walletNotAvailable,TResult? Function( RBFBumpFeeError_LockedUtxoSelected value)?  lockedUtxoSelected,TResult? Function( RBFBumpFeeError_UnrecordedTransaction value)?  unrecordedTransaction,}){
final _that = this;
switch (_that) {
case RBFBumpFeeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds(_that);case RBFBumpFeeError_ComposeBumpTxError() when composeBumpTxError != null:
return composeBumpTxError(_that);case RBFBumpFeeError_ComposeTxError() when composeTxError != null:
return composeTxError(_that);case RBFBumpFeeError_ChangeOutputLocked() when changeOutputLocked != null:
return changeOutputLocked(_that);case RBFBumpFeeError_UnknownUtxo() when unknownUtxo != null:
return unknownUtxo(_that);case RBFBumpFeeError_TransactionNotFound() when transactionNotFound != null:
return transactionNotFound(_that);case RBFBumpFeeError_TransactionConfirmed() when transactionConfirmed != null:
return transactionConfirmed(_that);case RBFBumpFeeError_IrreplaceableTransaction() when irreplaceableTransaction != null:
return irreplaceableTransaction(_that);case RBFBumpFeeError_FeeRateUnavailable() when feeRateUnavailable != null:
return feeRateUnavailable(_that);case RBFBumpFeeError_UnableToAccessWallet() when unableToAccessWallet != null:
return unableToAccessWallet(_that);case RBFBumpFeeError_UnableToAddForeignUtxo() when unableToAddForeignUtxo != null:
return unableToAddForeignUtxo(_that);case RBFBumpFeeError_WalletNotAvailable() when walletNotAvailable != null:
return walletNotAvailable(_that);case RBFBumpFeeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that);case RBFBumpFeeError_UnrecordedTransaction() when unrecordedTransaction != null:
return unrecordedTransaction(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  insufficientFunds,TResult Function( String field0)?  composeBumpTxError,TResult Function( String field0)?  composeTxError,TResult Function()?  changeOutputLocked,TResult Function( String field0)?  unknownUtxo,TResult Function()?  transactionNotFound,TResult Function( String field0)?  transactionConfirmed,TResult Function( String field0)?  irreplaceableTransaction,TResult Function()?  feeRateUnavailable,TResult Function()?  unableToAccessWallet,TResult Function( String field0)?  unableToAddForeignUtxo,TResult Function()?  walletNotAvailable,TResult Function( List<String> field0)?  lockedUtxoSelected,TResult Function()?  unrecordedTransaction,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RBFBumpFeeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds();case RBFBumpFeeError_ComposeBumpTxError() when composeBumpTxError != null:
return composeBumpTxError(_that.field0);case RBFBumpFeeError_ComposeTxError() when composeTxError != null:
return composeTxError(_that.field0);case RBFBumpFeeError_ChangeOutputLocked() when changeOutputLocked != null:
return changeOutputLocked();case RBFBumpFeeError_UnknownUtxo() when unknownUtxo != null:
return unknownUtxo(_that.field0);case RBFBumpFeeError_TransactionNotFound() when transactionNotFound != null:
return transactionNotFound();case RBFBumpFeeError_TransactionConfirmed() when transactionConfirmed != null:
return transactionConfirmed(_that.field0);case RBFBumpFeeError_IrreplaceableTransaction() when irreplaceableTransaction != null:
return irreplaceableTransaction(_that.field0);case RBFBumpFeeError_FeeRateUnavailable() when feeRateUnavailable != null:
return feeRateUnavailable();case RBFBumpFeeError_UnableToAccessWallet() when unableToAccessWallet != null:
return unableToAccessWallet();case RBFBumpFeeError_UnableToAddForeignUtxo() when unableToAddForeignUtxo != null:
return unableToAddForeignUtxo(_that.field0);case RBFBumpFeeError_WalletNotAvailable() when walletNotAvailable != null:
return walletNotAvailable();case RBFBumpFeeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that.field0);case RBFBumpFeeError_UnrecordedTransaction() when unrecordedTransaction != null:
return unrecordedTransaction();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  insufficientFunds,required TResult Function( String field0)  composeBumpTxError,required TResult Function( String field0)  composeTxError,required TResult Function()  changeOutputLocked,required TResult Function( String field0)  unknownUtxo,required TResult Function()  transactionNotFound,required TResult Function( String field0)  transactionConfirmed,required TResult Function( String field0)  irreplaceableTransaction,required TResult Function()  feeRateUnavailable,required TResult Function()  unableToAccessWallet,required TResult Function( String field0)  unableToAddForeignUtxo,required TResult Function()  walletNotAvailable,required TResult Function( List<String> field0)  lockedUtxoSelected,required TResult Function()  unrecordedTransaction,}) {final _that = this;
switch (_that) {
case RBFBumpFeeError_InsufficientFunds():
return insufficientFunds();case RBFBumpFeeError_ComposeBumpTxError():
return composeBumpTxError(_that.field0);case RBFBumpFeeError_ComposeTxError():
return composeTxError(_that.field0);case RBFBumpFeeError_ChangeOutputLocked():
return changeOutputLocked();case RBFBumpFeeError_UnknownUtxo():
return unknownUtxo(_that.field0);case RBFBumpFeeError_TransactionNotFound():
return transactionNotFound();case RBFBumpFeeError_TransactionConfirmed():
return transactionConfirmed(_that.field0);case RBFBumpFeeError_IrreplaceableTransaction():
return irreplaceableTransaction(_that.field0);case RBFBumpFeeError_FeeRateUnavailable():
return feeRateUnavailable();case RBFBumpFeeError_UnableToAccessWallet():
return unableToAccessWallet();case RBFBumpFeeError_UnableToAddForeignUtxo():
return unableToAddForeignUtxo(_that.field0);case RBFBumpFeeError_WalletNotAvailable():
return walletNotAvailable();case RBFBumpFeeError_LockedUtxoSelected():
return lockedUtxoSelected(_that.field0);case RBFBumpFeeError_UnrecordedTransaction():
return unrecordedTransaction();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  insufficientFunds,TResult? Function( String field0)?  composeBumpTxError,TResult? Function( String field0)?  composeTxError,TResult? Function()?  changeOutputLocked,TResult? Function( String field0)?  unknownUtxo,TResult? Function()?  transactionNotFound,TResult? Function( String field0)?  transactionConfirmed,TResult? Function( String field0)?  irreplaceableTransaction,TResult? Function()?  feeRateUnavailable,TResult? Function()?  unableToAccessWallet,TResult? Function( String field0)?  unableToAddForeignUtxo,TResult? Function()?  walletNotAvailable,TResult? Function( List<String> field0)?  lockedUtxoSelected,TResult? Function()?  unrecordedTransaction,}) {final _that = this;
switch (_that) {
case RBFBumpFeeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds();case RBFBumpFeeError_ComposeBumpTxError() when composeBumpTxError != null:
return composeBumpTxError(_that.field0);case RBFBumpFeeError_ComposeTxError() when composeTxError != null:
return composeTxError(_that.field0);case RBFBumpFeeError_ChangeOutputLocked() when changeOutputLocked != null:
return changeOutputLocked();case RBFBumpFeeError_UnknownUtxo() when unknownUtxo != null:
return unknownUtxo(_that.field0);case RBFBumpFeeError_TransactionNotFound() when transactionNotFound != null:
return transactionNotFound();case RBFBumpFeeError_TransactionConfirmed() when transactionConfirmed != null:
return transactionConfirmed(_that.field0);case RBFBumpFeeError_IrreplaceableTransaction() when irreplaceableTransaction != null:
return irreplaceableTransaction(_that.field0);case RBFBumpFeeError_FeeRateUnavailable() when feeRateUnavailable != null:
return feeRateUnavailable();case RBFBumpFeeError_UnableToAccessWallet() when unableToAccessWallet != null:
return unableToAccessWallet();case RBFBumpFeeError_UnableToAddForeignUtxo() when unableToAddForeignUtxo != null:
return unableToAddForeignUtxo(_that.field0);case RBFBumpFeeError_WalletNotAvailable() when walletNotAvailable != null:
return walletNotAvailable();case RBFBumpFeeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that.field0);case RBFBumpFeeError_UnrecordedTransaction() when unrecordedTransaction != null:
return unrecordedTransaction();case _:
  return null;

}
}

}

/// @nodoc


class RBFBumpFeeError_InsufficientFunds extends RBFBumpFeeError {
  const RBFBumpFeeError_InsufficientFunds(): super._();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_InsufficientFunds);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError.insufficientFunds()';
}


}




/// @nodoc


class RBFBumpFeeError_ComposeBumpTxError extends RBFBumpFeeError {
  const RBFBumpFeeError_ComposeBumpTxError(this.field0): super._();


 final  String field0;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RBFBumpFeeError_ComposeBumpTxErrorCopyWith<RBFBumpFeeError_ComposeBumpTxError> get copyWith => _$RBFBumpFeeError_ComposeBumpTxErrorCopyWithImpl<RBFBumpFeeError_ComposeBumpTxError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_ComposeBumpTxError&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'RBFBumpFeeError.composeBumpTxError(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $RBFBumpFeeError_ComposeBumpTxErrorCopyWith<$Res> implements $RBFBumpFeeErrorCopyWith<$Res> {
  factory $RBFBumpFeeError_ComposeBumpTxErrorCopyWith(RBFBumpFeeError_ComposeBumpTxError value, $Res Function(RBFBumpFeeError_ComposeBumpTxError) _then) = _$RBFBumpFeeError_ComposeBumpTxErrorCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$RBFBumpFeeError_ComposeBumpTxErrorCopyWithImpl<$Res>
    implements $RBFBumpFeeError_ComposeBumpTxErrorCopyWith<$Res> {
  _$RBFBumpFeeError_ComposeBumpTxErrorCopyWithImpl(this._self, this._then);

  final RBFBumpFeeError_ComposeBumpTxError _self;
  final $Res Function(RBFBumpFeeError_ComposeBumpTxError) _then;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(RBFBumpFeeError_ComposeBumpTxError(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RBFBumpFeeError_ComposeTxError extends RBFBumpFeeError {
  const RBFBumpFeeError_ComposeTxError(this.field0): super._();


 final  String field0;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RBFBumpFeeError_ComposeTxErrorCopyWith<RBFBumpFeeError_ComposeTxError> get copyWith => _$RBFBumpFeeError_ComposeTxErrorCopyWithImpl<RBFBumpFeeError_ComposeTxError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_ComposeTxError&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'RBFBumpFeeError.composeTxError(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $RBFBumpFeeError_ComposeTxErrorCopyWith<$Res> implements $RBFBumpFeeErrorCopyWith<$Res> {
  factory $RBFBumpFeeError_ComposeTxErrorCopyWith(RBFBumpFeeError_ComposeTxError value, $Res Function(RBFBumpFeeError_ComposeTxError) _then) = _$RBFBumpFeeError_ComposeTxErrorCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$RBFBumpFeeError_ComposeTxErrorCopyWithImpl<$Res>
    implements $RBFBumpFeeError_ComposeTxErrorCopyWith<$Res> {
  _$RBFBumpFeeError_ComposeTxErrorCopyWithImpl(this._self, this._then);

  final RBFBumpFeeError_ComposeTxError _self;
  final $Res Function(RBFBumpFeeError_ComposeTxError) _then;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(RBFBumpFeeError_ComposeTxError(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RBFBumpFeeError_ChangeOutputLocked extends RBFBumpFeeError {
  const RBFBumpFeeError_ChangeOutputLocked(): super._();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_ChangeOutputLocked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError.changeOutputLocked()';
}


}




/// @nodoc


class RBFBumpFeeError_UnknownUtxo extends RBFBumpFeeError {
  const RBFBumpFeeError_UnknownUtxo(this.field0): super._();


 final  String field0;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RBFBumpFeeError_UnknownUtxoCopyWith<RBFBumpFeeError_UnknownUtxo> get copyWith => _$RBFBumpFeeError_UnknownUtxoCopyWithImpl<RBFBumpFeeError_UnknownUtxo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_UnknownUtxo&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'RBFBumpFeeError.unknownUtxo(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $RBFBumpFeeError_UnknownUtxoCopyWith<$Res> implements $RBFBumpFeeErrorCopyWith<$Res> {
  factory $RBFBumpFeeError_UnknownUtxoCopyWith(RBFBumpFeeError_UnknownUtxo value, $Res Function(RBFBumpFeeError_UnknownUtxo) _then) = _$RBFBumpFeeError_UnknownUtxoCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$RBFBumpFeeError_UnknownUtxoCopyWithImpl<$Res>
    implements $RBFBumpFeeError_UnknownUtxoCopyWith<$Res> {
  _$RBFBumpFeeError_UnknownUtxoCopyWithImpl(this._self, this._then);

  final RBFBumpFeeError_UnknownUtxo _self;
  final $Res Function(RBFBumpFeeError_UnknownUtxo) _then;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(RBFBumpFeeError_UnknownUtxo(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RBFBumpFeeError_TransactionNotFound extends RBFBumpFeeError {
  const RBFBumpFeeError_TransactionNotFound(): super._();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_TransactionNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError.transactionNotFound()';
}


}




/// @nodoc


class RBFBumpFeeError_TransactionConfirmed extends RBFBumpFeeError {
  const RBFBumpFeeError_TransactionConfirmed(this.field0): super._();


 final  String field0;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RBFBumpFeeError_TransactionConfirmedCopyWith<RBFBumpFeeError_TransactionConfirmed> get copyWith => _$RBFBumpFeeError_TransactionConfirmedCopyWithImpl<RBFBumpFeeError_TransactionConfirmed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_TransactionConfirmed&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'RBFBumpFeeError.transactionConfirmed(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $RBFBumpFeeError_TransactionConfirmedCopyWith<$Res> implements $RBFBumpFeeErrorCopyWith<$Res> {
  factory $RBFBumpFeeError_TransactionConfirmedCopyWith(RBFBumpFeeError_TransactionConfirmed value, $Res Function(RBFBumpFeeError_TransactionConfirmed) _then) = _$RBFBumpFeeError_TransactionConfirmedCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$RBFBumpFeeError_TransactionConfirmedCopyWithImpl<$Res>
    implements $RBFBumpFeeError_TransactionConfirmedCopyWith<$Res> {
  _$RBFBumpFeeError_TransactionConfirmedCopyWithImpl(this._self, this._then);

  final RBFBumpFeeError_TransactionConfirmed _self;
  final $Res Function(RBFBumpFeeError_TransactionConfirmed) _then;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(RBFBumpFeeError_TransactionConfirmed(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RBFBumpFeeError_IrreplaceableTransaction extends RBFBumpFeeError {
  const RBFBumpFeeError_IrreplaceableTransaction(this.field0): super._();


 final  String field0;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RBFBumpFeeError_IrreplaceableTransactionCopyWith<RBFBumpFeeError_IrreplaceableTransaction> get copyWith => _$RBFBumpFeeError_IrreplaceableTransactionCopyWithImpl<RBFBumpFeeError_IrreplaceableTransaction>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_IrreplaceableTransaction&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'RBFBumpFeeError.irreplaceableTransaction(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $RBFBumpFeeError_IrreplaceableTransactionCopyWith<$Res> implements $RBFBumpFeeErrorCopyWith<$Res> {
  factory $RBFBumpFeeError_IrreplaceableTransactionCopyWith(RBFBumpFeeError_IrreplaceableTransaction value, $Res Function(RBFBumpFeeError_IrreplaceableTransaction) _then) = _$RBFBumpFeeError_IrreplaceableTransactionCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$RBFBumpFeeError_IrreplaceableTransactionCopyWithImpl<$Res>
    implements $RBFBumpFeeError_IrreplaceableTransactionCopyWith<$Res> {
  _$RBFBumpFeeError_IrreplaceableTransactionCopyWithImpl(this._self, this._then);

  final RBFBumpFeeError_IrreplaceableTransaction _self;
  final $Res Function(RBFBumpFeeError_IrreplaceableTransaction) _then;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(RBFBumpFeeError_IrreplaceableTransaction(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RBFBumpFeeError_FeeRateUnavailable extends RBFBumpFeeError {
  const RBFBumpFeeError_FeeRateUnavailable(): super._();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_FeeRateUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError.feeRateUnavailable()';
}


}




/// @nodoc


class RBFBumpFeeError_UnableToAccessWallet extends RBFBumpFeeError {
  const RBFBumpFeeError_UnableToAccessWallet(): super._();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_UnableToAccessWallet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError.unableToAccessWallet()';
}


}




/// @nodoc


class RBFBumpFeeError_UnableToAddForeignUtxo extends RBFBumpFeeError {
  const RBFBumpFeeError_UnableToAddForeignUtxo(this.field0): super._();


 final  String field0;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RBFBumpFeeError_UnableToAddForeignUtxoCopyWith<RBFBumpFeeError_UnableToAddForeignUtxo> get copyWith => _$RBFBumpFeeError_UnableToAddForeignUtxoCopyWithImpl<RBFBumpFeeError_UnableToAddForeignUtxo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_UnableToAddForeignUtxo&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'RBFBumpFeeError.unableToAddForeignUtxo(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $RBFBumpFeeError_UnableToAddForeignUtxoCopyWith<$Res> implements $RBFBumpFeeErrorCopyWith<$Res> {
  factory $RBFBumpFeeError_UnableToAddForeignUtxoCopyWith(RBFBumpFeeError_UnableToAddForeignUtxo value, $Res Function(RBFBumpFeeError_UnableToAddForeignUtxo) _then) = _$RBFBumpFeeError_UnableToAddForeignUtxoCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$RBFBumpFeeError_UnableToAddForeignUtxoCopyWithImpl<$Res>
    implements $RBFBumpFeeError_UnableToAddForeignUtxoCopyWith<$Res> {
  _$RBFBumpFeeError_UnableToAddForeignUtxoCopyWithImpl(this._self, this._then);

  final RBFBumpFeeError_UnableToAddForeignUtxo _self;
  final $Res Function(RBFBumpFeeError_UnableToAddForeignUtxo) _then;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(RBFBumpFeeError_UnableToAddForeignUtxo(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RBFBumpFeeError_WalletNotAvailable extends RBFBumpFeeError {
  const RBFBumpFeeError_WalletNotAvailable(): super._();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_WalletNotAvailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError.walletNotAvailable()';
}


}




/// @nodoc


class RBFBumpFeeError_LockedUtxoSelected extends RBFBumpFeeError {
  const RBFBumpFeeError_LockedUtxoSelected(final  List<String> field0): _field0 = field0,super._();


 final  List<String> _field0;
 List<String> get field0 {
  if (_field0 is EqualUnmodifiableListView) return _field0;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_field0);
}


/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RBFBumpFeeError_LockedUtxoSelectedCopyWith<RBFBumpFeeError_LockedUtxoSelected> get copyWith => _$RBFBumpFeeError_LockedUtxoSelectedCopyWithImpl<RBFBumpFeeError_LockedUtxoSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_LockedUtxoSelected&&const DeepCollectionEquality().equals(other._field0, _field0));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_field0));

@override
String toString() {
  return 'RBFBumpFeeError.lockedUtxoSelected(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $RBFBumpFeeError_LockedUtxoSelectedCopyWith<$Res> implements $RBFBumpFeeErrorCopyWith<$Res> {
  factory $RBFBumpFeeError_LockedUtxoSelectedCopyWith(RBFBumpFeeError_LockedUtxoSelected value, $Res Function(RBFBumpFeeError_LockedUtxoSelected) _then) = _$RBFBumpFeeError_LockedUtxoSelectedCopyWithImpl;
@useResult
$Res call({
 List<String> field0
});




}
/// @nodoc
class _$RBFBumpFeeError_LockedUtxoSelectedCopyWithImpl<$Res>
    implements $RBFBumpFeeError_LockedUtxoSelectedCopyWith<$Res> {
  _$RBFBumpFeeError_LockedUtxoSelectedCopyWithImpl(this._self, this._then);

  final RBFBumpFeeError_LockedUtxoSelected _self;
  final $Res Function(RBFBumpFeeError_LockedUtxoSelected) _then;

/// Create a copy of RBFBumpFeeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(RBFBumpFeeError_LockedUtxoSelected(
null == field0 ? _self._field0 : field0 // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class RBFBumpFeeError_UnrecordedTransaction extends RBFBumpFeeError {
  const RBFBumpFeeError_UnrecordedTransaction(): super._();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RBFBumpFeeError_UnrecordedTransaction);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RBFBumpFeeError.unrecordedTransaction()';
}


}




/// @nodoc
mixin _$TxComposeError {

 Object get field0;



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TxComposeError&&const DeepCollectionEquality().equals(other.field0, field0));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(field0));

@override
String toString() {
  return 'TxComposeError(field0: $field0)';
}


}

/// @nodoc
class $TxComposeErrorCopyWith<$Res>  {
$TxComposeErrorCopyWith(TxComposeError _, $Res Function(TxComposeError) __);
}


/// Adds pattern-matching-related methods to [TxComposeError].
extension TxComposeErrorPatterns on TxComposeError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TxComposeError_CoinSelectionError value)?  coinSelectionError,TResult Function( TxComposeError_Error value)?  error,TResult Function( TxComposeError_InsufficientFunds value)?  insufficientFunds,TResult Function( TxComposeError_InsufficientFees value)?  insufficientFees,TResult Function( TxComposeError_InsufficientFeeRate value)?  insufficientFeeRate,TResult Function( TxComposeError_LockedUtxoSelected value)?  lockedUtxoSelected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TxComposeError_CoinSelectionError() when coinSelectionError != null:
return coinSelectionError(_that);case TxComposeError_Error() when error != null:
return error(_that);case TxComposeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds(_that);case TxComposeError_InsufficientFees() when insufficientFees != null:
return insufficientFees(_that);case TxComposeError_InsufficientFeeRate() when insufficientFeeRate != null:
return insufficientFeeRate(_that);case TxComposeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TxComposeError_CoinSelectionError value)  coinSelectionError,required TResult Function( TxComposeError_Error value)  error,required TResult Function( TxComposeError_InsufficientFunds value)  insufficientFunds,required TResult Function( TxComposeError_InsufficientFees value)  insufficientFees,required TResult Function( TxComposeError_InsufficientFeeRate value)  insufficientFeeRate,required TResult Function( TxComposeError_LockedUtxoSelected value)  lockedUtxoSelected,}){
final _that = this;
switch (_that) {
case TxComposeError_CoinSelectionError():
return coinSelectionError(_that);case TxComposeError_Error():
return error(_that);case TxComposeError_InsufficientFunds():
return insufficientFunds(_that);case TxComposeError_InsufficientFees():
return insufficientFees(_that);case TxComposeError_InsufficientFeeRate():
return insufficientFeeRate(_that);case TxComposeError_LockedUtxoSelected():
return lockedUtxoSelected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TxComposeError_CoinSelectionError value)?  coinSelectionError,TResult? Function( TxComposeError_Error value)?  error,TResult? Function( TxComposeError_InsufficientFunds value)?  insufficientFunds,TResult? Function( TxComposeError_InsufficientFees value)?  insufficientFees,TResult? Function( TxComposeError_InsufficientFeeRate value)?  insufficientFeeRate,TResult? Function( TxComposeError_LockedUtxoSelected value)?  lockedUtxoSelected,}){
final _that = this;
switch (_that) {
case TxComposeError_CoinSelectionError() when coinSelectionError != null:
return coinSelectionError(_that);case TxComposeError_Error() when error != null:
return error(_that);case TxComposeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds(_that);case TxComposeError_InsufficientFees() when insufficientFees != null:
return insufficientFees(_that);case TxComposeError_InsufficientFeeRate() when insufficientFeeRate != null:
return insufficientFeeRate(_that);case TxComposeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  coinSelectionError,TResult Function( String field0)?  error,TResult Function( String field0)?  insufficientFunds,TResult Function( BigInt field0)?  insufficientFees,TResult Function( BigInt field0)?  insufficientFeeRate,TResult Function( List<String> field0)?  lockedUtxoSelected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TxComposeError_CoinSelectionError() when coinSelectionError != null:
return coinSelectionError(_that.field0);case TxComposeError_Error() when error != null:
return error(_that.field0);case TxComposeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds(_that.field0);case TxComposeError_InsufficientFees() when insufficientFees != null:
return insufficientFees(_that.field0);case TxComposeError_InsufficientFeeRate() when insufficientFeeRate != null:
return insufficientFeeRate(_that.field0);case TxComposeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that.field0);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  coinSelectionError,required TResult Function( String field0)  error,required TResult Function( String field0)  insufficientFunds,required TResult Function( BigInt field0)  insufficientFees,required TResult Function( BigInt field0)  insufficientFeeRate,required TResult Function( List<String> field0)  lockedUtxoSelected,}) {final _that = this;
switch (_that) {
case TxComposeError_CoinSelectionError():
return coinSelectionError(_that.field0);case TxComposeError_Error():
return error(_that.field0);case TxComposeError_InsufficientFunds():
return insufficientFunds(_that.field0);case TxComposeError_InsufficientFees():
return insufficientFees(_that.field0);case TxComposeError_InsufficientFeeRate():
return insufficientFeeRate(_that.field0);case TxComposeError_LockedUtxoSelected():
return lockedUtxoSelected(_that.field0);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  coinSelectionError,TResult? Function( String field0)?  error,TResult? Function( String field0)?  insufficientFunds,TResult? Function( BigInt field0)?  insufficientFees,TResult? Function( BigInt field0)?  insufficientFeeRate,TResult? Function( List<String> field0)?  lockedUtxoSelected,}) {final _that = this;
switch (_that) {
case TxComposeError_CoinSelectionError() when coinSelectionError != null:
return coinSelectionError(_that.field0);case TxComposeError_Error() when error != null:
return error(_that.field0);case TxComposeError_InsufficientFunds() when insufficientFunds != null:
return insufficientFunds(_that.field0);case TxComposeError_InsufficientFees() when insufficientFees != null:
return insufficientFees(_that.field0);case TxComposeError_InsufficientFeeRate() when insufficientFeeRate != null:
return insufficientFeeRate(_that.field0);case TxComposeError_LockedUtxoSelected() when lockedUtxoSelected != null:
return lockedUtxoSelected(_that.field0);case _:
  return null;

}
}

}

/// @nodoc


class TxComposeError_CoinSelectionError extends TxComposeError {
  const TxComposeError_CoinSelectionError(this.field0): super._();


@override final  String field0;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TxComposeError_CoinSelectionErrorCopyWith<TxComposeError_CoinSelectionError> get copyWith => _$TxComposeError_CoinSelectionErrorCopyWithImpl<TxComposeError_CoinSelectionError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TxComposeError_CoinSelectionError&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'TxComposeError.coinSelectionError(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $TxComposeError_CoinSelectionErrorCopyWith<$Res> implements $TxComposeErrorCopyWith<$Res> {
  factory $TxComposeError_CoinSelectionErrorCopyWith(TxComposeError_CoinSelectionError value, $Res Function(TxComposeError_CoinSelectionError) _then) = _$TxComposeError_CoinSelectionErrorCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$TxComposeError_CoinSelectionErrorCopyWithImpl<$Res>
    implements $TxComposeError_CoinSelectionErrorCopyWith<$Res> {
  _$TxComposeError_CoinSelectionErrorCopyWithImpl(this._self, this._then);

  final TxComposeError_CoinSelectionError _self;
  final $Res Function(TxComposeError_CoinSelectionError) _then;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(TxComposeError_CoinSelectionError(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TxComposeError_Error extends TxComposeError {
  const TxComposeError_Error(this.field0): super._();


@override final  String field0;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TxComposeError_ErrorCopyWith<TxComposeError_Error> get copyWith => _$TxComposeError_ErrorCopyWithImpl<TxComposeError_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TxComposeError_Error&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'TxComposeError.error(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $TxComposeError_ErrorCopyWith<$Res> implements $TxComposeErrorCopyWith<$Res> {
  factory $TxComposeError_ErrorCopyWith(TxComposeError_Error value, $Res Function(TxComposeError_Error) _then) = _$TxComposeError_ErrorCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$TxComposeError_ErrorCopyWithImpl<$Res>
    implements $TxComposeError_ErrorCopyWith<$Res> {
  _$TxComposeError_ErrorCopyWithImpl(this._self, this._then);

  final TxComposeError_Error _self;
  final $Res Function(TxComposeError_Error) _then;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(TxComposeError_Error(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TxComposeError_InsufficientFunds extends TxComposeError {
  const TxComposeError_InsufficientFunds(this.field0): super._();


@override final  String field0;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TxComposeError_InsufficientFundsCopyWith<TxComposeError_InsufficientFunds> get copyWith => _$TxComposeError_InsufficientFundsCopyWithImpl<TxComposeError_InsufficientFunds>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TxComposeError_InsufficientFunds&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'TxComposeError.insufficientFunds(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $TxComposeError_InsufficientFundsCopyWith<$Res> implements $TxComposeErrorCopyWith<$Res> {
  factory $TxComposeError_InsufficientFundsCopyWith(TxComposeError_InsufficientFunds value, $Res Function(TxComposeError_InsufficientFunds) _then) = _$TxComposeError_InsufficientFundsCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$TxComposeError_InsufficientFundsCopyWithImpl<$Res>
    implements $TxComposeError_InsufficientFundsCopyWith<$Res> {
  _$TxComposeError_InsufficientFundsCopyWithImpl(this._self, this._then);

  final TxComposeError_InsufficientFunds _self;
  final $Res Function(TxComposeError_InsufficientFunds) _then;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(TxComposeError_InsufficientFunds(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TxComposeError_InsufficientFees extends TxComposeError {
  const TxComposeError_InsufficientFees(this.field0): super._();


@override final  BigInt field0;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TxComposeError_InsufficientFeesCopyWith<TxComposeError_InsufficientFees> get copyWith => _$TxComposeError_InsufficientFeesCopyWithImpl<TxComposeError_InsufficientFees>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TxComposeError_InsufficientFees&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'TxComposeError.insufficientFees(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $TxComposeError_InsufficientFeesCopyWith<$Res> implements $TxComposeErrorCopyWith<$Res> {
  factory $TxComposeError_InsufficientFeesCopyWith(TxComposeError_InsufficientFees value, $Res Function(TxComposeError_InsufficientFees) _then) = _$TxComposeError_InsufficientFeesCopyWithImpl;
@useResult
$Res call({
 BigInt field0
});




}
/// @nodoc
class _$TxComposeError_InsufficientFeesCopyWithImpl<$Res>
    implements $TxComposeError_InsufficientFeesCopyWith<$Res> {
  _$TxComposeError_InsufficientFeesCopyWithImpl(this._self, this._then);

  final TxComposeError_InsufficientFees _self;
  final $Res Function(TxComposeError_InsufficientFees) _then;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(TxComposeError_InsufficientFees(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class TxComposeError_InsufficientFeeRate extends TxComposeError {
  const TxComposeError_InsufficientFeeRate(this.field0): super._();


@override final  BigInt field0;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TxComposeError_InsufficientFeeRateCopyWith<TxComposeError_InsufficientFeeRate> get copyWith => _$TxComposeError_InsufficientFeeRateCopyWithImpl<TxComposeError_InsufficientFeeRate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TxComposeError_InsufficientFeeRate&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'TxComposeError.insufficientFeeRate(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $TxComposeError_InsufficientFeeRateCopyWith<$Res> implements $TxComposeErrorCopyWith<$Res> {
  factory $TxComposeError_InsufficientFeeRateCopyWith(TxComposeError_InsufficientFeeRate value, $Res Function(TxComposeError_InsufficientFeeRate) _then) = _$TxComposeError_InsufficientFeeRateCopyWithImpl;
@useResult
$Res call({
 BigInt field0
});




}
/// @nodoc
class _$TxComposeError_InsufficientFeeRateCopyWithImpl<$Res>
    implements $TxComposeError_InsufficientFeeRateCopyWith<$Res> {
  _$TxComposeError_InsufficientFeeRateCopyWithImpl(this._self, this._then);

  final TxComposeError_InsufficientFeeRate _self;
  final $Res Function(TxComposeError_InsufficientFeeRate) _then;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(TxComposeError_InsufficientFeeRate(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class TxComposeError_LockedUtxoSelected extends TxComposeError {
  const TxComposeError_LockedUtxoSelected(final  List<String> field0): _field0 = field0,super._();


 final  List<String> _field0;
@override List<String> get field0 {
  if (_field0 is EqualUnmodifiableListView) return _field0;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_field0);
}


/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TxComposeError_LockedUtxoSelectedCopyWith<TxComposeError_LockedUtxoSelected> get copyWith => _$TxComposeError_LockedUtxoSelectedCopyWithImpl<TxComposeError_LockedUtxoSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TxComposeError_LockedUtxoSelected&&const DeepCollectionEquality().equals(other._field0, _field0));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_field0));

@override
String toString() {
  return 'TxComposeError.lockedUtxoSelected(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $TxComposeError_LockedUtxoSelectedCopyWith<$Res> implements $TxComposeErrorCopyWith<$Res> {
  factory $TxComposeError_LockedUtxoSelectedCopyWith(TxComposeError_LockedUtxoSelected value, $Res Function(TxComposeError_LockedUtxoSelected) _then) = _$TxComposeError_LockedUtxoSelectedCopyWithImpl;
@useResult
$Res call({
 List<String> field0
});




}
/// @nodoc
class _$TxComposeError_LockedUtxoSelectedCopyWithImpl<$Res>
    implements $TxComposeError_LockedUtxoSelectedCopyWith<$Res> {
  _$TxComposeError_LockedUtxoSelectedCopyWithImpl(this._self, this._then);

  final TxComposeError_LockedUtxoSelected _self;
  final $Res Function(TxComposeError_LockedUtxoSelected) _then;

/// Create a copy of TxComposeError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(TxComposeError_LockedUtxoSelected(
null == field0 ? _self._field0 : field0 // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
