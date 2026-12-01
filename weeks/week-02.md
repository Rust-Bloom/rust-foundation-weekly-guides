# Week 2: Rust's building blocks

**This week's goal**
By the end of this week, you'll understand variables, data types, functions and control flow, and you'll make your first open source contribution: a pull request to the Rust Bloom repo with a program you wrote yourself.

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
6. Submit it with a pull request · 25 min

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

**Hint:** use `f64` for temperatures so you can have decimals, like 36.6.

**Done when** your program prints a converted temperature for each value.

## Step 6 · Submit it with a pull request
Time: 25 minutes

**Why:** this is how open source works. You make a copy of a project (a fork), make your change, then ask the project to add it (a pull request). After this step, you'll have made your first open source contribution.

You'll do everything on the GitHub website. No commands needed.

**What to do**
1. Go to <https://github.com/Rust-Bloom/rust-foundation-weekly-guides> and sign in.
2. Click **Fork** at the top right, then **Create fork**. You now have your own copy of the repo.
3. In your fork, click the **members** folder.
4. Click **Add file**, then **Create new file**.
5. In the file name box, type your GitHub username, then `/README.md`. For example: `adaobi-dev/README.md`. Typing the `/` creates a folder for you.
6. Copy the template from the [members guide](../members/README.md) into the file, and fill it in with your details and your temperature converter code.
7. Click **Commit changes**, then **Commit changes** again.
8. Go back to the main page of your fork. You'll see a message about your change. Click **Contribute**, then **Open pull request**.
9. Give it a title like `Add Adaobi's Week 2 submission`, then click **Create pull request**.

**Done when** you can see your pull request in the **Pull requests** tab of the Rust Bloom repo.

**What happens next:** someone from the Rust Bloom team will review it. We might leave a comment or suggestion. That's normal in open source, and it's part of learning. Once it's approved, it's merged, and your work is part of the Rust Bloom repo.

**Check in:** post the link to your pull request in **#what-im-building**, and tell us one thing that clicked this week and one thing that's still confusing.

## Finished early, or already know the basics?

Here's how to go further this week:

1. **Keep going in Rustlings:** try **primitive_types**, then the next topics after it.
2. **Add to your converter:** convert the other way too, from Fahrenheit to Celsius.
3. **Build something small** using only chapter 3: a program that prints the first 20 Fibonacci numbers.
4. **Help someone** in **#ask-anything**, or with their pull request.

Share what you build in **#what-im-building**.
