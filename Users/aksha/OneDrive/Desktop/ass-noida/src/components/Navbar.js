"use client";

import { useState, useEffect } from "react";
import { ORG } from "@/lib/org";

const links = [
  { href: "#home", label: "Home" },
  { href: "#announcements", label: "Announcements" },
  { href: "#committee", label: "Committee" },
  { href: "#gallery", label: "Gallery" },
  { href: "#contact", label: "Contact" },
];

export default function Navbar() {
  const [open, setOpen] = useState(false);
  const [scrolled, setScrolled] = useState(false);

  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 8);
    onScroll();
    window.addEventListener("scroll", onScroll);
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  return (
    <header className="sticky top-0 z-50">
      <div className="brand-rule" />
      <nav
        className={`transition-all duration-300 ${
          scrolled
            ? "bg-brand-paper/95 backdrop-blur shadow-card"
            : "bg-brand-paper"
        }`}
      >
        <div className="mx-auto flex max-w-6xl items-center justify-between px-4 py-3 sm:px-6">
          <a href="#home" className="flex items-center gap-3">
            <img
              src="/logo.png"
              alt="Asam Sahitya Sabha logo"
              className="h-11 w-11 object-contain sm:h-12 sm:w-12"
            />
            <span className="leading-tight">
              <span className="block font-serif text-sm font-bold text-brand-red sm:text-base">
                Asam Sahitya Sabha
              </span>
              <span className="block text-[11px] font-medium tracking-wide text-brand-charcoal sm:text-xs">
                Noida Branch
              </span>
            </span>
          </a>

          <div className="hidden items-center gap-1 md:flex">
            {links.map((l) => (
              <a
                key={l.href}
                href={l.href}
                className="rounded-md px-3 py-2 text-sm font-medium text-brand-ink/80 transition hover:bg-brand-cream hover:text-brand-red"
              >
                {l.label}
              </a>
            ))}
            <a
              href="/admin"
              className="ml-2 rounded-md bg-brand-red px-4 py-2 text-sm font-semibold text-white transition hover:bg-brand-deep"
            >
              Admin
            </a>
          </div>

          <button
            aria-label="Toggle menu"
            onClick={() => setOpen((v) => !v)}
            className="inline-flex items-center justify-center rounded-md p-2 text-brand-ink md:hidden"
          >
            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
              {open ? (
                <path d="M6 6l12 12M18 6L6 18" strokeLinecap="round" />
              ) : (
                <path d="M4 7h16M4 12h16M4 17h16" strokeLinecap="round" />
              )}
            </svg>
          </button>
        </div>

        {open && (
          <div className="border-t border-brand-cream md:hidden">
            <div className="space-y-1 px-4 py-3">
              {links.map((l) => (
                <a
                  key={l.href}
                  href={l.href}
                  onClick={() => setOpen(false)}
                  className="block rounded-md px-3 py-2 text-base font-medium text-brand-ink/80 hover:bg-brand-cream hover:text-brand-red"
                >
                  {l.label}
                </a>
              ))}
              <a
                href="/admin"
                onClick={() => setOpen(false)}
                className="mt-2 block rounded-md bg-brand-red px-3 py-2 text-center text-base font-semibold text-white"
              >
                Admin Panel
              </a>
            </div>
          </div>
        )}
      </nav>
    </header>
  );
}
