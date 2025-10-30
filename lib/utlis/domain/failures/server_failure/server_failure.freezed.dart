// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServerFailures {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerFailures);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ServerFailures()';
}


}

/// @nodoc
class $ServerFailuresCopyWith<$Res>  {
$ServerFailuresCopyWith(ServerFailures _, $Res Function(ServerFailures) __);
}


/// Adds pattern-matching-related methods to [ServerFailures].
extension ServerFailuresPatterns on ServerFailures {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Unexpected value)?  unexpected,TResult Function( _InsufficientPermissions value)?  insufficientPermissions,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unexpected() when unexpected != null:
return unexpected(_that);case _InsufficientPermissions() when insufficientPermissions != null:
return insufficientPermissions(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Unexpected value)  unexpected,required TResult Function( _InsufficientPermissions value)  insufficientPermissions,}){
final _that = this;
switch (_that) {
case _Unexpected():
return unexpected(_that);case _InsufficientPermissions():
return insufficientPermissions(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Unexpected value)?  unexpected,TResult? Function( _InsufficientPermissions value)?  insufficientPermissions,}){
final _that = this;
switch (_that) {
case _Unexpected() when unexpected != null:
return unexpected(_that);case _InsufficientPermissions() when insufficientPermissions != null:
return insufficientPermissions(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message)?  unexpected,TResult Function()?  insufficientPermissions,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unexpected() when unexpected != null:
return unexpected(_that.message);case _InsufficientPermissions() when insufficientPermissions != null:
return insufficientPermissions();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message)  unexpected,required TResult Function()  insufficientPermissions,}) {final _that = this;
switch (_that) {
case _Unexpected():
return unexpected(_that.message);case _InsufficientPermissions():
return insufficientPermissions();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message)?  unexpected,TResult? Function()?  insufficientPermissions,}) {final _that = this;
switch (_that) {
case _Unexpected() when unexpected != null:
return unexpected(_that.message);case _InsufficientPermissions() when insufficientPermissions != null:
return insufficientPermissions();case _:
  return null;

}
}

}

/// @nodoc


class _Unexpected implements ServerFailures {
  const _Unexpected({required this.message});
  

 final  String message;

/// Create a copy of ServerFailures
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnexpectedCopyWith<_Unexpected> get copyWith => __$UnexpectedCopyWithImpl<_Unexpected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unexpected&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ServerFailures.unexpected(message: $message)';
}


}

/// @nodoc
abstract mixin class _$UnexpectedCopyWith<$Res> implements $ServerFailuresCopyWith<$Res> {
  factory _$UnexpectedCopyWith(_Unexpected value, $Res Function(_Unexpected) _then) = __$UnexpectedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UnexpectedCopyWithImpl<$Res>
    implements _$UnexpectedCopyWith<$Res> {
  __$UnexpectedCopyWithImpl(this._self, this._then);

  final _Unexpected _self;
  final $Res Function(_Unexpected) _then;

/// Create a copy of ServerFailures
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Unexpected(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _InsufficientPermissions implements ServerFailures {
  const _InsufficientPermissions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsufficientPermissions);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ServerFailures.insufficientPermissions()';
}


}




// dart format on
