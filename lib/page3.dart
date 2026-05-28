import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
const Page3({ super.key });

  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text('Bali Island')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //header section
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjI9lg3JobxEHGtRTgn7v4fH02TWvqYfe8jw&s', 
              width: double.infinity, 
              height: 400, 
              fit: BoxFit.cover
              ),

              SizedBox(height: 25),
              Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text("Rp.2.000.000",
                    style: TextStyle(fontWeight: FontWeight(800),
                    fontSize: 30,
                    ),
                  ),
                  ),

                  SizedBox(height: 25),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text('Sebuah tempat pulau Bali yang membawakan pemandangan sungguh indah. NIKMATI THE REAL HEALING!',
                  textAlign: TextAlign.center,
                  ),
                  ),

                  SizedBox(height: 25),
                  ElevatedButton(
                      onPressed: () {
                        showDialog(context: context, 
                        builder: (BuildContext context){
                          return AlertDialog(
                            title: Text('Confirm Booking?'),
                            content: Text('Apakah kamu yakin ingin booking tempat ini?'),
                            actions: [
                              TextButton(
                                onPressed: (){
                                Navigator.of(context).pop();
                              },
                                child: Text('Batal', style: TextStyle(color: Colors.red),
                                ),
                              ),
                              TextButton(
                                onPressed: (){
                                Navigator.of(context).pop();
                              },
                                child: Text('Ya, Booking!', style: TextStyle(color: Colors.green),
                                ),
                              ),
                            ],
                          );
                        });
                      }, 
                      child: Text('BOOK NOW!', 
                      style: TextStyle(fontWeight: FontWeight(800),
                      color: Colors.black
                      ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          ),
        ),
    );
    
  }
}