import 'package:flutter/material.dart';
import 'package:flutter_winter_provider_api/provider/recipe_provider.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      validator: (value) =>
                          value!.isEmpty ? 'Name is required' : null,
                      controller: _nameController,
                    ),
                    ElevatedButton(
                      child: Text('Search'),
                      onPressed: () => Provider.of<RecipeProvider>(
                        context,
                        listen: false,
                      ).fetchRecipe(_nameController.text),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Consumer<RecipeProvider>(
                builder: (context, provider, child) {
                  if (provider.recipeResponse != null) {
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Column(
                        children: [
                          Image.network(
                            '${provider.recipeResponse?.recipes[0].image}',
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Name: ${provider.recipeResponse?.recipes[0].name}',
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Ingredients: ${provider.recipeResponse?.recipes[0].ingredients}',
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Instructions: ${provider.recipeResponse?.recipes[0].instructions}',
                          ),
                        ],
                      ),
                    );
                  } else if (provider.error != null) {
                    return Text(provider.error!);
                  } else if (provider.isLoading) {
                    return CircularProgressIndicator();
                  } else {
                    return Container();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
