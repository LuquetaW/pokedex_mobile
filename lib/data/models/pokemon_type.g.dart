// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TypeListResponseImpl _$$TypeListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TypeListResponseImpl(
      count: (json['count'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => NamedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TypeListResponseImplToJson(
        _$TypeListResponseImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'results': instance.results,
    };

_$TypeDetailImpl _$$TypeDetailImplFromJson(Map<String, dynamic> json) =>
    _$TypeDetailImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      pokemon: (json['pokemon'] as List<dynamic>)
          .map((e) => TypePokemonSlot.fromJson(e as Map<String, dynamic>))
          .toList(),
      damageRelations: TypeDamageRelations.fromJson(
          json['damage_relations'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TypeDetailImplToJson(_$TypeDetailImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'pokemon': instance.pokemon,
      'damage_relations': instance.damageRelations,
    };

_$TypePokemonSlotImpl _$$TypePokemonSlotImplFromJson(
        Map<String, dynamic> json) =>
    _$TypePokemonSlotImpl(
      slot: (json['slot'] as num).toInt(),
      pokemon: PokemonEntry.fromJson(json['pokemon'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TypePokemonSlotImplToJson(
        _$TypePokemonSlotImpl instance) =>
    <String, dynamic>{
      'slot': instance.slot,
      'pokemon': instance.pokemon,
    };

_$TypeDamageRelationsImpl _$$TypeDamageRelationsImplFromJson(
        Map<String, dynamic> json) =>
    _$TypeDamageRelationsImpl(
      doubleDamageFrom: (json['double_damage_from'] as List<dynamic>)
          .map((e) => NamedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      doubleDamageTo: (json['double_damage_to'] as List<dynamic>)
          .map((e) => NamedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      halfDamageFrom: (json['half_damage_from'] as List<dynamic>)
          .map((e) => NamedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      halfDamageTo: (json['half_damage_to'] as List<dynamic>)
          .map((e) => NamedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      noDamageFrom: (json['no_damage_from'] as List<dynamic>)
          .map((e) => NamedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      noDamageTo: (json['no_damage_to'] as List<dynamic>)
          .map((e) => NamedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TypeDamageRelationsImplToJson(
        _$TypeDamageRelationsImpl instance) =>
    <String, dynamic>{
      'double_damage_from': instance.doubleDamageFrom,
      'double_damage_to': instance.doubleDamageTo,
      'half_damage_from': instance.halfDamageFrom,
      'half_damage_to': instance.halfDamageTo,
      'no_damage_from': instance.noDamageFrom,
      'no_damage_to': instance.noDamageTo,
    };

_$TypeStateImpl _$$TypeStateImplFromJson(Map<String, dynamic> json) =>
    _$TypeStateImpl(
      type: NamedResource.fromJson(json['type'] as Map<String, dynamic>),
      isSelected: json['isSelected'] as bool,
    );

Map<String, dynamic> _$$TypeStateImplToJson(_$TypeStateImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'isSelected': instance.isSelected,
    };
