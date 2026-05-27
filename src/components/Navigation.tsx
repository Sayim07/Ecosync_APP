"use client";

import React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";

export default function Navigation() {
  const pathname = usePathname();

  const navItems = [
    { name: "Dashboard", href: "/", icon: "dashboard" },
    { name: "Usage", href: "/usage", icon: "bar_chart" },
    { name: "Automations", href: "/automations", icon: "settings_input_component" },
    { name: "Settings", href: "#", icon: "settings" },
  ];

  return (
    <nav className="fixed bottom-0 left-0 right-0 z-50 bg-surface/90 backdrop-blur-xl px-6 py-3 border-t border-outline-variant/10">
      <div className="max-w-md mx-auto flex items-center justify-between">
        {navItems.map((item) => {
          const isActive = pathname === item.href;
          return (
            <Link
              key={item.name}
              href={item.href}
              className={`flex flex-col items-center gap-1 transition-all ${
                isActive
                  ? "text-primary font-bold scale-105"
                  : "text-outline hover:text-on-surface opacity-75 hover:opacity-100"
              }`}
            >
              <span
                className="material-symbols-outlined"
                style={{
                  fontVariationSettings: isActive ? "'FILL' 1" : "'FILL' 0",
                }}
              >
                {item.icon}
              </span>
              <span className="text-[10px] uppercase tracking-wider font-label">
                {item.name}
              </span>
              {isActive && (
                <div className="w-1.5 h-1.5 rounded-full bg-primary -mt-0.5 animate-pulse"></div>
              )}
            </Link>
          );
        })}
      </div>
    </nav>
  );
}
