# To-Do List Application
## Course: Operating Systems CPE212/EC342
## Pharos University in Alexandria

## How to Run
1. Open terminal in the project folder
2. Make the script executable:
   chmod +x todo.sh
3. Run the script:
   ./todo.sh

## Implemented Features
- Add Task (title + date with validation)
- View All Tasks (formatted table)
- Edit/Update Task (modify title and date by ID)
- Delete Task (by ID)
- Mark Task as Completed (by ID)
- Persistent storage via tasks.csv

## Bash Concepts Used
- Variables: FILE, HEADER, local variables
- Conditionals: if/else and case statement
- Loops: while loop for main menu, for loop for arrays
- Functions: add_task, view_tasks, edit_task, delete_task, complete_task, load_tasks, next_id, id_exists
- Arrays: mapfile loads CSV lines into array in load_tasks()
- File Handling: cut, grep, sed, redirection, mktemp
- Input Validation and Error Handling throughout

## Group Members
- Name: Nour Mohamed       ID: 202302744
- Name: Hazem Khattab      ID: 202302469

## Notes
- tasks.csv is automatically created on first run
- Date format must be YYYY-MM-DD
- Enter a valid ID to edit, delete, or complete a task
