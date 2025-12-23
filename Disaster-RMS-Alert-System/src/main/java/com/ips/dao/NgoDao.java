package com.ips.dao;

import java.util.List;
import com.ips.pojo.Ngo;
import com.ips.pojo.Resource;
import com.ips.pojo.HelpRequest;
import com.ips.pojo.Volunteer;

public interface NgoDao {
    public Ngo checkNgoCredentials(Ngo n);
    public boolean addNewNgo(Ngo n);
    public List<HelpRequest> getAllPendingRequests();
    public List<Volunteer> getAllVolunteers();
    public void assignTask(long requestId, int volunteerId);
    public List<HelpRequest> getAllAssignedTasks();
    public List<Resource> getAllResources();
}