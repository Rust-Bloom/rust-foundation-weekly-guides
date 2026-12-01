# Week 2: Rust's building blocks

**This week's goal**

By the end of this week, you'll understand variables, data types, functions and control flow, and you'll make your first open source contribution: a pull request to the Rust Bloom projects repo with a program you wrote yourself.

**Time needed**

About 3.5 to 4 hours across the week. Go at your own pace.

**Before you start**

Finish Week 1 first. If you're still on it, that's fine. Carry on from where you are and join us when you're ready.

**This week's steps**
1. Variables and data types (Book 3.1–3.2) · 50 min
2. Functions, comments and control flow (Book 3.3–3.5) · 1 hour
3. Install Rustlings · 20 min
4. Practise with Rustlings · 45 min
5. Write a temperature converter · 30 min
6. Submit it with a pull request · 30 min

**How to use this guide**

Work through the steps below in order, and move on when you reach **Done when**.
Stuck at any point? Ask in **#ask-anything** on our Discord.

## Step 1 · Variables and data types
The Rust Book, sections 3.1 and 3.2 · 50 minutes

**What you'll learn**
- How to store values in variables, and what `mut` means
- Rust's basic data types: numbers, true/false, characters, tuples and arrays

**What to do**
1. Open chapter 3: <https://rust-book.cs.brown.edu/ch03-00-common-programming-concepts.html>
2. Read **3.1 Variables and Mutability** and **3.2 Data Types**.
3. Try the examples yourself in VS Code or the Playground (<https://play.rust-lang.org>). Change the values and see what happens.
4. Complete the quizzes in both sections.

**Done when** you've finished the quizzes for 3.1 and 3.2.

## Step 2 · Functions, comments and control flow
The Rust Book, sections 3.3 to 3.5 · 1 hour

**What you'll learn**
- How to write your own functions
- How to leave notes in your code with comments
- How to make decisions with `if` and repeat things with loops

**What to do**
1. Read **3.3 Functions**, **3.4 Comments** and **3.5 Control Flow**.
2. Try the examples yourself as you go.
3. Complete the quizzes in each section.

**Done when** you've finished the quizzes for 3.3 and 3.5.

**Tip:** take this slowly. These are the building blocks for everything that follows.

## Step 3 · Install Rustlings
Time: 20 minutes

**Why:** Rustlings gives you small broken programs to fix. It's the best way to make what you've read stick.

**What to do**
1. Open your terminal and run:

   ```
   cargo install rustlings
   ```

   This takes several minutes and may look stuck. It isn't. Let it finish.
2. Then run these one at a time:

   ```
   rustlings init
   cd rustlings
   rustlings
   ```
3. Open the **rustlings** folder in VS Code (File → Open Folder). The exercises are in the **exercises** folder.

**Done when** Rustlings is running in your terminal and showing the first exercise.

**Stuck?** Ask in **#ask-anything** with a screenshot of what you see.

## Step 4 · Practise with Rustlings
Time: 45 minutes

**How it works**

Keep Rustlings running in your terminal. It shows you one exercise at a time. Open that file in VS Code, fix the code, and save. Rustlings checks it automatically and moves you to the next one.

**What to do**

Work through these four topics:
- **intro**
- **variables**
- **functions**
- **if**

**Useful keys in Rustlings**
- `h` shows a hint
- `l` shows the list of exercises and your progress
- `q` quits (your progress is saved)

**Done when** you've finished all four topics.

**Tip:** read the error messages carefully. Rust's compiler usually tells you what's wrong and how to fix it.

## Step 5 · Write a temperature converter
Time: 30 minutes

**What to build**

A small program that converts temperatures from Celsius to Fahrenheit, using only what you learned in chapter 3.

**Your program should:**
1. Have a function called `celsius_to_fahrenheit` that takes a temperature in Celsius and returns it in Fahrenheit. The formula is: Fahrenheit = Celsius × 9 / 5 + 32
2. Use a loop in `main` to convert a few temperatures, for example 0, 25, 37 and 100, and print each result.

**What to do**
1. Create a new project: `cargo new temperature`
2. Write your program in `src/main.rs`, then run it with `cargo run`.
3. Keep the code. You'll submit it in the next step.

**Hint:** use `f64` for temperatures so you can have decimals, like 36.6. Write whole numbers with a decimal point too, like `25.0`, or Rust will treat them as a different type.

**Done when** your program prints a converted temperature for each value.

## Step 6 · Submit it with a pull request
Time: 30 minutes

**Why:** this is how open source works. You make your own copy of a project (a fork), add your change, then ask the project to include it (a pull request). After this step, you'll have made your first open source contribution, and your converter will live in the Rust Bloom projects repo for anyone to see.

You'll do everything on the GitHub website. No commands needed.

**Part 1: Make your own copy**
1. Go to <https://github.com/Rust-Bloom/projects> and sign in.
2. Click **Fork** at the top right, then **Create fork**. You now have your own copy of the repo, at `github.com/your-username/projects`.

**Part 2: Create your folder**

Your work goes in a folder named exactly like your GitHub username, with a folder for this week's project inside it:
```
your-username/
  week-02-temperature/
    Cargo.toml
    src/
      main.rs
```
GitHub doesn't let you create an empty folder. Instead, you create your folders by typing them into the name of your first file, with a `/` after each folder name. Your folders appear as soon as you save that file.

3. In your fork, click **Add file**, then **Create new file**.
4. In the file name box, type your GitHub username, then `/`. You'll see it turn into a folder. Then type `week-02-temperature/` and it becomes a second folder. Finally type `Cargo.toml`.
   For example, if your username is `adaobi-dev`, the full name is `adaobi-dev/week-02-temperature/Cargo.toml`.
5. On your computer, open `Cargo.toml` from your temperature project in VS Code. Copy everything in it and paste it into the GitHub file.
6. Click **Commit changes**, then **Commit changes** again. Your folders now exist in your fork.

**Part 3: Add your code**

7. Click into your `week-02-temperature` folder, then click **Add file**, then **Create new file**.
8. Type `src/main.rs` as the file name. The `src` folder is created the same way.
9. Copy everything from your `src/main.rs` in VS Code, paste it in, and click **Commit changes**, then **Commit changes** again.

**Part 4: Open your pull request**

10. Go back to the main page of your fork. You'll see a message that your fork is ahead of Rust-Bloom/projects. Click **Contribute**, then **Open pull request**.
11. Give it a title like `Add Adaobi's Week 2 temperature converter`, then click **Create pull request**.

**Made a typo in a folder name?** Open the file, click the pencil icon to edit it, and fix the name in the file name box. GitHub moves it to the right folder when you commit.

Only those two files are needed. Don't upload the `target` folder: it's created on your computer when you run your code, and it doesn't belong in the repo.

**Done when** you can see your pull request in the **Pull requests** tab of <https://github.com/Rust-Bloom/projects>.

**Automatic checks:** GitHub checks that your files are in your own folder and that your project builds. A green tick means all is well. A red cross means something needs fixing: click **Details** to see what, fix it in your fork, and the checks run again by themselves.

**What happens next:** someone from the Rust Bloom team will review it. We might leave a comment or suggestion. That's normal in open source, and it's part of learning. Once it's approved, it's merged, and your project is part of the Rust Bloom projects repo.

**Check in:** post the link to your pull request in **#what-im-building**, and tell us one thing that clicked this week and one thing that's still confusing.

## Finished early, or already know the basics?

Here's how to go further this week:

1. **Keep going in Rustlings:** try **primitive_types**, then the next topics after it.
2. **Add to your converter:** convert the other way too, from Fahrenheit to Celsius.
3. **Build something small** using only chapter 3: a program that prints the first 20 Fibonacci numbers.
4. **Help someone** in **#ask-anything**, or with their pull request.

Share what you build in **#what-im-building**.
