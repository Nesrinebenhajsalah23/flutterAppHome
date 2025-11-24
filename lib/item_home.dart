import 'package:flutter/material.dart';

class ItemHome extends StatelessWidget {
  const ItemHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text("500 dt par mois"),
            subtitle: Text("S+1 ,50 m"),
            trailing: Icon(Icons.favorite_outline),
          ),
          Container(
            child: Image.asset("assets/test.jpg"),
          ),
          Container(
              padding: EdgeInsets.all(16),
              child: Text(
                  "Situe a paris, à moins de 700 metres de la gare du nord")),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: OverflowBar(
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                TextButton(
                    onPressed: () => {}, child: Text("vérifier la disponibilité")),
                TextButton(onPressed: () => {}, child: Text("Contacter Nous"))
              ],
            ),
          ),
        ],
      ),
    );
  }
}