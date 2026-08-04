/* ======================================
   BOYNESIA CLOUD
   Premium Theme Script
====================================== */

document.addEventListener("DOMContentLoaded", () => {

    console.log("%c☁️ BOYNESIA CLOUD",
        "font-size:18px;color:#3B82F6;font-weight:bold;");

    // Efek hover untuk card
    document.querySelectorAll(".card").forEach(card => {

        card.style.transition = "0.25s";

        card.addEventListener("mouseenter", () => {
            card.style.transform = "translateY(-5px)";
            card.style.boxShadow = "0 0 25px rgba(59,130,246,.35)";
        });

        card.addEventListener("mouseleave", () => {
            card.style.transform = "translateY(0)";
            card.style.boxShadow = "";
        });

    });

    // Efek tombol
    document.querySelectorAll(".btn-primary").forEach(btn => {

        btn.addEventListener("mouseenter", () => {
            btn.style.transform = "scale(1.03)";
        });

        btn.addEventListener("mouseleave", () => {
            btn.style.transform = "scale(1)";
        });

    });

});
