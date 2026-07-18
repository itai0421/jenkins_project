// פונקציה שמחזירה רשימת שירותים שהשתנו לפי git diff
def getChangedServices() {
    def services = []

    // מביא את רשימת הקבצים שהשתנו מול origin/main
    def diff = sh(
        script: "git diff --name-only origin/main",
        returnStdout: true
    ).trim().split('\n')

    // בודק כל קובץ ומזהה לאיזה שירות הוא שייך
    diff.each { file ->
        if (file.startsWith('user-service/')) services << 'user-service'
        if (file.startsWith('transaction-service/')) services << 'transaction-service'
        if (file.startsWith('notification-service/')) services << 'notification-service'
    }

    return services.unique()   // מחזיר רשימה ללא כפילויות
}
