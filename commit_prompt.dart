import 'dart:io';

void main() {
  print("\n🚀 CommitLint Interactive Commit Helper 🚀\n");

  // Define commit types
  Map<String, String> commitTypes = {
    "feat": "✨ A new feature",
    "merge": "🔀 Merge branch",
    "a11y": "♿ Accessibility improvement",
    "docs": "📜 Documentation changes",
    "bugfix": "🐛 Bug fix",
    "format": "💎 Code formatting changes",
    "styles": "💅 Styling changes",
    "refactor": "♻ Code refactoring",
    "perf": "🚀 Performance improvements",
    "test": "🛂 Adding/updating tests",
    "build": "📦 Build system changes",
    "ci": "🏭 CI configuration changes",
    "chore": "⚙ Miscellaneous tasks",
    "revert": "🗑 Reverting previous commit"
  };

  // Prompt for commit type
  print("🔹 Select commit type:");
  commitTypes.forEach((key, value) => print("  $key - $value"));

  stdout.write("> ");
  String? type = stdin.readLineSync()?.trim();

  if (type == null || !commitTypes.containsKey(type)) {
    print("❌ Invalid type. Please select from the list.");
    exit(1);
  }

  // Prompt for Jira ticket (scope)
  stdout.write("🔹 Enter Jira ticket number (e.g., PROJECT-123) or branch name (feature/SEB-75), or leave empty: ");
  String scope = stdin.readLineSync()?.trim() ?? '';

  if (scope.isNotEmpty && !RegExp(r'^[a-zA-Z0-9\-_/]+$').hasMatch(scope)) {
    print("❌ Invalid scope. Use Jira ticket (PROJECT-123) or branch name (feature/SEB-75).");
    exit(1);
  }

  // Prompt for commit message
  stdout.write("🔹 Write a short commit message: ");
  String subject = stdin.readLineSync()?.trim() ?? '';

  if (subject.isEmpty) {
    print("❌ Commit message cannot be empty.");
    exit(1);
  }

  // Prompt for longer description (optional)
  stdout.write("🔹 (Optional) Provide a longer commit description: ");
  String body = stdin.readLineSync()?.trim() ?? '';

  // Ask if it's a breaking change
  stdout.write("🔹 Are there any breaking changes? (yes/no): ");
  String isBreaking = stdin.readLineSync()?.trim().toLowerCase() ?? 'no';

  String commitMessage = scope.isNotEmpty ? "$type($scope): $subject" : "$type: $subject";

  if (body.isNotEmpty) {
    commitMessage += "\n\n$body";
  }

  if (isBreaking == 'yes') {
    stdout.write("🔹 Describe the breaking changes: ");
    String breakingDescription = stdin.readLineSync()?.trim() ?? '';
    if (breakingDescription.isEmpty) {
      print("❌ Breaking changes require a description.");
      exit(1);
    }
    commitMessage += "\n\nBREAKING CHANGE: $breakingDescription";
  }

  // Enforce commit message length
  if (commitMessage.length > 120) {
    print("❌ Commit message too long! Keep it under 120 characters.");
    exit(1);
  }

  // Ask if the commit affects any issues
  stdout.write("🔹 Does this commit affect any open issues? (yes/no): ");
  String isIssueAffected = stdin.readLineSync()?.trim().toLowerCase() ?? 'no';

  if (isIssueAffected == 'yes') {
    stdout.write("🔹 Add issue references (e.g., 'fix #123'): ");
    String issues = stdin.readLineSync()?.trim() ?? '';
    if (issues.isEmpty) {
      print("❌ You must provide an issue reference.");
      exit(1);
    }
    commitMessage += "\n\n$issues";
  }

  print("\n📝 Final Commit Message:\n");
  print("-------------------------------------------------");
  print(commitMessage);
  print("-------------------------------------------------\n");

  // Confirm before committing
  stdout.write("🔹 Proceed with this commit? (yes/no): ");
  String confirm = stdin.readLineSync()?.trim().toLowerCase() ?? 'no';

  if (confirm != 'yes') {
    print("❌ Commit cancelled.");
    exit(1);
  }

  // Execute Git commit
  Process.run('git', ['commit', '-m', commitMessage]).then((result) {
    stdout.write(result.stdout);
    stderr.write(result.stderr);
  });
}
