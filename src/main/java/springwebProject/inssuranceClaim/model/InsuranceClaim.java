package springwebProject.inssuranceClaim.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

public class InsuranceClaim 
{
	 private int claimId;
	    private String policyNumber;
	    private String customerName;
	    private String claimType;
	    private BigDecimal claimAmount;
	    @DateTimeFormat(pattern = "yyyy-MM-dd")
	    private LocalDate incidentDate;
	    private String description;
	    private String claimStatus;
	    public InsuranceClaim()
	    {
	    	
	    }
	    
		public InsuranceClaim(int claimId, String policyNumber, String customerName, String claimType,
				BigDecimal claimAmount, LocalDate incidentDate, String description, String claimStatus) {
			super();
			this.claimId = claimId;
			this.policyNumber = policyNumber;
			this.customerName = customerName;
			this.claimType = claimType;
			this.claimAmount = claimAmount;
			this.incidentDate = incidentDate;
			this.description = description;
			this.claimStatus = claimStatus;
		}
		public int getClaimId() {
			return claimId;
		}
		public void setClaimId(int claimId) {
			this.claimId = claimId;
		}
		public String getPolicyNumber() {
			return policyNumber;
		}
		public void setPolicyNumber(String policyNumber) {
			this.policyNumber = policyNumber;
		}
		public String getCustomerName() {
			return customerName;
		}
		public void setCustomerName(String customerName) {
			this.customerName = customerName;
		}
		public String getClaimType() {
			return claimType;
		}
		public void setClaimType(String claimType) {
			this.claimType = claimType;
		}
		public BigDecimal getClaimAmount() {
			return claimAmount;
		}
		public void setClaimAmount(BigDecimal claimAmount) {
			this.claimAmount = claimAmount;
		}
		public LocalDate getIncidentDate() {
			return incidentDate;
		}
		public void setIncidentDate(LocalDate date) {
			this.incidentDate = date;
		}
		public String getDescription() {
			return description;
		}
		public void setDescription(String description) {
			this.description = description;
		}
		public String getClaimStatus() {
			return claimStatus;
		}
		public void setClaimStatus(String claimStatus) {
			this.claimStatus = claimStatus;
		}

		
	    
	    

}