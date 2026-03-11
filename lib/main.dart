import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const EchoBoostApp());
}

/* ================= THEME COLORS ================= */
const LinearGradient appGradient = LinearGradient(
  colors: [
    Color(0xFF1A1F71),
    Color(0xFF4B2E83),
    Color(0xFF6A5ACD),
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const Color cardColor = Color(0xFF4B2E83);

/* ================= APP ================= */
class EchoBoostApp extends StatelessWidget {
  const EchoBoostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

/* ================= SPLASH ================= */
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: controller,
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Echo Boost",
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4B2E83),
                ),
              ),
              SizedBox(height: 12),
              Text("Powered by The Marketing Junction"),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= LOGIN ================= */
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  void dispose() {
    userCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void login() {
    String user = userCtrl.text.trim().toLowerCase();

    if (user == "robert" && passCtrl.text == "rahim") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AdminDashboard()),
      );
    } else if (companies.containsKey(user) && passCtrl.text == "1") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CompanyDashboard(company: user)),
      );
    } else if (employees.containsKey(user) && passCtrl.text == "1") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => EmployeeDashboard(employee: user),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid username or password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: appGradient),
        child: Center(
          child: Card(
            elevation: 8,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Sign In",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: userCtrl,
                    decoration: const InputDecoration(labelText: "Username"),
                  ),
                  TextField(
                    controller: passCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: "Password"),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4B2E83),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    child: const Text("Login"),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ================= DATA ================= */
Map<String, int> packages = {
  "solo": 5,
  "starter": 10,
  "growth": 25,
  "scale": 75,
  "enterprise": 999,
};

Map<String, int> postLimits = {
  "solo": 50,
  "starter": 150,
  "growth": 300,
  "scale": 500,
  "enterprise": 1000,
};

Map<String, int> employeePostCredits = {};
Map<String, DateTime> employeeCreditLastReset = {};
Map<String, String> taskCreatedBy = {};
Map<String, DateTime> taskOpenTime = {};

Map<String, int> companies = {};
Map<String, String> companyPackage = {};
Map<String, List<String>> companyEmployees = {};
Map<String, List<String>> tasks = {};
Map<String, DateTime> taskExpiry = {};
Map<String, String> employees = {};
Map<String, String> employeeNames = {};
Map<String, Set<String>> completedTasks = {};
Map<String, String> taskNames = {};
Map<String, String> companyStatus = {};
Map<String, String> employeeStatus = {};

