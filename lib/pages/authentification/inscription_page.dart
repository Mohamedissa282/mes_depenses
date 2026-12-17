import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';

class InscriptionPage extends StatefulWidget {
  final TextEditingController? eamilController;
  final TextEditingController? passwordController;
  final TextEditingController? nomController;
  const new({super.key, required this.eamilController, required this.nomController, required this.passwordController});

  @override
  State<InscriptionPage> createState() => _InscriptionPageState();

  
}

class _InscriptionPageState extends State<InscriptionPage> {

  bool _obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).InscriptionPage1,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: screenWith * 0.036,
            ),
          ),
          SizedBox(height:screenHeigth * 0.006),
          TextFormField(
            controller: widget.nomController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return S.of(context).InscriptionPage3;
              }
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(screenWith * 0.025),
                borderSide: BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.border),
                borderRadius: BorderRadius.circular(screenWith * 0.025),
              ),
              hintText: S.of(context).InscriptionPage2,
            
              prefixIcon: Icon(Icons.person),
            ),
          ),
          SizedBox(height: screenHeigth * 0.016),
          Text(
           S.of(context).connexionPage1,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: screenWith * 0.036,
            ),
          ),
          SizedBox(height: screenHeigth * 0.006),
          TextFormField(
            controller: widget.eamilController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return S.of(context).connexionPage2;
              }
              bool email = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$")
                  .hasMatch(value);

              if (!email) {
                return S.of(context).connexionPage3;
              }
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(screenWith * 0.025),
                borderSide: BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.border),
                borderRadius: BorderRadius.circular(screenWith * 0.025),
              ),
              hintText: S.of(context).connexionPage22,
              prefixIcon: Icon(Icons.email),
            ),
          ),
          SizedBox(height: screenHeigth * 0.016),

          Text(
            S.of(context).connexionPage4,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: screenWith * 0.036,
            ),
          ),
          SizedBox(height: screenHeigth * 0.006),
          TextFormField(
            
            obscureText: _obscurePassword,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return S.of(context).connexionPage5;
              }

              if (value.length < 4) {
                return S.of(context).connexionPage6;
              }
            },
            controller:widget.passwordController ,
            decoration: InputDecoration(
              hintText: S.of(context).connexionPage8,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility, color: AppColors.primaryLight,
                ),
              ),
              prefixIcon: Icon(Icons.lock_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(screenWith * 0.025),
                borderSide: BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.border),
                borderRadius: BorderRadius.circular(screenWith * 0.025),
              ),
            ),
          ),

        
        ],
      );
    
  }
}
