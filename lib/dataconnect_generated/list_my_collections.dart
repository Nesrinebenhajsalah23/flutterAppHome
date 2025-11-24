part of 'generated.dart';

class ListMyCollectionsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListMyCollectionsVariablesBuilder(this._dataConnect, );
  Deserializer<ListMyCollectionsData> dataDeserializer = (dynamic json)  => ListMyCollectionsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListMyCollectionsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListMyCollectionsData, void> ref() {
    
    return _dataConnect.query("ListMyCollections", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListMyCollectionsCollections {
  final String id;
  final String name;
  final String? description;
  ListMyCollectionsCollections.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyCollectionsCollections otherTyped = other as ListMyCollectionsCollections;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    description == otherTyped.description;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, description.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    return json;
  }

  ListMyCollectionsCollections({
    required this.id,
    required this.name,
    this.description,
  });
}

@immutable
class ListMyCollectionsData {
  final List<ListMyCollectionsCollections> collections;
  ListMyCollectionsData.fromJson(dynamic json):
  
  collections = (json['collections'] as List<dynamic>)
        .map((e) => ListMyCollectionsCollections.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyCollectionsData otherTyped = other as ListMyCollectionsData;
    return collections == otherTyped.collections;
    
  }
  @override
  int get hashCode => collections.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['collections'] = collections.map((e) => e.toJson()).toList();
    return json;
  }

  ListMyCollectionsData({
    required this.collections,
  });
}

