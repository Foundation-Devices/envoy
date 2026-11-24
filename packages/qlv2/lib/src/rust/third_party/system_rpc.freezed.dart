// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_rpc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppActivityEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppActivityEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppActivityEvent()';
}


}

/// @nodoc
class $AppActivityEventCopyWith<$Res>  {
$AppActivityEventCopyWith(AppActivityEvent _, $Res Function(AppActivityEvent) __);
}


/// Adds pattern-matching-related methods to [AppActivityEvent].
extension AppActivityEventPatterns on AppActivityEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppActivityEvent_Opened value)?  opened,TResult Function( AppActivityEvent_Closed value)?  closed,TResult Function( AppActivityEvent_Unknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppActivityEvent_Opened() when opened != null:
return opened(_that);case AppActivityEvent_Closed() when closed != null:
return closed(_that);case AppActivityEvent_Unknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppActivityEvent_Opened value)  opened,required TResult Function( AppActivityEvent_Closed value)  closed,required TResult Function( AppActivityEvent_Unknown value)  unknown,}){
final _that = this;
switch (_that) {
case AppActivityEvent_Opened():
return opened(_that);case AppActivityEvent_Closed():
return closed(_that);case AppActivityEvent_Unknown():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppActivityEvent_Opened value)?  opened,TResult? Function( AppActivityEvent_Closed value)?  closed,TResult? Function( AppActivityEvent_Unknown value)?  unknown,}){
final _that = this;
switch (_that) {
case AppActivityEvent_Opened() when opened != null:
return opened(_that);case AppActivityEvent_Closed() when closed != null:
return closed(_that);case AppActivityEvent_Unknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppId field0)?  opened,TResult Function( AppId field0)?  closed,TResult Function()?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppActivityEvent_Opened() when opened != null:
return opened(_that.field0);case AppActivityEvent_Closed() when closed != null:
return closed(_that.field0);case AppActivityEvent_Unknown() when unknown != null:
return unknown();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppId field0)  opened,required TResult Function( AppId field0)  closed,required TResult Function()  unknown,}) {final _that = this;
switch (_that) {
case AppActivityEvent_Opened():
return opened(_that.field0);case AppActivityEvent_Closed():
return closed(_that.field0);case AppActivityEvent_Unknown():
return unknown();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppId field0)?  opened,TResult? Function( AppId field0)?  closed,TResult? Function()?  unknown,}) {final _that = this;
switch (_that) {
case AppActivityEvent_Opened() when opened != null:
return opened(_that.field0);case AppActivityEvent_Closed() when closed != null:
return closed(_that.field0);case AppActivityEvent_Unknown() when unknown != null:
return unknown();case _:
  return null;

}
}

}

/// @nodoc


class AppActivityEvent_Opened extends AppActivityEvent {
  const AppActivityEvent_Opened(this.field0): super._();
  

 final  AppId field0;

/// Create a copy of AppActivityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppActivityEvent_OpenedCopyWith<AppActivityEvent_Opened> get copyWith => _$AppActivityEvent_OpenedCopyWithImpl<AppActivityEvent_Opened>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppActivityEvent_Opened&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'AppActivityEvent.opened(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $AppActivityEvent_OpenedCopyWith<$Res> implements $AppActivityEventCopyWith<$Res> {
  factory $AppActivityEvent_OpenedCopyWith(AppActivityEvent_Opened value, $Res Function(AppActivityEvent_Opened) _then) = _$AppActivityEvent_OpenedCopyWithImpl;
@useResult
$Res call({
 AppId field0
});




}
/// @nodoc
class _$AppActivityEvent_OpenedCopyWithImpl<$Res>
    implements $AppActivityEvent_OpenedCopyWith<$Res> {
  _$AppActivityEvent_OpenedCopyWithImpl(this._self, this._then);

  final AppActivityEvent_Opened _self;
  final $Res Function(AppActivityEvent_Opened) _then;

/// Create a copy of AppActivityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(AppActivityEvent_Opened(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as AppId,
  ));
}


}

/// @nodoc


class AppActivityEvent_Closed extends AppActivityEvent {
  const AppActivityEvent_Closed(this.field0): super._();
  

 final  AppId field0;

/// Create a copy of AppActivityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppActivityEvent_ClosedCopyWith<AppActivityEvent_Closed> get copyWith => _$AppActivityEvent_ClosedCopyWithImpl<AppActivityEvent_Closed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppActivityEvent_Closed&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'AppActivityEvent.closed(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $AppActivityEvent_ClosedCopyWith<$Res> implements $AppActivityEventCopyWith<$Res> {
  factory $AppActivityEvent_ClosedCopyWith(AppActivityEvent_Closed value, $Res Function(AppActivityEvent_Closed) _then) = _$AppActivityEvent_ClosedCopyWithImpl;
@useResult
$Res call({
 AppId field0
});




}
/// @nodoc
class _$AppActivityEvent_ClosedCopyWithImpl<$Res>
    implements $AppActivityEvent_ClosedCopyWith<$Res> {
  _$AppActivityEvent_ClosedCopyWithImpl(this._self, this._then);

  final AppActivityEvent_Closed _self;
  final $Res Function(AppActivityEvent_Closed) _then;

/// Create a copy of AppActivityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(AppActivityEvent_Closed(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as AppId,
  ));
}


}

/// @nodoc


class AppActivityEvent_Unknown extends AppActivityEvent {
  const AppActivityEvent_Unknown(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppActivityEvent_Unknown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppActivityEvent.unknown()';
}


}




// dart format on
