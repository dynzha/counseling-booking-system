package bean;

import java.sql.Date;
import java.sql.Time;

public class Appointment {

    private String appointmentId;
    private String counselingType;
    private Date appointmentDate;
    private Time appointmentTime;
    private int studentId;
    private int counselorId;
    private String status;

    public Appointment() {}

    public String getAppointmentId() { return appointmentId; }
    public void setAppointmentId(String appointmentId) { this.appointmentId = appointmentId; }

    public String getCounselingType() { return counselingType; }
    public void setCounselingType(String counselingType) { this.counselingType = counselingType; }

    public Date getAppointmentDate() { return appointmentDate; }
    public void setAppointmentDate(Date appointmentDate) { this.appointmentDate = appointmentDate; }

    public Time getAppointmentTime() { return appointmentTime; }
    public void setAppointmentTime(Time appointmentTime) { this.appointmentTime = appointmentTime; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public int getCounselorId() { return counselorId; }
    public void setCounselorId(int counselorId) { this.counselorId = counselorId; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
