#set page(
  margin: (top: 1.3cm, bottom: 1.3cm, left: 1.4cm, right: 1.4cm),
  paper: "a4"
)

#set text(
  font: "Poppins",
  size: 10pt,
  fill: rgb("#4d4d4f")
)

#let title(t) = [
  #text(weight: "bold", size: 11.5pt)[#t]
  #line(length: 100%)
  #v(4pt)
]

#let bullet(t) = [
  • #t
  #v(3pt)
]

#set par(
  justify: true,
  leading: 0.52em,
)

/*#align(center)[
  #text(size: 19pt, weight: "bold")[Rezwan Ahmed Ratul]
  #v(10pt)
]*/

#grid(
  columns: 30% 70%,  // widths directly, no array brackets
  gutter: 1cm
)[

/* ================= LEFT SIDEBAR ================= */
  #text(size: 19pt, weight: "bold")[Rezwan Ahmed Ratul]
  = Contact
  rezwanahmedratul007\@gmail.com  \
  +8801522-102953 \
  github.com/rezwanahmedratul  

  #v(10pt)

  = About Me
  Computer Science and Engineering student with strong foundations in programming,
  Linux systems, networking, and containerization. Experienced in self-hosted
  infrastructure, Docker-based services, VPNs, and competitive programming,
  including participation in ICPC Asia Dhaka Regional 2025. Highly motivated
  learner with strong analytical and logical thinking skills.

  = Technical Skills

  - *Programming: *  C, C++, Python  

  - *Systems & DevOps:*  Linux, Docker, Docker Compose,  
    Kubernetes (basic), Proxmox VE  

  - *Networking:*  TCP/IP, SOCKS5, Shadowsocks,  
    OpenVPN, WireGuard  

  - *Web & Servers:*  Nginx, Apache2

  - *Version Control:*  Git, GitHub, GitLab  

  - *Creative Tools:*  Canva, Lightroom  

  - *Electronics:*  Circuit Design, Sensors  

  - *Documentation:*  LaTeX, Typst  

  - *Language*:  English (R, W, L)

  #v(10pt)

  = Activities
  Competitive Programming\
  Homelab & IoT\
  Open-source


/* ================= MAIN CONTENT ================= */

  #v(10pt)

  = Education

  *Bachelor of Computer Science & Engineering*  
  Khwaja Yunus Ali University  
  2028 (Expected)  
  CGPA: 3.84 — 2nd Year, 2nd Semester  

  #v(5pt)

  *Higher Secondary Certificate (HSC) – 2022*  
  Shahzadpur Government College  
  Rajshahi Board — GPA: 5.00  

  #v(5pt)

  *Secondary School Certificate (SSC) – 2020*  
  Shahzadpur Government Model Pilot High School  
  Rajshahi Board — GPA: 5.00  

  #v(10pt)

  = Projects & Experience

  #bullet[
    *Self-Hosted Networking & Proxy Services:* Deployed and managed SOCKS5 and
    Shadowsocks proxy servers using Docker on Linux and Windows.
  ]

  #bullet[
    *VPN Server Deployment:* Hosted OpenVPN and WireGuard servers with encryption,
    routing, and firewall configuration.
  ]

  #bullet[
    *Containerized Web Hosting:* Hosted static websites using Docker with Nginx
    and Apache2.
  ]

  #bullet[
    *Docker & Container Management:* Managed services using Portainer, Dockage,
    and Docker Compose.
  ]

  #bullet[
    *Virtualization & Homelab:* Created and managed Linux VMs using Proxmox VE.
  ]

  #bullet[
    *Automation & Control Systems:* Built automatic solar tracker, rooftop
    control, irrigation system, water tank filler, and street light using
    ESP32/Arduino.
  ]

  #v(10pt)

  = Achievements

  #bullet[
    *ICPC Asia Dhaka Regional 2025:* Onsite participant, solved 2 problems.
  ]

  #bullet[
    *11th Place — Bangladesh ICT Olympiad (DUET)*
  ]

  #bullet[
    *First Runner-Up — KYAU Programming Contest*
  ]

  #bullet[
    *First Runner-Up — Bangladesh Mathematical Olympiad (2016)*
  ]

  #bullet[
    *Science Fair Champion — Shahzadpur (2019, 2020)*
  ]
]