
import 'package:flutter/material.dart';
import 'package:todo_list/screens/home.dart';


class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      
        title: const Text('Sign Up Page'),
      ),
      body: 
       
      Center(
        
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
         
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                child: const TextField(
                  decoration: InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8.0),
                child: const TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {
                    // Handle login logic
                    Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Home()),
            );

                    print('Login button pressed');
                  },
                  child: const Text('Sign Up'),
                   
                ),
                
              ),
              
                 
            ],
          ),
        ),
      ),
    );
  }
}