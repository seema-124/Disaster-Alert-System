package com.ips.dao;

import com.ips.pojo.Volunteer;

public interface VolunteerDao {

    public Volunteer checkVolunteerCredentials(Volunteer v);
    public boolean addNewVolunteer(Volunteer v);
}
