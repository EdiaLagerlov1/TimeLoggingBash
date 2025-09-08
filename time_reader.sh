#!/bin/bash
# time_reader.sh - Time Reader Program (Fixed)
# קורא ומציג את חותמת הזמן האחרונה מקובץ time.log כל 7 שניות
# נעצר בצורה נאותה עם Ctrl+C (SIGINT)

# הגדרת משתנים
LOG_FILE="time.log"
INTERVAL=7
RUNNING=true

# פונקציה לטיפול בסיגנל SIGINT (Ctrl+C)
cleanup() {
    echo
    echo "$(date '+%Y-%m-%d %H:%M:%S') - נעצר בצורה נאותה..."
    RUNNING=false
    echo "$(date '+%Y-%m-%d %H:%M:%S') - Time reader stopped."
    exit 0
}

# רישום הפונקציה לטיפול בסיגנל
trap cleanup SIGINT

# פונקציה לקריאת השורה האחרונה מהקובץ (ללא flock)
read_last_timestamp() {
    local last_line=""
    
    # בדיקה אם הקובץ קיים
    if [ ! -f "$LOG_FILE" ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - קובץ $LOG_FILE לא נמצא"
        return 1
    fi
    
    # בדיקה אם הקובץ ריק
    if [ ! -s "$LOG_FILE" ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - קובץ הלוג ריק"
        return 1
    fi
    
    # קריאת השורה האחרונה (ללא flock)
    last_line=$(tail -n 1 "$LOG_FILE" 2>/dev/null)
    
    # הסרת רווחים מיותרים
    last_line=$(echo "$last_line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    
    if [ -n "$last_line" ]; then
        echo "$last_line"
        echo "$(date '+%Y-%m-%d %H:%M:%S') - נקרא זמן אחרון: $last_line" >&2
        return 0
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') - לא נמצא זמן תקין" >&2
        return 1
    fi
}

# פונקציה להצגת חותמת הזמן
display_timestamp() {
    local timestamp="$1"
    
    if [ -n "$timestamp" ]; then
        echo "זמן אחרון: $timestamp"
    else
        echo "אין זמן זמין (קובץ לא נמצא או ריק)"
    fi
}

# פונקציה לבדיקת הרשאות קריאה
check_permissions() {
    if [ ! -r "$(pwd)" ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - שגיאה: אין הרשאת קריאה בתיקייה"
        exit 1
    fi
}

# פונקציה ראשית
main() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - מתחיל קריאת זמן מקובץ $LOG_FILE כל $INTERVAL שניות"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - לחץ Ctrl+C להפסקה"
    
    # בדיקת הרשאות
    check_permissions
    
    # לולאת הקריאה הראשית
    while $RUNNING; do
        # הפרדה בין פלט debug לפלט רגיל
        timestamp=$(read_last_timestamp 2>/dev/null)
        display_timestamp "$timestamp"
        sleep $INTERVAL
    done
}

# הפעלת התוכנית
main "$@"