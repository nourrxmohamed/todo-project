#!/bin/bash

# VARIABLES
FILE="tasks.csv"
HEADER="ID,Title,Status,Date"

# Create file if not exists
init_file() {
    [[ ! -f $FILE ]] && echo "$HEADER" > "$FILE"
}

# ARRAY USAGE
load_tasks() {
    mapfile -t tasks < "$FILE"
}

# Get next ID
next_id() {
    last=$(tail -n 1 "$FILE" | cut -d',' -f1)

    if [[ "$last" =~ ^[0-9]+$ ]]; then
        echo $((last + 1))
    else
        echo 1
    fi
}

# Check ID exists
id_exists() {
    grep -q "^$1," "$FILE"
}

# Add Task
add_task() {

    read -p "Enter title: " title

    if [[ -z "$title" ]]; then
        echo "ERROR: Empty title."
        return
    fi

    read -p "Enter date (YYYY-MM-DD): " date

    if [[ ! "$date" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        echo "ERROR: Invalid date."
        return
    fi

    id=$(next_id)

    echo "$id,$title,Pending,$date" >> "$FILE"

    echo "Task added!"
}

# View Tasks
view_tasks() {

    echo ""
    printf "%-5s %-25s %-15s %-15s\n" "ID" "Title" "Status" "Date"
    echo "------------------------------------------------------------"

    load_tasks

    for line in "${tasks[@]}"
    do
        [[ "$line" == "$HEADER" ]] && continue

        id=$(echo "$line" | cut -d',' -f1)
        title=$(echo "$line" | cut -d',' -f2)
        status=$(echo "$line" | cut -d',' -f3)
        date=$(echo "$line" | cut -d',' -f4)

        printf "%-5s %-25s %-15s %-15s\n" "$id" "$title" "$status" "$date"
    done
}

# Edit Task
edit_task() {

    read -p "Enter task ID: " id

    if ! id_exists "$id"; then
        echo "ERROR: Task not found."
        return
    fi

    read -p "New title: " new_title

    if [[ -z "$new_title" ]]; then
        echo "ERROR: Empty title."
        return
    fi

    read -p "New date (YYYY-MM-DD): " new_date

    if [[ ! "$new_date" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        echo "ERROR: Invalid date."
        return
    fi

    temp=$(mktemp)

    while IFS= read -r line
    do
        current_id=$(echo "$line" | cut -d',' -f1)

        if [[ "$current_id" == "$id" ]]; then
            status=$(echo "$line" | cut -d',' -f3)
            echo "$id,$new_title,$status,$new_date"
        else
            echo "$line"
        fi

    done < "$FILE" > "$temp"

    mv "$temp" "$FILE"

    echo "Task updated!"
}

# Delete Task
delete_task() {

    read -p "Enter task ID: " id

    if ! id_exists "$id"; then
        echo "ERROR: Task not found."
        return
    fi

    grep -v "^$id," "$FILE" > temp.csv
    mv temp.csv "$FILE"

    echo "Task deleted!"
}

# Complete Task
complete_task() {

    read -p "Enter task ID: " id

    if ! id_exists "$id"; then
        echo "ERROR: Task not found."
        return
    fi

    sed -i "/^$id,/ s/Pending/Completed/" "$FILE"

    echo "Task completed!"
}

# MENU
menu() {

    echo ""
    echo "1. Add Task"
    echo "2. View Tasks"
    echo "3. Edit Task"
    echo "4. Delete Task"
    echo "5. Complete Task"
    echo "6. Exit"

    read -p "Choose: " choice

    case $choice in
        1) add_task ;;
        2) view_tasks ;;
        3) edit_task ;;
        4) delete_task ;;
        5) complete_task ;;
        6) exit ;;
        *) echo "Invalid option." ;;
    esac
}

# MAIN
init_file

while true
do
    menu
done

