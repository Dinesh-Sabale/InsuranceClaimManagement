package springwebProject.inssuranceClaim.Controllers;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import springwebProject.inssuranceClaim.DaoLayer.ClaimDaoImpl;
import springwebProject.inssuranceClaim.model.InsuranceClaim;


@Controller
public class ClaimController
{
    @Autowired
    private ClaimDaoImpl claim;
    
    @RequestMapping("/home")
    public String home()
    {
        return "home";
    }

    @RequestMapping("/register")
    public String register()
    {
        return "ClaimRegister";
    }

    
    @RequestMapping("/save")
    public String save(@ModelAttribute InsuranceClaim i, Model m)
    {
        if(i.getPolicyNumber().isEmpty())
        {
            m.addAttribute("error", "Policy Number is required");
        }
        else if(i.getCustomerName().isEmpty())
        {
            m.addAttribute("error", "Customer Name is required");
        }
        else if(i.getClaimType().isEmpty())
        {
            m.addAttribute("error", "Select Claim Type");
        }
        else if(i.getClaimAmount() == null ||
                i.getClaimAmount().doubleValue() <=1)
        {
            m.addAttribute("error", "Enter valid Claim Amount");
        }
        else if(i.getIncidentDate() == null)
        {
            m.addAttribute("error", "Incident Date is required");
        }
        else if(i.getIncidentDate().isAfter(java.time.LocalDate.now()))
        {
            m.addAttribute("error", "Future Date is not allowed");
        }
        else if(i.getDescription().isEmpty())
        {
            m.addAttribute("error", "Description is required");
        }
        else
        {
            claim.save(i);
            m.addAttribute("msg", "Claim Registered Successfully");
        }

        return "ClaimRegister";
    }
    @RequestMapping("/display")
    public String display(Model m)
    {
        List<InsuranceClaim> l1 = claim.findAll();

        m.addAttribute("temp", l1);

        return "display";
    }
    @RequestMapping("/edit/{claimId}")
       public String edit(@PathVariable ("claimId")int P,Model m)
    	{
    		InsuranceClaim c=claim.findById(P);
    		m.addAttribute("temp", c);
    		return "editData";
    	}
    
    @RequestMapping("/update")
    public String update(@ModelAttribute InsuranceClaim c)
 	{
 		claim.update(c);
 		
 		return "redirect:/display";
 	}
    @RequestMapping("/delete/{claimId}")
    
    public String delete(@PathVariable ("claimId") int p,Model m)
 	{
    	
 		int c=claim.deleteById(p);
 		m.addAttribute("temp",c);
 		return "redirect:/display";
 	}
    
    @RequestMapping("/checkDetails")
    public String credential(@ModelAttribute InsuranceClaim sk, Model m)
    {
        InsuranceClaim c = claim.fetchSingle(sk.getPolicyNumber());

        if(c == null)
        {
            m.addAttribute("msg", "Record Not Found!");
        }
        else
        {
            m.addAttribute("temp", c);
        }

        return "checkDetails";
    }
    
    @RequestMapping("/search")
    public String search(@RequestParam("keyword") String keyword, Model m)
    {
        List<InsuranceClaim> l1 = claim.search(keyword);

        m.addAttribute("temp", l1);
        m.addAttribute("keyword", keyword);

        return "display";
    }
    
}