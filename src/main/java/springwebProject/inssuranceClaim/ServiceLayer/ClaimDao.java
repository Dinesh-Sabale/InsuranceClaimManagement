package springwebProject.inssuranceClaim.ServiceLayer;

import java.util.List;
import springwebProject.inssuranceClaim.model.InsuranceClaim;

public interface ClaimDao {

    int save(InsuranceClaim claim);

    List<InsuranceClaim> findAll();

    InsuranceClaim findById(int claimId);

    void update(InsuranceClaim claim);

    int deleteById(int claimId);
    
    InsuranceClaim fetchSingle(String policyNumber);

	List<InsuranceClaim> search(String keyword);
    
}