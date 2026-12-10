package vn.iotstar.shop_springboot_4_1_1.controller;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    @GetMapping("/")
    public String home() { return "home"; }

    @GetMapping("/dashboard")
    public String dashboard(Authentication auth, Model model) {
        if (auth != null) model.addAttribute("username", auth.getName());
        return "dashboard";
    }
}
