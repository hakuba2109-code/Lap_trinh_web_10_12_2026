package vn.iotstar.shop_springboot_4_1_1.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.iotstar.shop_springboot_4_1_1.entity.User;

import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByUsername(String username);
}
