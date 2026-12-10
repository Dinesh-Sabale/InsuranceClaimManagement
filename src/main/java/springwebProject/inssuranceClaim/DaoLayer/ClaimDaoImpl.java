package springwebProject.inssuranceClaim.DaoLayer;

import java.util.List;
import springwebProject.inssuranceClaim.FetchData.FetchData;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import springwebProject.inssuranceClaim.ServiceLayer.ClaimDao;
import springwebProject.inssuranceClaim.model.InsuranceClaim;


@Repository
public class ClaimDaoImpl implements ClaimDao
{
	@Autowired
    private JdbcTemplate t;

    public void setT(JdbcTemplate t)
    {
        this.t = t;
    }

    
    public int save(InsuranceClaim claim)
    {
        return t.update("insert into insurance_claim (policy_number,customer_name,claim_type,claim_amount,incident_date,description) values ('" + claim.getPolicyNumber() + "','"  + claim.getCustomerName() + "','"  + claim.getClaimType() + "','" + claim.getClaimAmount() + "','"  + claim.getIncidentDate() + "','"  + claim.getDescription() + "')");
    }

    
    public List <InsuranceClaim> findAll()
    {
       List l1=t.query("select * from insurance_claim", new FetchData());
       return l1;
    }

    
    public InsuranceClaim findById(int claimId)
    {
    	InsuranceClaim c1=t.queryForObject("select * from insurance_claim where claim_Id='"+claimId+"'", new FetchData());
        return c1;
    }

    public void update(InsuranceClaim claim)
    {
    	t.update("update insurance_claim set customer_name='"+claim.getCustomerName()+"',claim_type='"+claim.getClaimType()+"',claim_amount='"+claim.getClaimAmount()+"',incident_date='"+claim.getIncidentDate()+"',claim_status='"+claim.getClaimStatus()+"'where policy_number='"+claim.getPolicyNumber()+"'");
    	
    }

    
    public int deleteById(int claimId)
    {
        return t.update("delete from insurance_claim where claim_id='"+claimId+"'");
    }
    
    	
		


    public InsuranceClaim fetchSingle(String policyNumber)
    {
        List<InsuranceClaim> l1 = t.query(
            "select * from insurance_claim where policy_number='" + policyNumber + "'",
            new FetchData()
        );

        if(l1.isEmpty())
        {
            return null;
        }
        else
        {
            return l1.get(0);
        }
    }


    
    public List<InsuranceClaim> search(String keyword)
    {
        List<InsuranceClaim> l1 = t.query(
            "select * from insurance_claim where policy_number like '%" + keyword +
            "%' or customer_name like '%" + keyword + "%'",
            new FetchData()
        );

        return l1;
    }


	
}