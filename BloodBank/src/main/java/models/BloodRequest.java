package models;

public class BloodRequest {
    private int id;
    private String requesterName;
    private String email;
    private String phone;
    private String bloodGroup;
    private int units;
    private String hospital;
    private String city;
    private String message;

    public BloodRequest() {}

    public BloodRequest(String requesterName, String email, String phone,
                        String bloodGroup, int units, String hospital,
                        String city, String message) {
        this.requesterName = requesterName;
        this.email = email;
        this.phone = phone;
        this.bloodGroup = bloodGroup;
        this.units = units;
        this.hospital = hospital;
        this.city = city;
        this.message = message;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getRequesterName() { return requesterName; }
    public void setRequesterName(String requesterName) { this.requesterName = requesterName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }

    public int getUnits() { return units; }
    public void setUnits(int units) { this.units = units; }

    public String getHospital() { return hospital; }
    public void setHospital(String hospital) { this.hospital = hospital; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
}
