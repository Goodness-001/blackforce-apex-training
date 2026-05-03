public class HRService {

    // ── CONSTANT ──────────────────────────────────────────
    public static final Integer WARNING_DAYS = 5;

    // ── METHOD 1: Check Leave Balance ─────────────────────
    public static void checkLeaveBalance(List<String> names, List<Integer> taken, List<Integer> allowed) {
        for (Integer i = 0; i < names.size(); i++) {
            Integer remaining = allowed[i] - taken[i];
            if (remaining < 0) {
                System.debug(names[i] + ' has EXCEEDED leave by ' + Math.abs(remaining) + ' days');
            } else if (remaining <= WARNING_DAYS) {
                System.debug(names[i] + ' is on WARNING — only ' + remaining + ' days left');
            } else {
                System.debug(names[i] + ' is OK — ' + remaining + ' days remaining');
            }
        }
    }

    // ── METHOD 2: Check Invoices ───────────────────────────
    public static Decimal checkInvoices(List<String> clients, List<Integer> daysLeft, List<Decimal> amounts, List<String> statuses) {
        Decimal outstanding = 0;
        for (Integer i = 0; i < clients.size(); i++) {
            if (statuses[i] == 'Unpaid' && daysLeft[i] < 0) {
                outstanding += amounts[i];
                System.debug('OVERDUE: ' + clients[i] + ' owes ₦' + amounts[i]);
            } else {
                System.debug(clients[i] + ' — Status: ' + statuses[i] + ' | Days left: ' + daysLeft[i]);
            }
        }
        System.debug('Total Outstanding: ₦' + outstanding);
        return outstanding;
    }

    // ── METHOD 3: Onboarding Report ───────────────────────
    public static void onboardingReport(List<String> names, List<String> depts, List<Integer> pcts) {
        Map<String, List<String>> deptMap = new Map<String, List<String>>();
        for (Integer i = 0; i < names.size(); i++) {
            if (!deptMap.containsKey(depts[i])) {
                deptMap.put(depts[i], new List<String>());
            }
            String entry = names[i] + ' (' + pcts[i] + '%)';
            deptMap.get(depts[i]).add(entry);
        }
        for (String dept : deptMap.keySet()) {
            System.debug('── Department: ' + dept + ' ──');
            for (String entry : deptMap.get(dept)) {
                System.debug('   ' + entry);
            }
        }
    }

    // ── METHOD 4: getSummaryString (Assignment 2) ─────────
    public static String getSummaryString(Integer exceeded, Integer warning, Integer ok) {
        return exceeded + ' exceeded, ' + warning + ' warning, ' + ok + ' ok';
    }
}