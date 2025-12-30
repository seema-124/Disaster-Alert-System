$(document).ready(function() {
    // 1. NGO Table Initialization
    if ($('#ngoTable').length) {
        $('#ngoTable').DataTable({
            "pageLength": 10,
            "order": [[0, "desc"]],
            "language": {
                "search": "Filter NGOs:",
                "placeholder": "Search by name or location..."
            }
        });
    }

    // 2. Volunteer Table Initialization
    if ($('#volTable').length) {
        $('#volTable').DataTable({
            "pageLength": 10,
            "language": {
                "search": "Search Volunteer:",
            }
        });
    }
});