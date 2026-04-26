import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
const ProfileScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFFF5F5F5),

appBar: AppBar(
title: const Text("Profile", style: TextStyle(color: Colors.black)),
centerTitle: true,
backgroundColor: Colors.transparent,
elevation: 0,
leading: const Icon(Icons.arrow_back, color: Colors.black),
),

body: SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
children: [

/// 👤 Avatar + Name
const CircleAvatar(
radius: 50,
backgroundImage: AssetImage('assets/avatar.png'),
),

const SizedBox(height: 10),

const Text(
"Alex Johnson",
style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
),

const SizedBox(height: 25),

/// 📊 Biometrics
biometricsSection(),

const SizedBox(height: 20),

/// 🔥 Calories Card
caloriesCard(),

const SizedBox(height: 20),

/// 🎯 Goal + Achieve
goalSection(),
],
),
),
);
}

/// -------------------------------
/// 📊 Biometrics Section
/// -------------------------------
Widget biometricsSection() {
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: const [
Text("Biometrics",
style: TextStyle(fontWeight: FontWeight.bold)),
Text("Edit", style: TextStyle(color: Colors.green)),
],
),

const SizedBox(height: 10),

Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
infoCard("WEIGHT", "75", "kg"),
infoCard("HEIGHT", "180", "cm"),
infoCard("AGE", "28", ""),
],
),
],
);
}

/// -------------------------------
/// 🧩 Info Card
/// -------------------------------
Widget infoCard(String title, String value, String unit) {
return Container(
width: 100,
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
),
child: Column(
children: [
Text(title, style: const TextStyle(color: Colors.grey)),
const SizedBox(height: 5),
Text("$value $unit",
style: const TextStyle(
fontSize: 18, fontWeight: FontWeight.bold)),
],
),
);
}

/// -------------------------------
/// 🔥 Calories Card
/// -------------------------------
Widget caloriesCard() {
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: const Color(0xFFE8F5E9),
borderRadius: BorderRadius.circular(20),
),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: const [
Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text("Calories Per Day",
style: TextStyle(color: Colors.black54)),
SizedBox(height: 5),
Text("850 kcal",
style:
TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
],
),
CircleAvatar(
backgroundColor: Colors.green,
child: Icon(Icons.local_fire_department, color: Colors.white),
)
],
),
);
}

/// -------------------------------
/// 🎯 Goal Section
/// -------------------------------
Widget goalSection() {
return Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
goalCard("Goal", "70 kg"),
goalCard("Achieve", "5 kg"),
],
);
}

/// -------------------------------
/// 🎯 Goal Card
/// -------------------------------
Widget goalCard(String title, String value) {
return Container(
width: 150,
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
),
child: Column(
children: [
Text(title, style: const TextStyle(color: Colors.grey)),
const SizedBox(height: 5),
Text(value,
style: const TextStyle(
fontSize: 18, fontWeight: FontWeight.bold)),
],
),
);
}
}

