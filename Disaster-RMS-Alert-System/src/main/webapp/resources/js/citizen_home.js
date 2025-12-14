function showSection(sectionId) {
    const sections = document.querySelectorAll('.section');
    sections.forEach(s => s.classList.add('hidden'));
    document.getElementById(sectionId).classList.remove('hidden');

    // Set active sidebar link
    const links = document.querySelectorAll('.sidebar a');
    links.forEach(l => l.classList.remove('active'));
    if(sectionId === 'homeSection') links[0].classList.add('active');
    else if(sectionId === 'requestHelpForm') links[1].classList.add('active');
    else if(sectionId === 'markSafeForm') links[2].classList.add('active');
    else if(sectionId === 'alertsSection') links[3].classList.add('active');
    else if(sectionId === 'profileSection') links[4].classList.add('active');    
}
navigator.geolocation.getCurrentPosition(function(pos) {
    document.getElementById("lat").value = pos.coords.latitude;
    document.getElementById("lon").value = pos.coords.longitude;
    document.getElementById("locationForm").submit();
});