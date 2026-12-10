# Lap Trinh Web - Spring Boot 4 + Spring Security 7 (Custom Login)

Project bai tap ngay **10/12/2026**: implements login/logout/register bang **Spring Security 7** voi **Spring Boot 4.2.0**, **PostgreSQL** va **Thymeleaf** (theo cac file huong dan trong `web/`).

## Cong nghe
- Java 25, Spring Boot `4.2.0`, Spring Security `7.x`
- PostgreSQL: database `LapTrinhWeb_Ngay_10_12_2026`
- JPA/Hibernate (`ddl-auto=update`), Thymeleaf, BCrypt password encoder

## Database config (`application.properties`)
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/LapTrinhWeb_Ngay_10_12_2026
spring.datasource.username=postgres
spring.datasource.password=Trieuphupro2006@
spring.datasource.driver-class-name=org.postgresql.Driver
spring.jpa.hibernate.ddl-auto=update
```
> **Luu y:** password DB dang ghi truc tiep theo yeu cau. Khi nop bai/dua len GitHub cong khai, nen doi sang bien moi truong va khong commit mat khau that.

## Tai khoan mac dinh
Tu dong tao khi khoi dong neu chua co (`DataInitializer`):

| Username | Password   | Role       |
|----------|------------|------------|
| `admin`  | `123456`   | `ROLE_USER`|

## Chuc nang
- `GET /login` - trang dang nhap custom + thong bao loi/logout
- `POST /login` - Spring Security xu ly (form login)
- `GET/POST /register` - dang ky tai khoan moi, ma hoa BCrypt, kiem tra trung username
- `GET /` - trang chu (xem duoc khi chua dang nhap, hien ten user khi da login)
- `GET /dashboard` - chi vao duoc khi da dang nhap
- `POST /logout` - dang xuat, chuyen ve `/login?logout`

## Cau truc code
```
src/main/java/vn/iotstar/shop_springboot_4_1_1/
+- controller/AuthController.java        /login, /register
+- controller/DashboardController.java   / , /dashboard
+- service/CustomUserDetailsService.java load user tu DB
+- repository/UserRepository.java
+- entity/User.java                      bang users
+- config/SecurityConfig.java            bean-based SecurityFilterChain
+- config/DataInitializer.java           seed admin/123456
src/main/resources/templates/ login.html register.html home.html dashboard.html
```

## Chay project
1. Mo PostgreSQL, tao database `LapTrinhWeb_Ngay_10_12_2026`.
2. `cd shop-springboot_4_1_1 && mvn spring-boot:run`
3. Mo http://localhost:8080 -> dang nhap `admin` / `123456` (hoac Register tai khoan moi).

## Build kiem tra
```bash
mvn compile -DskipTests
```

---
Tong hop tu cac huong dan: `HUONG DAN CHUC NANG LOGIN BANG SPRING SECURITY 7.pdf`, `HUONG DAN CUSTOM LOGIN VOI SPRING BOOT 4.pdf`, `HUONG DAN SPRING BOOT-SECURITY7-MASTRUCT.pdf`. Ma hoa password BCrypt, custom login page, load user tu PostgreSQL thong qua `UserDetailsService`.