/* ================= ADMIN DASHBOARD ================= */
class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final companyCtrl = TextEditingController();
  String selectedPackage = "solo";

  @override
  void dispose() {
    companyCtrl.dispose();
    super.dispose();
  }

  void addCompanyDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Company"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: companyCtrl,
              decoration: const InputDecoration(labelText: "Company Name"),
            ),
            DropdownButton<String>(
              value: selectedPackage,
              items: packages.keys
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) => setState(() => selectedPackage = v!),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              String c = companyCtrl.text.trim().toLowerCase();
              if (c.isEmpty) return;
              companies[c] = packages[selectedPackage]!;
              companyPackage[c] = selectedPackage;
              companyEmployees[c] = [];
              tasks[c] = [];
              companyStatus[c] = "Active";
              companyCtrl.clear();
              setState(() {});
              Navigator.pop(context);
            },
            child: const Text("Add"),
          )
        ],
      ),
    );
  }

  double overallEngagement() {
    int totalTasksAll = 0;
    int totalEmployeesAll = 0;
    int totalCompleted = 0;

    for (var comp in companies.keys) {
      var emps = companyEmployees[comp] ?? [];
      var taskList = tasks[comp] ?? [];
      totalTasksAll += taskList.length;
      totalEmployeesAll += emps.length;
      for (var e in emps) {
        totalCompleted += (completedTasks[e] ?? {}).length;
      }
    }

    if (totalTasksAll == 0 || totalEmployeesAll == 0) return 0;
    return (totalCompleted / (totalTasksAll * totalEmployeesAll)) * 100;
  }

  int totalEmployeesCount() {
    int total = 0;
    for (var comp in companies.keys) {
      total += companyEmployees[comp]?.length ?? 0;
    }
    return total;
  }

  int totalTasksCount() {
    int total = 0;
    for (var comp in companies.keys) {
      total += tasks[comp]?.length ?? 0;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    int totalCompanies = companies.length;
    int totalEmployees = totalEmployeesCount();
    int totalTasks = totalTasksCount();
    double engagement = overallEngagement();

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(gradient: appGradient),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Hi Robert!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Campaigns Running: $totalCompanies",
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: addCompanyDialog,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: cardColor,
                      ),
                      child: const Text("Add Company"),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.white, size: 32),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                          (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _infoCard("Companies", totalCompanies.toString()),
                _infoCard("Total Emp", totalEmployees.toString()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _infoCard("Task Counter", totalTasks.toString()),
                _infoCard("Engagement %", engagement.toStringAsFixed(0)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: ListTile(
                title: const Text(
                  "Track Your Sales",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: 28,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SalesScreen()),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: companies.keys.map((c) {
                return Card(
                  color: cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    title: Text(
                      c,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "Package: ${companyPackage[c]}\nUsername: $c | Password: 1",
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 28,
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdminCompanyDetails(company: c),
                        ),
                      );
                      setState(() {});
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Expanded(
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= SALES SCREEN ================= */
class SalesScreen extends StatelessWidget {
  const SalesScreen({super.key});

  Widget _salesCard(String title, String value) {
    return Card(
      color: cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(gradient: appGradient),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Sales",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1,
                children: [
                  _salesCard("Total Sales", "1,248"),
                  _salesCard("Total Earnings (£)", "£42,350"),
                  _salesCard("Monthly Sales", "186"),
                  _salesCard("Monthly Earnings (£)", "£6,120"),
                  _salesCard("New Sales This Week", "34"),
                  _salesCard("Expired Subscriptions", "12"),
                  _salesCard("Retained Clients (Month)", "97"),
                  _salesCard("Avg Monthly Earnings (£)", "£5,780"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= ADMIN COMPANY DETAILS ================= */
class AdminCompanyDetails extends StatefulWidget {
  final String company;
  const AdminCompanyDetails({super.key, required this.company});

  @override
  State<AdminCompanyDetails> createState() => _AdminCompanyDetailsState();
}

class _AdminCompanyDetailsState extends State<AdminCompanyDetails> {
  String status = "Active";
  String selectedPackage = "solo";
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });

    status = companyStatus[widget.company] ?? "Active";
    selectedPackage = companyPackage[widget.company] ?? "solo";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void showStatusPopup() {
    String tempStatus = status;
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setLocalState) => AlertDialog(
          title: const Text("Change Status"),
          content: DropdownButton<String>(
            isExpanded: true,
            value: tempStatus,
            items: const [
              DropdownMenuItem(value: "Active", child: Text("Active")),
              DropdownMenuItem(value: "Suspended", child: Text("Suspended")),
              DropdownMenuItem(value: "Deleted", child: Text("Deleted")),
            ],
            onChanged: (v) {
              if (v != null) setLocalState(() => tempStatus = v);
            },
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                if (tempStatus == "Deleted") {
                  final employeeList = companyEmployees[widget.company] ?? [];
                  for (final e in employeeList) {
                    employees.remove(e);
                    employeeNames.remove(e);
                    completedTasks.remove(e);
                    employeeStatus.remove(e);
                    employeePostCredits.remove(e);
                    employeeCreditLastReset.remove(e);
                  }
                  companies.remove(widget.company);
                  companyEmployees.remove(widget.company);
                  tasks.remove(widget.company);
                  companyPackage.remove(widget.company);
                  companyStatus.remove(widget.company);
                  Navigator.pop(context);
                  Navigator.pop(context);
                  return;
                }
                setState(() {
                  status = tempStatus;
                  companyStatus[widget.company] = tempStatus;
                });
                Navigator.pop(context);
              },
              child: const Text("Apply"),
            )
          ],
        ),
      ),
    );
  }

  void showPackagePopup() {
    String tempPackage = selectedPackage;
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setLocalState) => AlertDialog(
          title: const Text("Change Package"),
          content: DropdownButton<String>(
            isExpanded: true,
            value: tempPackage,
            items: packages.keys
                .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                .toList(),
            onChanged: (v) {
              if (v != null) setLocalState(() => tempPackage = v);
            },
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  selectedPackage = tempPackage;
                  companyPackage[widget.company] = tempPackage;
                });
                Navigator.pop(context);
              },
              child: const Text("Apply"),
            )
          ],
        ),
      ),
    );
  }

  bool isExpired(String url) =>
      taskExpiry.containsKey(url) && DateTime.now().isAfter(taskExpiry[url]!);

  String remaining(String url) {
    if (!taskExpiry.containsKey(url)) return "";
    final d = taskExpiry[url]!.difference(DateTime.now());
    if (d.isNegative) return "Expired";
    final hours = d.inHours;
    final minutes = d.inMinutes % 60;
    final seconds = d.inSeconds % 60;
    return "${hours.toString().padLeft(2, '0')}h "
        "${minutes.toString().padLeft(2, '0')}m "
        "${seconds.toString().padLeft(2, '0')}s";
  }

  @override
  Widget build(BuildContext context) {
    int totalEmployees = companyEmployees[widget.company]?.length ?? 0;
    int totalTasks = tasks[widget.company]?.length ?? 0;
    int completedCount = 0;
    for (var e in companyEmployees[widget.company] ?? []) {
      completedCount += (completedTasks[e] ?? {}).length;
    }
    double engagement = totalTasks == 0 || totalEmployees == 0
        ? 0
        : (completedCount / (totalTasks * totalEmployees)) * 100;

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.only(top: 60, left: 16, right: 16, bottom: 24),
            decoration: const BoxDecoration(gradient: appGradient),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.company,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Text(
                            "Status: ",
                            style: TextStyle(color: Colors.white70),
                          ),
                          ElevatedButton(
                            onPressed: showStatusPopup,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: cardColor,
                            ),
                            child: Text(
                              status,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Row(
                        children: [
                          const Text(
                            "Package: ",
                            style: TextStyle(color: Colors.white70),
                          ),
                          ElevatedButton(
                            onPressed: showPackagePopup,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: cardColor,
                            ),
                            child: Text(
                              selectedPackage,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _infoCard("Employees", totalEmployees.toString()),
                _infoCard(
                  "Ongoing Tasks",
                  (totalTasks - completedCount).toString(),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _infoCard("Completed Tasks", completedCount.toString()),
                _infoCard("Engagement %", engagement.toStringAsFixed(0)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Posts",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: (tasks[widget.company] ?? []).map((taskUrl) {
                final expired = isExpired(taskUrl);
                int engagedCount = 0;
                for (var e in companyEmployees[widget.company] ?? []) {
                  if ((completedTasks[e] ?? {}).contains(taskUrl)) engagedCount++;
                }
                int totalEmps = companyEmployees[widget.company]?.length ?? 0;
                double postEngagementPercent =
                totalEmps == 0 ? 0 : (engagedCount / totalEmps) * 100;

                return Card(
                  color: cardColor,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          title: Text(
                            taskNames[taskUrl] ?? taskUrl,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            expired ? "Expired" : remaining(taskUrl),
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: ElevatedButton(
                            onPressed: expired
                                ? null
                                : () async {
                              await launchUrl(
                                Uri.parse(taskUrl),
                                mode: LaunchMode.externalApplication,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: expired ? Colors.grey : null,
                            ),
                            child: Text(expired ? "Expired" : "Open"),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Engaged: $engagedCount/$totalEmps | ${postEngagementPercent.toStringAsFixed(0)}%",
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Expanded(
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= COMPANY DASHBOARD ================= */
class CompanyDashboard extends StatefulWidget {
  final String company;
  const CompanyDashboard({super.key, required this.company});

  @override
  State<CompanyDashboard> createState() => _CompanyDashboardState();
}

class _CompanyDashboardState extends State<CompanyDashboard> {
  final taskCtrl = TextEditingController();
  final hoursCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    taskCtrl.dispose();
    hoursCtrl.dispose();
    nameCtrl.dispose();
    super.dispose();
  }

  void addTask() {
    if (taskCtrl.text.isEmpty || hoursCtrl.text.isEmpty) return;
    final h = int.tryParse(hoursCtrl.text);
    if (h == null) return;

    String taskUrl = taskCtrl.text.trim();
    tasks[widget.company] ??= [];
    tasks[widget.company]!.add(taskUrl);
    taskExpiry[taskUrl] = DateTime.now().add(Duration(hours: h));

    String taskName =
    nameCtrl.text.trim().isEmpty ? taskUrl : nameCtrl.text.trim();
    taskNames[taskUrl] = taskName;

    taskCtrl.clear();
    hoursCtrl.clear();
    nameCtrl.clear();
    setState(() {});
  }

  bool isExpired(String url) =>
      taskExpiry.containsKey(url) && DateTime.now().isAfter(taskExpiry[url]!);

  String remaining(String url) {
    if (!taskExpiry.containsKey(url)) return "";
    final d = taskExpiry[url]!.difference(DateTime.now());
    if (d.isNegative) return "Expired";
    final hours = d.inHours;
    final minutes = d.inMinutes % 60;
    final seconds = d.inSeconds % 60;
    return "${hours.toString().padLeft(2, '0')}h "
        "${minutes.toString().padLeft(2, '0')}m "
        "${seconds.toString().padLeft(2, '0')}s";
  }

  @override
  Widget build(BuildContext context) {
    int totalEmployees = companyEmployees[widget.company]?.length ?? 0;
    int postsDone = tasks[widget.company]?.length ?? 0;
    int ongoingTasks =
        (tasks[widget.company] ?? []).where((t) => !isExpired(t)).length;

    int completedCount = 0;
    for (var e in companyEmployees[widget.company] ?? []) {
      completedCount += (completedTasks[e] ?? {}).length;
    }

    double engagement = postsDone == 0 || totalEmployees == 0
        ? 0
        : (completedCount / (postsDone * totalEmployees)) * 100;

    String package = companyPackage[widget.company] ?? "solo";
    String status = companyStatus[widget.company] ?? "Active";

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(gradient: appGradient),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hi ${widget.company}!",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Package: $package | Status: $status",
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(
                    Icons.leaderboard,
                    color: Colors.white,
                    size: 32,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LeaderboardScreen(company: widget.company),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    _infoCardWithProgress(
                      "Emp Limit",
                      totalEmployees,
                      packages[companyPackage[widget.company]] ?? 0,
                    ),
                    _infoCardWithProgress(
                      "Post Limit",
                      postsDone,
                      postLimits[companyPackage[widget.company]] ?? 0,
                    ),
                  ],
                ),
                Row(
                  children: [
                    _infoCard("Ongoing Tasks", ongoingTasks.toString()),
                    _infoCard("Engagement %", engagement.toStringAsFixed(0)),
                  ],
                ),
                const SizedBox(height: 16),
                Card(
                  color: cardColor,
                  child: ListTile(
                    title: const Text(
                      "Manage Employees",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ManageEmployeesScreen(company: widget.company),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: taskCtrl,
                  decoration:
                  const InputDecoration(labelText: "LinkedIn Post URL"),
                ),
                TextField(
                  controller: nameCtrl,
                  decoration:
                  const InputDecoration(labelText: "Instruction / Info"),
                ),
                TextField(
                  controller: hoursCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Expiry (Hours)"),
                ),
                ElevatedButton(onPressed: addTask, child: const Text("Add Task")),
                const SizedBox(height: 16),
                const Text("Posts", style: TextStyle(fontWeight: FontWeight.bold)),
                ...(tasks[widget.company] ?? []).map((taskUrl) {
                  final expired = isExpired(taskUrl);
                  int engagedCount = 0;
                  for (var e in companyEmployees[widget.company] ?? []) {
                    if ((completedTasks[e] ?? {}).contains(taskUrl)) {
                      engagedCount++;
                    }
                  }

                  int totalEmps = companyEmployees[widget.company]?.length ?? 0;
                  double postEngagementPercent =
                  totalEmps == 0 ? 0 : (engagedCount / totalEmps) * 100;

                  return Card(
                    color: cardColor,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            title: Text(
                              taskNames[taskUrl] ?? taskUrl,
                              style: const TextStyle(color: Colors.white),
                            ),
                            subtitle: Text(
                              expired ? "Expired" : remaining(taskUrl),
                              style: const TextStyle(color: Colors.white70),
                            ),
                            trailing: ElevatedButton(
                              onPressed: expired
                                  ? null
                                  : () async {
                                await launchUrl(
                                  Uri.parse(taskUrl),
                                  mode: LaunchMode.externalApplication,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: expired ? Colors.grey : null,
                              ),
                              child: Text(expired ? "Expired" : "Open"),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Engaged: $engagedCount/$totalEmps | ${postEngagementPercent.toStringAsFixed(0)}%",
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Expanded(
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCardWithProgress(String title, int done, int total) {
    double progress = total > 0 ? (done / total).clamp(0.0, 1.0) : 0.0;

    return Expanded(
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                "$done / $total",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: const SizedBox(),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Colors.greenAccent,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= MANAGE EMPLOYEES SCREEN ================= */
class ManageEmployeesScreen extends StatefulWidget {
  final String company;
  const ManageEmployeesScreen({super.key, required this.company});

  @override
  State<ManageEmployeesScreen> createState() => _ManageEmployeesScreenState();
}

class _ManageEmployeesScreenState extends State<ManageEmployeesScreen> {
  final empCtrl = TextEditingController();

  @override
  void dispose() {
    empCtrl.dispose();
    super.dispose();
  }

  void addEmployee() {
    String name = empCtrl.text.trim();
    if (name.isEmpty) return;

    int empLimit = packages[companyPackage[widget.company]] ?? 0;
    int currentCount = companyEmployees[widget.company]?.length ?? 0;

    if (currentCount >= empLimit) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Limit Reached"),
          content: Text(
            "Employee limit reached for your package (${companyPackage[widget.company]}). Please upgrade your package to add more employees.",
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
      return;
    }

    String username =
        name.toLowerCase().replaceAll(" ", "") + Random().nextInt(99).toString();

    employees[username] = widget.company;
    employeeNames[username] = name;
    completedTasks[username] = {};
    companyEmployees[widget.company] ??= [];
    companyEmployees[widget.company]!.add(username);
    employeeStatus[username] = "active";

    empCtrl.clear();
    setState(() {});
  }

  double engagementPercent(String username) {
    String company = employees[username]!;
    int totalTasks = tasks[company]?.length ?? 0;
    int done = (completedTasks[username] ?? {}).length;
    return totalTasks == 0 ? 0 : (done / totalTasks) * 100;
  }

  @override
  Widget build(BuildContext context) {
    int totalEmployees = companyEmployees[widget.company]?.length ?? 0;

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(gradient: appGradient),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Manage Employees",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Total Employees: $totalEmployees",
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: empCtrl,
              decoration: const InputDecoration(labelText: "Employee Name"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
              onPressed: addEmployee,
              style: ElevatedButton.styleFrom(
                backgroundColor: cardColor,
                foregroundColor: Colors.white,
              ),
              child: const Text("Add Employee"),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: (companyEmployees[widget.company] ?? []).map((e) {
                String status = employeeStatus[e] ?? "active";
                double percent = engagementPercent(e);

                return Card(
                  color: cardColor,
                  child: ListTile(
                    title: Text(
                      employeeNames[e] ?? e,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      "Username: $e | Password: 1\nEngagement: ${percent.toStringAsFixed(0)}% | Status: $status",
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert, color: Colors.white),
                      onSelected: (value) {
                        setState(() {
                          if (value == "suspend") {
                            employeeStatus[e] = "suspended";
                          } else if (value == "activate") {
                            employeeStatus[e] = "active";
                          } else if (value == "delete") {
                            companyEmployees[widget.company]!.remove(e);
                            employees.remove(e);
                            employeeNames.remove(e);
                            completedTasks.remove(e);
                            employeeStatus.remove(e);
                          }
                        });
                      },
                      itemBuilder: (_) => [
                        if (employeeStatus[e] == "active")
                          const PopupMenuItem(
                            value: "suspend",
                            child: Text("Suspend"),
                          ),
                        if (employeeStatus[e] == "suspended")
                          const PopupMenuItem(
                            value: "activate",
                            child: Text("Activate"),
                          ),
                        const PopupMenuItem(
                          value: "delete",
                          child: Text("Delete"),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= EMPLOYEE DASHBOARD ================= */
class EmployeeDashboard extends StatefulWidget {
  final String employee;
  const EmployeeDashboard({super.key, required this.employee});

  @override
  State<EmployeeDashboard> createState() => _EmployeeDashboardState();
}

class _EmployeeDashboardState extends State<EmployeeDashboard>
    with WidgetsBindingObserver {
  DateTime? _linkOpenedAt;
  String? _currentTask;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        _linkOpenedAt != null &&
        _currentTask != null) {
      final duration = DateTime.now().difference(_linkOpenedAt!).inSeconds;
      if (duration >= 15) {
        completedTasks[widget.employee] ??= {};
        completedTasks[widget.employee]!.add(_currentTask!);
      }
      _linkOpenedAt = null;
      _currentTask = null;
      setState(() {});
    }
  }

  void openTask(String taskUrl) async {
    _currentTask = taskUrl;
    _linkOpenedAt = DateTime.now();
    await launchUrl(Uri.parse(taskUrl), mode: LaunchMode.externalApplication);
  }

  Widget _infoCard(String title, String value) {
    return Expanded(
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String company = employees[widget.employee] ?? "";
    String status = employeeStatus[widget.employee] ?? "active";
    int totalTasks = tasks[company]?.length ?? 0;
    int completed = (completedTasks[widget.employee] ?? {}).length;
    int pending = totalTasks - completed;
    double completionPercent = totalTasks == 0 ? 0 : (completed / totalTasks) * 100;

    final leaderboard = (companyEmployees[company] ?? [])
        .map((e) {
      int done = (completedTasks[e] ?? {}).length;
      double percent = totalTasks == 0 ? 0 : (done / totalTasks) * 100;
      return {"user": e, "percent": percent};
    })
        .toList()
      ..sort(
            (a, b) => (b["percent"] as double).compareTo(a["percent"] as double),
      );

    int rank = leaderboard.indexWhere((e) => e["user"] == widget.employee) + 1;

    int expiringToday = (tasks[company] ?? [])
        .where(
          (t) =>
      taskExpiry.containsKey(t) &&
          taskExpiry[t]!.difference(DateTime.now()).inHours < 24 &&
          !taskExpiry[t]!.isBefore(DateTime.now()),
    )
        .length;

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(gradient: appGradient),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hi ${employeeNames[widget.employee] ?? widget.employee}!",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Company: $company | Tasks: $totalTasks",
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(
                    Icons.leaderboard,
                    color: Colors.white,
                    size: 32,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LeaderboardScreen(company: company),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _infoCard("Pending Tasks", pending.toString()),
                _infoCard("Completion %", completionPercent.toStringAsFixed(0)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _infoCard("Leaderboard Rank", "#$rank"),
                _infoCard("Expiring Today", expiringToday.toString()),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: cardColor,
                  child: ListTile(
                    title: const Text(
                      "Boost Your Post",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward, color: Colors.white),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BoostPostScreen(employee: widget.employee),
                        ),
                      );
                    },
                  ),
                ),
                ...(tasks[company] ?? []).map((taskUrl) {
                  final done =
                  (completedTasks[widget.employee] ?? {}).contains(taskUrl);
                  final expired = taskExpiry.containsKey(taskUrl) &&
                      DateTime.now().isAfter(taskExpiry[taskUrl]!);

                  String timeLeft() {
                    if (!taskExpiry.containsKey(taskUrl)) return "";
                    final d = taskExpiry[taskUrl]!.difference(DateTime.now());
                    if (d.isNegative) return "Expired";
                    return "${d.inHours.toString().padLeft(2, '0')}h ${(d.inMinutes % 60).toString().padLeft(2, '0')}m";
                  }

                  return Card(
                    color: done
                        ? Colors.green[400]
                        : expired || status == "suspended"
                        ? Colors.grey
                        : cardColor,
                    child: ListTile(
                      title: Text(
                        taskNames[taskUrl] ?? "Task",
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        expired || status == "suspended" ? "Expired" : timeLeft(),
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: expired || status == "suspended"
                          ? const Text(
                        "Expired",
                        style: TextStyle(color: Colors.white),
                      )
                          : done
                          ? const Icon(Icons.check, color: Colors.white)
                          : ElevatedButton(
                        onPressed: () => openTask(taskUrl),
                        child: const Text("Open"),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= BOOST POST SCREEN ================= */
class BoostPostScreen extends StatefulWidget {
  final String employee;
  const BoostPostScreen({super.key, required this.employee});

  @override
  State<BoostPostScreen> createState() => _BoostPostScreenState();
}

class _BoostPostScreenState extends State<BoostPostScreen>
    with WidgetsBindingObserver {
  final taskCtrl = TextEditingController();
  final hoursCtrl = TextEditingController();
  final nameCtrl = TextEditingController();

  DateTime? _linkOpenedAt;
  String? _currentTask;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _resetCreditsIfNeeded();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    taskCtrl.dispose();
    hoursCtrl.dispose();
    nameCtrl.dispose();
    super.dispose();
  }

  void _resetCreditsIfNeeded() {
    final now = DateTime.now();
    final last = employeeCreditLastReset[widget.employee];
    if (last == null || last.month != now.month || last.year != now.year) {
      employeePostCredits[widget.employee] = 5;
      employeeCreditLastReset[widget.employee] = now;
    }
  }

  void addTask() {
    if ((employeePostCredits[widget.employee] ?? 0) <= 0) return;
    if (taskCtrl.text.isEmpty || hoursCtrl.text.isEmpty) return;

    final h = int.tryParse(hoursCtrl.text);
    if (h == null) return;

    String company = employees[widget.employee]!;
    String taskUrl = taskCtrl.text.trim();
    tasks[company] ??= [];
    tasks[company]!.add(taskUrl);
    taskExpiry[taskUrl] = DateTime.now().add(Duration(hours: h));
    taskCreatedBy[taskUrl] = widget.employee;
    String taskName =
    nameCtrl.text.trim().isEmpty ? taskUrl : nameCtrl.text.trim();
    taskNames[taskUrl] = taskName;
    employeePostCredits[widget.employee] =
        (employeePostCredits[widget.employee] ?? 0) - 1;

    taskCtrl.clear();
    hoursCtrl.clear();
    nameCtrl.clear();
    setState(() {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        _linkOpenedAt != null &&
        _currentTask != null) {
      final duration = DateTime.now().difference(_linkOpenedAt!).inSeconds;
      if (duration >= 15) {
        completedTasks[widget.employee] ??= {};
        completedTasks[widget.employee]!.add(_currentTask!);
      }
      _linkOpenedAt = null;
      _currentTask = null;
      setState(() {});
    }
  }

  void openTask(String taskUrl) async {
    _currentTask = taskUrl;
    _linkOpenedAt = DateTime.now();
    await launchUrl(Uri.parse(taskUrl), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    String company = employees[widget.employee]!;
    int creditsLeft = employeePostCredits[widget.employee] ?? 5;

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(gradient: appGradient),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Boost Your Post",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Credits Left: $creditsLeft",
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: taskCtrl,
                  decoration:
                  const InputDecoration(labelText: "LinkedIn Post URL"),
                ),
                TextField(
                  controller: nameCtrl,
                  decoration:
                  const InputDecoration(labelText: "Post Name (Optional)"),
                ),
                TextField(
                  controller: hoursCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Expiry (Hours)"),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: creditsLeft <= 0 ? null : addTask,
                  child: const Text("Publish Post"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: (tasks[company] ?? [])
                  .where((t) => taskCreatedBy[t] == widget.employee)
                  .map((taskUrl) {
                final expired = taskExpiry.containsKey(taskUrl) &&
                    DateTime.now().isAfter(taskExpiry[taskUrl]!);
                String taskName = taskNames[taskUrl] ?? taskUrl;

                String timeLeft() {
                  if (!taskExpiry.containsKey(taskUrl)) return "";
                  final d = taskExpiry[taskUrl]!.difference(DateTime.now());
                  if (d.isNegative) return "Expired";
                  return "${d.inHours.toString().padLeft(2, '0')}h ${(d.inMinutes % 60).toString().padLeft(2, '0')}m";
                }

                return Card(
                  color: expired ? Colors.grey : cardColor,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          title: Text(
                            taskName,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            expired ? "Expired" : timeLeft(),
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: ElevatedButton(
                            onPressed: expired ? null : () => openTask(taskUrl),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: expired ? Colors.grey : null,
                            ),
                            child: Text(expired ? "Expired" : "Open"),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= LEADERBOARD ================= */
class LeaderboardScreen extends StatelessWidget {
  final String company;
  const LeaderboardScreen({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    final list = (companyEmployees[company] ?? [])
        .map((e) {
      int total = tasks[company]?.length ?? 0;
      int done = (completedTasks[e] ?? {}).length;
      double percent = total == 0 ? 0 : (done / total) * 100;
      return {"name": employeeNames[e] ?? e, "percent": percent};
    })
        .toList()
      ..sort(
            (a, b) => (b["percent"] as double).compareTo(a["percent"] as double),
      );

    return Scaffold(
      appBar: AppBar(title: const Text("Leaderboard")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: list.map((e) {
          return Card(
            color: cardColor,
            child: ListTile(
              title: Text(
                e["name"].toString(),
                style: const TextStyle(color: Colors.white),
              ),
              trailing: Text(
                "${(e["percent"] as double).toStringAsFixed(0)}%",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}