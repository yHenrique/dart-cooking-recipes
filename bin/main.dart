import 'package:http/http.dart';
import 'dart:convert';

void main() {
  filtrarReceitas(["ovo", "frango"]);
}

filtrarReceitas(List<String> listaIngredientes) async {
  String url =
      'https://raw.githubusercontent.com/alura-cursos/dart_assincronismo_api/aula05/.json/recipes.json';
  Response response = await get(Uri.parse(url));
  List<dynamic> listaReceitas = json.decode(response.body);
  List<dynamic> receitasDisponiveis = [];

  for (dynamic receitaDinamica in listaReceitas) {
    Map<String, dynamic> receita = receitaDinamica as Map<String, dynamic>;
    List<dynamic> ingredientesReceita = receita["ingredients"];

    bool containsAllIngredients = listaIngredientes.every((ingredient) {
      bool isContainsIngredient = false;
      for (String ingredienteReceita in ingredientesReceita) {
        if (ingredienteReceita.toLowerCase().contains(
          ingredient.toLowerCase(),
        )) {
          isContainsIngredient = true;
          break;
        }
      }
      return isContainsIngredient;
    });

    if (containsAllIngredients) {
      receitasDisponiveis.add(receita["name"]);
    }
  }

  for (String receita in receitasDisponiveis) {
    print("Receita: $receita");
  }
}
