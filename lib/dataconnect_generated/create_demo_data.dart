part of 'generated.dart';

class CreateDemoDataVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  CreateDemoDataVariablesBuilder(this._dataConnect, );
  Deserializer<CreateDemoDataData> dataDeserializer = (dynamic json)  => CreateDemoDataData.fromJson(jsonDecode(json));
  
  Future<OperationResult<CreateDemoDataData, void>> execute() {
    return ref().execute();
  }

  MutationRef<CreateDemoDataData, void> ref() {
    
    return _dataConnect.mutation("CreateDemoData", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class CreateDemoDataUserInsertMany {
  final String id;
  CreateDemoDataUserInsertMany.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateDemoDataUserInsertMany otherTyped = other as CreateDemoDataUserInsertMany;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateDemoDataUserInsertMany({
    required this.id,
  });
}

@immutable
class CreateDemoDataRecipeInsertMany {
  final String id;
  CreateDemoDataRecipeInsertMany.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateDemoDataRecipeInsertMany otherTyped = other as CreateDemoDataRecipeInsertMany;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateDemoDataRecipeInsertMany({
    required this.id,
  });
}

@immutable
class CreateDemoDataData {
  final List<CreateDemoDataUserInsertMany> user_insertMany;
  final List<CreateDemoDataRecipeInsertMany> recipe_insertMany;
  CreateDemoDataData.fromJson(dynamic json):
  
  user_insertMany = (json['user_insertMany'] as List<dynamic>)
        .map((e) => CreateDemoDataUserInsertMany.fromJson(e))
        .toList(),
  recipe_insertMany = (json['recipe_insertMany'] as List<dynamic>)
        .map((e) => CreateDemoDataRecipeInsertMany.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateDemoDataData otherTyped = other as CreateDemoDataData;
    return user_insertMany == otherTyped.user_insertMany && 
    recipe_insertMany == otherTyped.recipe_insertMany;
    
  }
  @override
  int get hashCode => Object.hashAll([user_insertMany.hashCode, recipe_insertMany.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user_insertMany'] = user_insertMany.map((e) => e.toJson()).toList();
    json['recipe_insertMany'] = recipe_insertMany.map((e) => e.toJson()).toList();
    return json;
  }

  CreateDemoDataData({
    required this.user_insertMany,
    required this.recipe_insertMany,
  });
}

