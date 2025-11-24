part of 'generated.dart';

class CreateCommentVariablesBuilder {
  String recipeId;
  String text;

  final FirebaseDataConnect _dataConnect;
  CreateCommentVariablesBuilder(this._dataConnect, {required  this.recipeId,required  this.text,});
  Deserializer<CreateCommentData> dataDeserializer = (dynamic json)  => CreateCommentData.fromJson(jsonDecode(json));
  Serializer<CreateCommentVariables> varsSerializer = (CreateCommentVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateCommentData, CreateCommentVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateCommentData, CreateCommentVariables> ref() {
    CreateCommentVariables vars= CreateCommentVariables(recipeId: recipeId,text: text,);
    return _dataConnect.mutation("CreateComment", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateCommentCommentInsert {
  final String id;
  CreateCommentCommentInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommentCommentInsert otherTyped = other as CreateCommentCommentInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateCommentCommentInsert({
    required this.id,
  });
}

@immutable
class CreateCommentData {
  final CreateCommentCommentInsert comment_insert;
  CreateCommentData.fromJson(dynamic json):
  
  comment_insert = CreateCommentCommentInsert.fromJson(json['comment_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommentData otherTyped = other as CreateCommentData;
    return comment_insert == otherTyped.comment_insert;
    
  }
  @override
  int get hashCode => comment_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['comment_insert'] = comment_insert.toJson();
    return json;
  }

  CreateCommentData({
    required this.comment_insert,
  });
}

@immutable
class CreateCommentVariables {
  final String recipeId;
  final String text;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateCommentVariables.fromJson(Map<String, dynamic> json):
  
  recipeId = nativeFromJson<String>(json['recipeId']),
  text = nativeFromJson<String>(json['text']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommentVariables otherTyped = other as CreateCommentVariables;
    return recipeId == otherTyped.recipeId && 
    text == otherTyped.text;
    
  }
  @override
  int get hashCode => Object.hashAll([recipeId.hashCode, text.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['recipeId'] = nativeToJson<String>(recipeId);
    json['text'] = nativeToJson<String>(text);
    return json;
  }

  CreateCommentVariables({
    required this.recipeId,
    required this.text,
  });
}

