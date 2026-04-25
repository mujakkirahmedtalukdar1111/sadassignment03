import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 0, 149),
        foregroundColor: const Color.fromARGB(255, 0, 251, 255),
        title: const Text("Hello"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.person)),
        ],
      ),

      // The side navigation menu
      drawer: NavigationDrawer(
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Color.fromARGB(255, 255, 0, 149)),
            accountName: Text("Name", style: TextStyle(color: Colors.white)),
            accountEmail: Text("Email", style: TextStyle(color: Colors.white)),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text("HomePage"),
            onTap: () {},
          ),
          ListTile(
            // Changed icon from personal_injury to person_outline for a profile
            leading: const Icon(Icons.person_outline),
            title: const Text("ProfilePage"), // Fixed spelling
            onTap: () {},
          ),
        ],
      ),

      // ADDED: The main content area
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome Back!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color.fromARGB(
                          255,
                          255,
                          0,
                          149,
                        ).withOpacity(0.2),
                        child: const Icon(
                          Icons.star,
                          color: Color.fromARGB(255, 255, 0, 149),
                        ),
                      ),
                      title: Text("Basic Item ${index + 1}"),
                      subtitle: const Text(
                        "Sample text for your basic design.",
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {},
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color.fromARGB(255, 255, 0, 149),
        foregroundColor: const Color.fromARGB(255, 0, 251, 255),
        tooltip: "Add Something!!",
        child: const Icon(Icons.add),
      ),

      // ADDED: Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color.fromARGB(255, 255, 0, 149),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
