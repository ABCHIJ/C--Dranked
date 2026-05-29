"use client";

import { useState } from "react";

export default function Gallery({ items }) {
  const [active, setActive] = useState(null);

  return (
    <section id="gallery" className="mx-auto max-w-6xl px-4 py-16 sm:px-6">
      <h2 className="heading-underline font-serif text-2xl font-bold text-brand-ink sm:text-3xl">
        Photo Gallery
      </h2>

      {(!items || items.length === 0) ? (
        <p className="mt-8 rounded-xl bg-white p-8 text-center text-brand-ink/60 shadow-card">
          No photos have been added yet.
        </p>
      ) : (
        <div className="mt-8 grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-4">
          {items.map((img) => (
            <button
              key={img.id}
              onClick={() => setActive(img)}
              className="group relative aspect-square overflow-hidden rounded-xl bg-brand-cream shadow-card"
            >
              <img
                src={img.url}
                alt={img.caption || "Gallery photo"}
                loading="lazy"
                className="h-full w-full object-cover transition duration-300 group-hover:scale-105"
              />
              {img.caption && (
                <span className="absolute inset-x-0 bottom-0 truncate bg-gradient-to-t from-black/70 to-transparent px-3 py-2 text-left text-xs text-white">
                  {img.caption}
                </span>
              )}
            </button>
          ))}
        </div>
      )}

      {active && (
        <div
          className="fixed inset-0 z-[60] flex items-center justify-center bg-black/80 p-4"
          onClick={() => setActive(null)}
        >
          <div className="max-h-full max-w-3xl" onClick={(e) => e.stopPropagation()}>
            <img
              src={active.url}
              alt={active.caption || "Gallery photo"}
              className="max-h-[80vh] w-auto rounded-lg"
            />
            {active.caption && (
              <p className="mt-3 text-center text-sm text-white/90">{active.caption}</p>
            )}
          </div>
          <button
            aria-label="Close"
            onClick={() => setActive(null)}
            className="absolute right-5 top-5 rounded-full bg-white/10 p-2 text-white hover:bg-white/20"
          >
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
              <path d="M6 6l12 12M18 6L6 18" strokeLinecap="round" />
            </svg>
          </button>
        </div>
      )}
    </section>
  );
}
