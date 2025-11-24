part of 'generated.dart';

class ListPublicRecipesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListPublicRecipesVariablesBuilder(this._dataConnect, );
  Deserializer<ListPublicRecipesData> dataDeserializer = (dynamic json)  => ListPublicRecipesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListPublicRecipesData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListPublicRecipesData, void> ref() {
    
    return _dataConnect.query("ListPublicRecipes", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListPublicRecipesRecipes {
  final String id;
  final String title;
  final String? description;
  ListPublicRecipesRecipes.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicRecipesRecipes otherTyped = other as ListPublicRecipesRecipes;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    description == otherTyped.description;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, description.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    return json;
  }

  ListPublicRecipesRecipes({
    required this.id,
    required this.title,
    this.description,
  });
}

@immutable
class ListPublicRecipesData {
  final List<ListPublicRecipesRecipes> recipes;
  ListPublicRecipesData.fromJson(dynamic json):
  
  recipes = (json['recipes'] as List<dynamic>)
        .map((e) => ListPublicRecipesRecipes.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicRecipesData otherTyped = other as ListPublicRecipesData;
    return recipes == otherTyped.recipes;
    
  }
  @override
  int get hashCode => recipes.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['recipes'] = recipes.map((e) => e.toJson()).toList();
    return json;
  }

  ListPublicRecipesData({
    required this.recipes,
  });
}

