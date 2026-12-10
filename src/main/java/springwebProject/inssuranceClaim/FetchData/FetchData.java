package springwebProject.inssuranceClaim.FetchData;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import springwebProject.inssuranceClaim.model.InsuranceClaim;

public class FetchData implements RowMapper<InsuranceClaim>{

	@Override
	public InsuranceClaim mapRow(ResultSet rs, int rowNum) throws SQLException 
	{
		InsuranceClaim c=new InsuranceClaim();
		c.setClaimId(rs.getInt(1));
		c.setPolicyNumber(rs.getString(2));
		c.setCustomerName(rs.getString(3));
		c.setClaimType(rs.getString(4));
		c.setClaimAmount(rs.getBigDecimal(5));
		c.setIncidentDate(rs.getDate(6).toLocalDate());
		c.setDescription(rs.getString(7));
		c.setClaimStatus(rs.getString(8));
		return c;
	}

}
