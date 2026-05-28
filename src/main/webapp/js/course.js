function courseDetails(){

let course =
document.getElementById("course").value;

let duration =
document.getElementById("duration");

let fees =
document.getElementById("fees");

if(course === "Java Full Stack"){

duration.value = "6 Months";
fees.value = "50000";
}

else if(course === "Python Full Stack"){

duration.value = "5 Months";
fees.value = "45000";
}

else if(course === "Data Science"){

duration.value = "8 Months";
fees.value = "70000";
}

else if(course === "Web Development"){

duration.value = "4 Months";
fees.value = "35000";
}

else if(course === "Cyber Security"){

duration.value = "7 Months";
fees.value = "65000";
}

else if(course === "Cloud Computing"){

duration.value = "6 Months";
fees.value = "60000";
}

else{

duration.value = "";
fees.value = "";
}

}