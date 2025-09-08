#!/bin/bash
# time_logger.sh - Time Logger Program (Fixed)
# כותב חותמת זמן לקובץ time.log כל 10 שניות
# נעצר בצורה נאותה עם Ctrl+C (SIGINT)

# הגדרת משתנים
LOG_FILE="time.log"
INTERVAL=10
RUNNING=true

# פונקציה לטיפול בסיגנל SIGINT (Ctrl+C)
cleanup() {
    echo
    echo "$(date '+%Y-%m-%d %H:%M:%S') - נעצר בצורה נאותה..."
    RUNNING=false
    echo "$(date '+%Y-%m-%d %H:%M:%S') - Time logger stopped."
    exit 0
}

# רישום הפונקציה לטיפול בסיגנל
trap cleanup SIGINT

# פונקציה ליצירת קובץ הלוג עם הרשאות נכונות
create_log_file() {
    if [ ! -f "$LOG_FILE" ]; then
        # יצירת קובץ ריק
        touch "$LOG_FILE"
        # הגדרת הרשאות: קריאה וכתיבה לבעלים, קריאה לקבוצה ואחרים (644)
        chmod 644 "$LOG_FILE"
        echo "$(date '+%Y-%m-%d %H:%M:%S') - נוצר קובץ: $LOG_FILE"
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') - קובץ כבר קיים: $LOG_FILE"
    fi
}

# פונקציה לכתיבת חותמת זמן (ללא flock)
write_timestamp() {
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    # כתיבה פשוטה לקובץ (במקום flock נשתמש בכתיבה אטומית)
    echo "$timestamp" >> "$LOG_FILE"
    
    echo "$(date '+%Y-%m-%d %H:%M:%S') - נכתב: $timestamp"
}

# פונקציה לבדיקת הרשאות כתיבה
check_permissions() {
    local dir=$(dirname "$(pwd)/$LOG_FILE")
    if [ ! -w "$(pwd)" ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - שגיאה: אין הרשאת כתיבה בתיקייה"
        exit 1
    fi
}

# פונקציה ראשית
main() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - מתחיל רישום זמן לקובץ $LOG_FILE כל $INTERVAL שניות"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - לחץ Ctrl+C להפסקה"
    
    # בדיקת הרשאות
    check_permissions
    
    # יצירת קובץ הלוג אם לא קיים
    create_log_file
    
    # לולאת הלוגים הראשית
    while $RUNNING; do
        write_timestamp
        sleep $INTERVAL
    done
}

# הפעלת התוכנית
main "$@"