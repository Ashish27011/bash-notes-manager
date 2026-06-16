#!/bin/bash

add_note() {
    echo "=== Add Note ==="
    read -p "Enter Your Text To Note:" note
    echo "$note" >> notes.txt
    echo "Your Text Sucessfully saved."
}

View_notes() {
    echo "=== View All Notes ==="
    echo ""
    cat  notes.txt
}
search_note() {
    echo "=== Search Text ==="
    echo ""
    read -p "Enter Note To Search:" search
    echo "Your Searched Text: "
    grep "$search" notes.txt
   
}
delete_note() {
    echo "=== Delete Note ==="
    echo ""
    read -p "Enter Note to Delete:" del
    sed -i "/$del/d" notes.txt
    echo "Note Deleted Sucessfully."
    echo "Your Remianing Notes: $notes.txt "
    cat notes.txt
}
count_note() {
    echo "=== Count Note ==="
    echo ""
    echo "Counted notes are:"
    wc -l notes.txt
    echo ""
}
clear_note() {
    echo "=== Clear All Notes ==="
    echo ""
    echo "removing all Notes....."
    sleep 0.5
    :> notes.txt
    echo "Done, All Notes are clear."
    cat notes.txt
}
Exit() {
    echo "Exiting..."
    sleep 0.5
    exit 0
}
while true;
 do
  echo "==== Notes Manager ===="
  echo ""
  echo "1. ADD Note"
  echo "2. View All Notes"
  echo "3. Search Note"
  echo "4. Delete Note"
  echo "5. Count Note"
  echo "6. Clear All Notes"
  echo "7. Exit"
  echo ""
  read -p "Enter Your Choise:" choise
  echo ""
 case "$choise" in
  1) add_note ;;
  2) View_notes ;;
  3) search_note ;;
  4) delete_note ;;
  5) count_note ;;
  6) clear_note ;;
  7) Exit ;;
 esac
  echo ""
  echo "-----------------------"
  echo ""
done
