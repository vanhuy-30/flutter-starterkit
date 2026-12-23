// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_errors.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingSaveError {

 String get message; String? get details;
/// Create a copy of OnboardingSaveError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingSaveErrorCopyWith<OnboardingSaveError> get copyWith => _$OnboardingSaveErrorCopyWithImpl<OnboardingSaveError>(this as OnboardingSaveError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingSaveError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingSaveError&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.details, _this.details) || other.details == _this.details));
}


@override
int get hashCode {
  final _this = this as OnboardingSaveError;
  return Object.hash(runtimeType,_this.message,_this.details);
}

@override
String toString() {
  final _this = this as OnboardingSaveError;
  return 'OnboardingSaveError(message: ${_this.message}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $OnboardingSaveErrorCopyWith<$Res>  {
  factory $OnboardingSaveErrorCopyWith(OnboardingSaveError value, $Res Function(OnboardingSaveError) _then) = _$OnboardingSaveErrorCopyWithImpl;
@useResult
$Res call({
 String message, String? details
});




}
/// @nodoc
class _$OnboardingSaveErrorCopyWithImpl<$Res>
    implements $OnboardingSaveErrorCopyWith<$Res> {
  _$OnboardingSaveErrorCopyWithImpl(this._self, this._then);

  final OnboardingSaveError _self;
  final $Res Function(OnboardingSaveError) _then;

/// Create a copy of OnboardingSaveError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? details = freezed,}) {
  return _then(OnboardingSaveError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingSaveError].
extension OnboardingSaveErrorPatterns on OnboardingSaveError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingSaveError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingSaveError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingSaveError value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingSaveError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingSaveError value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingSaveError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String? details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingSaveError() when $default != null:
return $default(_that.message,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String? details)  $default,) {final _that = this;
switch (_that) {
case _OnboardingSaveError():
return $default(_that.message,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String? details)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingSaveError() when $default != null:
return $default(_that.message,_that.details);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingSaveError extends OnboardingSaveError {
  const _OnboardingSaveError({required this.message, this.details}): super._();
  

@override final  String message;
@override final  String? details;

/// Create a copy of OnboardingSaveError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingSaveErrorCopyWith<_OnboardingSaveError> get copyWith => __$OnboardingSaveErrorCopyWithImpl<_OnboardingSaveError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingSaveError&&(identical(other.message, message) || other.message == message)&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,details);
}

@override
String toString() {
    return 'OnboardingSaveError(message: $message, details: $details)';
}


}

/// @nodoc
abstract mixin class _$OnboardingSaveErrorCopyWith<$Res> implements $OnboardingSaveErrorCopyWith<$Res> {
  factory _$OnboardingSaveErrorCopyWith(_OnboardingSaveError value, $Res Function(_OnboardingSaveError) _then) = __$OnboardingSaveErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, String? details
});




}
/// @nodoc
class __$OnboardingSaveErrorCopyWithImpl<$Res>
    implements _$OnboardingSaveErrorCopyWith<$Res> {
  __$OnboardingSaveErrorCopyWithImpl(this._self, this._then);

  final _OnboardingSaveError _self;
  final $Res Function(_OnboardingSaveError) _then;

/// Create a copy of OnboardingSaveError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? details = freezed,}) {
  return _then(_OnboardingSaveError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$OnboardingLoadError {

 String get message; String? get details;
/// Create a copy of OnboardingLoadError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingLoadErrorCopyWith<OnboardingLoadError> get copyWith => _$OnboardingLoadErrorCopyWithImpl<OnboardingLoadError>(this as OnboardingLoadError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingLoadError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingLoadError&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.details, _this.details) || other.details == _this.details));
}


@override
int get hashCode {
  final _this = this as OnboardingLoadError;
  return Object.hash(runtimeType,_this.message,_this.details);
}

@override
String toString() {
  final _this = this as OnboardingLoadError;
  return 'OnboardingLoadError(message: ${_this.message}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $OnboardingLoadErrorCopyWith<$Res>  {
  factory $OnboardingLoadErrorCopyWith(OnboardingLoadError value, $Res Function(OnboardingLoadError) _then) = _$OnboardingLoadErrorCopyWithImpl;
@useResult
$Res call({
 String message, String? details
});




}
/// @nodoc
class _$OnboardingLoadErrorCopyWithImpl<$Res>
    implements $OnboardingLoadErrorCopyWith<$Res> {
  _$OnboardingLoadErrorCopyWithImpl(this._self, this._then);

  final OnboardingLoadError _self;
  final $Res Function(OnboardingLoadError) _then;

/// Create a copy of OnboardingLoadError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? details = freezed,}) {
  return _then(OnboardingLoadError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingLoadError].
extension OnboardingLoadErrorPatterns on OnboardingLoadError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingLoadError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingLoadError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingLoadError value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingLoadError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingLoadError value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingLoadError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String? details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingLoadError() when $default != null:
return $default(_that.message,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String? details)  $default,) {final _that = this;
switch (_that) {
case _OnboardingLoadError():
return $default(_that.message,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String? details)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingLoadError() when $default != null:
return $default(_that.message,_that.details);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingLoadError extends OnboardingLoadError {
  const _OnboardingLoadError({required this.message, this.details}): super._();
  

@override final  String message;
@override final  String? details;

/// Create a copy of OnboardingLoadError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingLoadErrorCopyWith<_OnboardingLoadError> get copyWith => __$OnboardingLoadErrorCopyWithImpl<_OnboardingLoadError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingLoadError&&(identical(other.message, message) || other.message == message)&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,details);
}

@override
String toString() {
    return 'OnboardingLoadError(message: $message, details: $details)';
}


}

/// @nodoc
abstract mixin class _$OnboardingLoadErrorCopyWith<$Res> implements $OnboardingLoadErrorCopyWith<$Res> {
  factory _$OnboardingLoadErrorCopyWith(_OnboardingLoadError value, $Res Function(_OnboardingLoadError) _then) = __$OnboardingLoadErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, String? details
});




}
/// @nodoc
class __$OnboardingLoadErrorCopyWithImpl<$Res>
    implements _$OnboardingLoadErrorCopyWith<$Res> {
  __$OnboardingLoadErrorCopyWithImpl(this._self, this._then);

  final _OnboardingLoadError _self;
  final $Res Function(_OnboardingLoadError) _then;

/// Create a copy of OnboardingLoadError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? details = freezed,}) {
  return _then(_OnboardingLoadError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$InterestsSaveError {

 String get message; String? get details;
/// Create a copy of InterestsSaveError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InterestsSaveErrorCopyWith<InterestsSaveError> get copyWith => _$InterestsSaveErrorCopyWithImpl<InterestsSaveError>(this as InterestsSaveError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InterestsSaveError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InterestsSaveError&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.details, _this.details) || other.details == _this.details));
}


@override
int get hashCode {
  final _this = this as InterestsSaveError;
  return Object.hash(runtimeType,_this.message,_this.details);
}

@override
String toString() {
  final _this = this as InterestsSaveError;
  return 'InterestsSaveError(message: ${_this.message}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $InterestsSaveErrorCopyWith<$Res>  {
  factory $InterestsSaveErrorCopyWith(InterestsSaveError value, $Res Function(InterestsSaveError) _then) = _$InterestsSaveErrorCopyWithImpl;
@useResult
$Res call({
 String message, String? details
});




}
/// @nodoc
class _$InterestsSaveErrorCopyWithImpl<$Res>
    implements $InterestsSaveErrorCopyWith<$Res> {
  _$InterestsSaveErrorCopyWithImpl(this._self, this._then);

  final InterestsSaveError _self;
  final $Res Function(InterestsSaveError) _then;

/// Create a copy of InterestsSaveError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? details = freezed,}) {
  return _then(InterestsSaveError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InterestsSaveError].
extension InterestsSaveErrorPatterns on InterestsSaveError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InterestsSaveError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InterestsSaveError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InterestsSaveError value)  $default,){
final _that = this;
switch (_that) {
case _InterestsSaveError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InterestsSaveError value)?  $default,){
final _that = this;
switch (_that) {
case _InterestsSaveError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String? details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InterestsSaveError() when $default != null:
return $default(_that.message,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String? details)  $default,) {final _that = this;
switch (_that) {
case _InterestsSaveError():
return $default(_that.message,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String? details)?  $default,) {final _that = this;
switch (_that) {
case _InterestsSaveError() when $default != null:
return $default(_that.message,_that.details);case _:
  return null;

}
}

}

/// @nodoc


class _InterestsSaveError extends InterestsSaveError {
  const _InterestsSaveError({required this.message, this.details}): super._();
  

@override final  String message;
@override final  String? details;

/// Create a copy of InterestsSaveError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InterestsSaveErrorCopyWith<_InterestsSaveError> get copyWith => __$InterestsSaveErrorCopyWithImpl<_InterestsSaveError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InterestsSaveError&&(identical(other.message, message) || other.message == message)&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,details);
}

@override
String toString() {
    return 'InterestsSaveError(message: $message, details: $details)';
}


}

/// @nodoc
abstract mixin class _$InterestsSaveErrorCopyWith<$Res> implements $InterestsSaveErrorCopyWith<$Res> {
  factory _$InterestsSaveErrorCopyWith(_InterestsSaveError value, $Res Function(_InterestsSaveError) _then) = __$InterestsSaveErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, String? details
});




}
/// @nodoc
class __$InterestsSaveErrorCopyWithImpl<$Res>
    implements _$InterestsSaveErrorCopyWith<$Res> {
  __$InterestsSaveErrorCopyWithImpl(this._self, this._then);

  final _InterestsSaveError _self;
  final $Res Function(_InterestsSaveError) _then;

/// Create a copy of InterestsSaveError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? details = freezed,}) {
  return _then(_InterestsSaveError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$OnboardingValidationError {

 String get message; String? get field;
/// Create a copy of OnboardingValidationError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingValidationErrorCopyWith<OnboardingValidationError> get copyWith => _$OnboardingValidationErrorCopyWithImpl<OnboardingValidationError>(this as OnboardingValidationError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingValidationError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingValidationError&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.field, _this.field) || other.field == _this.field));
}


@override
int get hashCode {
  final _this = this as OnboardingValidationError;
  return Object.hash(runtimeType,_this.message,_this.field);
}

@override
String toString() {
  final _this = this as OnboardingValidationError;
  return 'OnboardingValidationError(message: ${_this.message}, field: ${_this.field})';
}


}

/// @nodoc
abstract mixin class $OnboardingValidationErrorCopyWith<$Res>  {
  factory $OnboardingValidationErrorCopyWith(OnboardingValidationError value, $Res Function(OnboardingValidationError) _then) = _$OnboardingValidationErrorCopyWithImpl;
@useResult
$Res call({
 String message, String? field
});




}
/// @nodoc
class _$OnboardingValidationErrorCopyWithImpl<$Res>
    implements $OnboardingValidationErrorCopyWith<$Res> {
  _$OnboardingValidationErrorCopyWithImpl(this._self, this._then);

  final OnboardingValidationError _self;
  final $Res Function(OnboardingValidationError) _then;

/// Create a copy of OnboardingValidationError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? field = freezed,}) {
  return _then(OnboardingValidationError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingValidationError].
extension OnboardingValidationErrorPatterns on OnboardingValidationError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingValidationError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingValidationError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingValidationError value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingValidationError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingValidationError value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingValidationError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String? field)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingValidationError() when $default != null:
return $default(_that.message,_that.field);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String? field)  $default,) {final _that = this;
switch (_that) {
case _OnboardingValidationError():
return $default(_that.message,_that.field);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String? field)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingValidationError() when $default != null:
return $default(_that.message,_that.field);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingValidationError extends OnboardingValidationError {
  const _OnboardingValidationError({required this.message, this.field}): super._();
  

@override final  String message;
@override final  String? field;

/// Create a copy of OnboardingValidationError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingValidationErrorCopyWith<_OnboardingValidationError> get copyWith => __$OnboardingValidationErrorCopyWithImpl<_OnboardingValidationError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingValidationError&&(identical(other.message, message) || other.message == message)&&(identical(other.field, field) || other.field == field));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,field);
}

@override
String toString() {
    return 'OnboardingValidationError(message: $message, field: $field)';
}


}

/// @nodoc
abstract mixin class _$OnboardingValidationErrorCopyWith<$Res> implements $OnboardingValidationErrorCopyWith<$Res> {
  factory _$OnboardingValidationErrorCopyWith(_OnboardingValidationError value, $Res Function(_OnboardingValidationError) _then) = __$OnboardingValidationErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, String? field
});




}
/// @nodoc
class __$OnboardingValidationErrorCopyWithImpl<$Res>
    implements _$OnboardingValidationErrorCopyWith<$Res> {
  __$OnboardingValidationErrorCopyWithImpl(this._self, this._then);

  final _OnboardingValidationError _self;
  final $Res Function(_OnboardingValidationError) _then;

/// Create a copy of OnboardingValidationError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? field = freezed,}) {
  return _then(_OnboardingValidationError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
