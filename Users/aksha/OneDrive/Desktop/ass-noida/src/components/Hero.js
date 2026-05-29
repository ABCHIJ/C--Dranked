import { ORG } from "@/lib/org";

export default function Hero() {
  return (
    <section
      id="home"
      className="relative overflow-hidden bg-brand-ink text-white"
    >
      {/* subtle decorative pattern */}
      <div className="pointer-events-none absolute inset-0 opacity-[0.06]"
        style={{
          backgroundImage:
            "radial-gradient(circle at 20% 20%, #fff 1px, transparent 1px), radial-gradient(circle at 80% 60%, #fff 1px, transparent 1px)",
          backgroundSize: "44px 44px, 60px 60px",
        }}
      />
      <div className="absolute inset-x-0 top-0 brand-rule" />
      <div className="relative mx-auto max-w-5xl px-4 py-16 text-center sm:px-6 sm:py-24">
        <div className="animate-fadeup">
          <img
            src="/logo.png"
            alt="Asam Sahitya Sabha logo"
            className="mx-auto mb-6 h-24 w-24 object-contain drop-shadow-lg sm:h-28 sm:w-28"
          />
          <p className="font-serif text-2xl font-bold text-brand-gold sm:text-3xl">
            {ORG.nameAssamese}
          </p>
          <h1 className="mt-2 font-serif text-3xl font-extrabold tracking-tight sm:text-5xl">
            {ORG.nameEnglish}
          </h1>
          <div className="mx-auto mt-5 max-w-2xl space-y-1 text-sm text-white/75 sm:text-base">
            <p>{ORG.registration}</p>
            <p>{ORG.branchRegistration}</p>
            <p className="pt-1">{ORG.address}</p>
          </div>
          <div className="mt-8 flex flex-wrap items-center justify-center gap-3">
            <a
              href="#announcements"
              className="rounded-full bg-brand-red px-6 py-3 text-sm font-semibold shadow-soft transition hover:bg-brand-deep"
            >
              View Announcements
            </a>
            <a
              href="#committee"
              className="rounded-full border border-white/30 px-6 py-3 text-sm font-semibold text-white transition hover:bg-white/10"
            >
              Our Committee
            </a>
          </div>
        </div>
      </div>
    </section>
  );
}
