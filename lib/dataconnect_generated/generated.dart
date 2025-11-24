library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_demo_data.dart';

part 'list_public_recipes.dart';

part 'create_comment.dart';

part 'list_my_collections.dart';







class ExampleConnector {
  
  
  CreateDemoDataVariablesBuilder createDemoData () {
    return CreateDemoDataVariablesBuilder(dataConnect, );
  }
  
  
  ListPublicRecipesVariablesBuilder listPublicRecipes () {
    return ListPublicRecipesVariablesBuilder(dataConnect, );
  }
  
  
  CreateCommentVariablesBuilder createComment ({required String recipeId, required String text, }) {
    return CreateCommentVariablesBuilder(dataConnect, recipeId: recipeId,text: text,);
  }
  
  
  ListMyCollectionsVariablesBuilder listMyCollections () {
    return ListMyCollectionsVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-central1',
    'example',
    'tp1',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
