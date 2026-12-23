// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingState {

 bool get isLoading; bool get isCompleted; Set<String> get selectedInterests; Set<String> get selectedGoals; bool get isCompleting; OnboardingError? get error;
/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingStateCopyWith<OnboardingState> get copyWith => _$OnboardingStateCopyWithImpl<OnboardingState>(this as OnboardingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingState&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&const DeepCollectionEquality().equals(other.selectedInterests, _this.selectedInterests)&&const DeepCollectionEquality().equals(other.selectedGoals, _this.selectedGoals)&&(identical(other.isCompleting, _this.isCompleting) || other.isCompleting == _this.isCompleting)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as OnboardingState;
  return Object.hash(runtimeType,_this.isLoading,_this.isCompleted,const DeepCollectionEquality().hash(_this.selectedInterests),const DeepCollectionEquality().hash(_this.selectedGoals),_this.isCompleting,_this.error);
}

@override
String toString() {
  final _this = this as OnboardingState;
  return 'OnboardingState(isLoading: ${_this.isLoading}, isCompleted: ${_this.isCompleted}, selectedInterests: ${_this.selectedInterests}, selectedGoals: ${_this.selectedGoals}, isCompleting: ${_this.isCompleting}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $OnboardingStateCopyWith<$Res>  {
  factory $OnboardingStateCopyWith(OnboardingState value, $Res Function(OnboardingState) _then) = _$OnboardingStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isCompleted, Set<String> selectedInterests, Set<String> selectedGoals, bool isCompleting, OnboardingError? error
});




}
/// @nodoc
class _$OnboardingStateCopyWithImpl<$Res>
    implements $OnboardingStateCopyWith<$Res> {
  _$OnboardingStateCopyWithImpl(this._self, this._then);

  final OnboardingState _self;
  final $Res Function(OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isCompleted = null,Object? selectedInterests = null,Object? selectedGoals = null,Object? isCompleting = null,Object? error = freezed,}) {
  return _then(OnboardingState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,selectedInterests: null == selectedInterests ? _self.selectedInterests : selectedInterests // ignore: cast_nullable_to_non_nullable
as Set<String>,selectedGoals: null == selectedGoals ? _self.selectedGoals : selectedGoals // ignore: cast_nullable_to_non_nullable
as Set<String>,isCompleting: null == isCompleting ? _self.isCompleting : isCompleting // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OnboardingError?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingState].
extension OnboardingStatePatterns on OnboardingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isCompleted,  Set<String> selectedInterests,  Set<String> selectedGoals,  bool isCompleting,  OnboardingError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.isLoading,_that.isCompleted,_that.selectedInterests,_that.selectedGoals,_that.isCompleting,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isCompleted,  Set<String> selectedInterests,  Set<String> selectedGoals,  bool isCompleting,  OnboardingError? error)  $default,) {final _that = this;
switch (_that) {
case _OnboardingState():
return $default(_that.isLoading,_that.isCompleted,_that.selectedInterests,_that.selectedGoals,_that.isCompleting,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isCompleted,  Set<String> selectedInterests,  Set<String> selectedGoals,  bool isCompleting,  OnboardingError? error)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.isLoading,_that.isCompleted,_that.selectedInterests,_that.selectedGoals,_that.isCompleting,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingState implements OnboardingState {
  const _OnboardingState({this.isLoading = false, this.isCompleted = false,  Set<String> selectedInterests = const <String>{},  Set<String> selectedGoals = const <String>{}, this.isCompleting = false, this.error}): _selectedInterests = selectedInterests,_selectedGoals = selectedGoals;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isCompleted;
 final  Set<String> _selectedInterests;
@override@JsonKey() Set<String> get selectedInterests {
  if (_selectedInterests is EqualUnmodifiableSetView) return _selectedInterests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedInterests);
}

 final  Set<String> _selectedGoals;
@override@JsonKey() Set<String> get selectedGoals {
  if (_selectedGoals is EqualUnmodifiableSetView) return _selectedGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedGoals);
}

@override@JsonKey() final  bool isCompleting;
@override final  OnboardingError? error;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingStateCopyWith<_OnboardingState> get copyWith => __$OnboardingStateCopyWithImpl<_OnboardingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&const DeepCollectionEquality().equals(other.selectedInterests, _selectedInterests)&&const DeepCollectionEquality().equals(other.selectedGoals, _selectedGoals)&&(identical(other.isCompleting, isCompleting) || other.isCompleting == isCompleting)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isLoading,isCompleted,const DeepCollectionEquality().hash(_selectedInterests),const DeepCollectionEquality().hash(_selectedGoals),isCompleting,error);
}

@override
String toString() {
    return 'OnboardingState(isLoading: $isLoading, isCompleted: $isCompleted, selectedInterests: $selectedInterests, selectedGoals: $selectedGoals, isCompleting: $isCompleting, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OnboardingStateCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory _$OnboardingStateCopyWith(_OnboardingState value, $Res Function(_OnboardingState) _then) = __$OnboardingStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isCompleted, Set<String> selectedInterests, Set<String> selectedGoals, bool isCompleting, OnboardingError? error
});




}
/// @nodoc
class __$OnboardingStateCopyWithImpl<$Res>
    implements _$OnboardingStateCopyWith<$Res> {
  __$OnboardingStateCopyWithImpl(this._self, this._then);

  final _OnboardingState _self;
  final $Res Function(_OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isCompleted = null,Object? selectedInterests = null,Object? selectedGoals = null,Object? isCompleting = null,Object? error = freezed,}) {
  return _then(_OnboardingState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,selectedInterests: null == selectedInterests ? _self._selectedInterests : selectedInterests // ignore: cast_nullable_to_non_nullable
as Set<String>,selectedGoals: null == selectedGoals ? _self._selectedGoals : selectedGoals // ignore: cast_nullable_to_non_nullable
as Set<String>,isCompleting: null == isCompleting ? _self.isCompleting : isCompleting // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OnboardingError?,
  ));
}


}

// dart format on
