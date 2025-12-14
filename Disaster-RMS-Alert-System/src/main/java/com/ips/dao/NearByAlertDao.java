package com.ips.dao;

import java.util.List;
import com.ips.pojo.NearByAlert;  

public interface NearByAlertDao {
    
    void saveAlert(NearByAlert alert);   
    List<NearByAlert> getAllAlerts();    
}
