import Foundation

/// The crab's jokes. Each line is short: it has to fit the floating pet's window or the notch tooltip.
enum Quip {
    /// Right after the pet falls asleep (floating mode).
    static func sleep() -> String {
        [
            tr("Bonne nuit", "Good night", "شب‌بخیر"),
            tr("Petite sieste", "Quick nap", "یه چرت کوچولو"),
            tr("Zzz… pas maintenant", "Zzz… not now", "زد… الان نه"),
            tr("Appelle-moi", "Call me", "صدام کن"),
            tr("Je ne dors pas, je médite", "Not sleeping, meditating", "خواب نیستم، مدیتیشن می‌کنم"),
            tr("Le crabe fait la sieste", "The crab naps", "خرچنگ داره چرت می‌زنه"),
            tr("Réveillez-moi à la fin", "Wake me when it's done", "وقتی تموم شد بیدارم کن"),
            tr("Mode avion, cerveau aussi", "Airplane mode, brain too", "حالت پرواز، مغزم هم"),
            tr("Je fais semblant", "Just pretending", "دارم وانمود می‌کنم"),
            tr("Cinq minutes, promis", "Five minutes, promise", "پنج دقیقه، قول"),
            tr("Ronron de crustacé", "Crustacean snoring", "خرخر خرچنگی"),
            tr("Chut, je compile", "Shh, I'm compiling", "هیس، دارم کامپایل می‌کنم"),
        ].randomElement() ?? ""
    }

    /// The quota is nearly gone (95 % or more): the crab sweats with you.
    static func quotaNearlyGone() -> String {
        [
            tr("Le quota fond, moi aussi je transpire", "Quota is melting, so am I", "سهمیه داره آب می‌شه، منم عرق کردم"),
            tr("Plus que quelques tokens, je compte", "Just a few tokens left, counting", "چند توکن مونده، دارم می‌شمرم"),
            tr("Ça chauffe côté quota", "Quota's running hot", "سهمیه داغ شده"),
            tr("Je mets mes pinces en pause", "Pausing my claws", "پنجه‌هام رو نگه می‌دارم"),
            tr("Économisons chaque mot", "Let's spend every word wisely", "هر کلمه رو با حساب خرج کنیم"),
            tr("Le compteur tremble", "The meter is trembling", "کنتور داره می‌لرزه"),
            tr("Mode économie, crabe activé", "Saver mode, crab engaged", "حالت صرفه‌جویی، خرچنگ روشن شد"),
        ].randomElement() ?? ""
    }

    /// Added to a notice that a session waits for an answer.
    static func waitingForYou() -> String {
        [
            tr("promis, c'est vite fait", "promise, it's quick", "قول، سریعه"),
            tr("je ne mords pas", "I don't bite", "گاز نمی‌گیرم"),
            tr("je fais le guet", "I'm on lookout", "دارم نگهبانی می‌دم"),
            tr("un clic et on repart", "one click and we're off", "یه کلیک و راه می‌افتیم"),
            tr("je tape du pied", "tapping my foot", "دارم پا می‌زنم"),
            tr("la balle est dans ton camp", "the ball's in your court", "توپ تو زمینته"),
            tr("je patiente, pinces croisées", "waiting, claws crossed", "صبر می‌کنم، پنجه‌ها رو هم"),
            tr("je ne lis pas par-dessus ton épaule", "not reading over your shoulder", "از رو شونه‌ت نگاه نمی‌کنم"),
        ].randomElement() ?? ""
    }

    /// Added to a notice that a turn failed.
    static func failed() -> String {
        [
            tr("ce n'est pas moi, c'est le câble", "not my fault, blame the cable", "تقصیر من نبود، تقصیر کابل بود"),
            tr("je jure que ça marchait tout à l'heure", "it worked a minute ago, I swear", "قسم می‌خورم یه دقیقه پیش کار می‌کرد"),
            tr("on relance, c'est pas grave", "let's retry, no big deal", "دوباره امتحان می‌کنیم، مهم نیست"),
            tr("le bug a des pinces aussi", "the bug has claws too", "باگ هم پنجه داره"),
            tr("j'ai déjà oublié, et toi ?", "already forgot, did you?", "من که فراموش کردم، تو چی؟"),
        ].randomElement() ?? ""
    }

    /// Added to a notice that a long turn finished.
    static func finished() -> String {
        [
            tr("enfin, je commençais à faire la sieste", "finally, I was starting a nap", "بالاخره، داشتم چرت می‌زدم"),
            tr("pas mal, je reprends mon souffle", "not bad, catching my breath", "خوب بود، نفسی تازه می‌کنم"),
            tr("ça valait l'attente", "worth the wait", "ارزش انتظار داشت"),
            tr("c'est fait, pinces levées", "done, claws up", "تموم شد، پنجه‌ها بالا"),
        ].randomElement() ?? ""
    }

    /// Said at the top of a window, after the walk.
    static func wander() -> String {
        [
            tr("Belle vue d'ici", "Nice view", "منظره‌ام قشنگه"),
            tr("Je surveille", "I'm watching", "دارم نگاه می‌کنم"),
            tr("Je patrouille", "On patrol", "گشت می‌زنم"),
            tr("Tu bosses bien, continue", "Keep it up", "خوب داری کار می‌کنی، ادامه بده"),
            tr("Je ne touche à rien, promis", "I'm not touching anything", "به چیزی دست نمی‌زنم، قول"),
            tr("Petit tour de reconnaissance", "Quick reconnaissance lap", "یه دور شناسایی"),
            tr("Ce bouton, je ne l'ai pas vu", "I did not see that button", "اون دکمه رو ندیدم"),
            tr("Je fais de l'exercice", "Doing some exercise", "دارم ورزش می‌کنم"),
            tr("Ce bord est pas mal", "Nice edge this", "لبه‌ی خوبیه"),
            tr("Je reviens dans un instant", "Back in a moment", "یه لحظه دیگه برمی‌گردم"),
        ].randomElement() ?? ""
    }
}
