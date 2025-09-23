import { useEffect, useState } from "react";

function PatientList() {
  const [patients, setPatients] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetch("http://localhost:3000/api/patients")
      .then(response => response.json())
      .then(data => {
        setPatients(data);
        setLoading(false);
      })
      .catch(error => {
        console.error("Error fetching patients:", error);
        setLoading(false);
      });
  }, []);

  if (loading) return <p>Loading patients...</p>;

  return (
    <div>
      <h2>Patients</h2>
      <ul>
        {patients.map(patient => (
          <li key={patient.id}>
            {patient.name} (DOB: {patient.dob})
            {patient.prescriptions && patient.prescriptions.length > 0 && (
              <ul>
                {patient.prescriptions.map(rx => (
                  <li key={rx.id}>{rx.name} – {rx.dosage}</li>
                ))}
              </ul>
            )}
          </li>
        ))}
      </ul>
    </div>
  );
}

export default PatientList;
