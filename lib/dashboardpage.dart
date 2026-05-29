import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class DashboardPage extends StatefulWidget {
  DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}
class _DashboardPageState extends State<DashboardPage> {
  final Color brandColor = Color(0xff4c4cb4);
  bool _isLoading = false;
  Map<String, dynamic>? _userData;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchUserDetails();
  }


  Future<void> _fetchUserDetails() async
  {
    final url = Uri.parse('http://142.93.214.133:3641/api/get_user_detail');

    try {
      final response = await http.get(
        url,
      );
      if (response.statusCode == 200) {
        setState(() {
          _userData = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Failed to fetch user details';
          _isLoading= false;
        });
        }
      } catch (e) {
      setState(() {
        _errorMessage = 'Network error. Please check your connection';
        _isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: brandColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.menu, color: Colors.white, size: 28,),
            onPressed: () {

            },
          ),
          title: Text(
            _userData != null && _userData!['name'] != null
                ? 'Hello ${_userData!['name']}'
                : 'Hello Sales',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.notifications, color: Colors.white, size: 28,),
              onPressed: () {},
            ),
            SizedBox(width: 8,),

          ],
        ),
        body: SafeArea(
          child: _buildBodyContent(),
        )
    );
  }
  Widget _buildBodyContent() {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(color: brandColor,),
      );
    } 
    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_errorMessage!, style:  TextStyle(color: Colors.red, fontSize: 16),),
            SizedBox(height: 12,),
            ElevatedButton(
                onPressed: (){
                  setState(() {
                    _isLoading = true;
                    _errorMessage = null;
                  });
                  _fetchUserDetails();
                },
              child: Text('Retry'),

            )
          ],
        )
      );
    }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 35),

            Text(
              "Mobiz Demo",
              style: TextStyle(
                color: brandColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildDashboardButton(
                      icon: Icons.people_alt,
                      label: "Customers",
                      onTap: (){},
                    ),

                    SizedBox(height: 20,),

                    _buildDashboardButton(
                      icon: Icons.document_scanner,
                      label: "Invoices",
                      onTap: (){},
                    ),
                      SizedBox(height: 25,)
                  ],
                ),
              ),
            )
          ],
    );
  }

  Widget _buildDashboardButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
}){
    return InkWell(
      onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            color: brandColor,
            borderRadius: BorderRadius.circular(20),
            // boxShadow: [
            //   BoxShadow(
            //     color: brandColor.withOpacity(0.2),
            //     blurRadius: 10,
            //     offset: Offset(0, 4),
            //   )
            // ]
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 48,
              ),
              SizedBox(height: 12,),
              Text(
              label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2
                ),
              )
            ],
          ),

    )
    );
  }
}