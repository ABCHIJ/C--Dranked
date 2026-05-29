import { ORG } from "@/lib/org";

export default function Footer() {
  return (
    <footer id="contact" className="bg-brand-ink text-white">
      <div className="brand-rule" />
      <div className="mx-auto grid max-w-6xl gap-10 px-4 py-14 sm:px-6 md:grid-cols-3">
        <div>
          <div className="flex items-center gap-3">
            <img src="/logo.png" alt="Logo" className="h-12 w-12 object-contain" />
            <div>
              <p className="font-serif font-bold text-brand-gold">Asam Sahitya Sabha</p>
              <p className="text-xs text-white/70">Noida Branch</p>
            </div>
          </div>
          <p className="mt-4 text-sm text-white/70">
            Promoting Assamese language, literature, and culture in Noida and the
            National Capital Region.
          </p>
        </div>

        <div>
          <h4 className="font-serif text-sm font-bold uppercase tracking-wide text-brand-gold">
            Contact
          </h4>
          <ul className="mt-4 space-y-2 text-sm text-white/80">
            <li>
              <a href={`mailto:${ORG.email}`} className="hover:text-brand-gold">
                {ORG.email}
              </a>
            </li>
            {ORG.phones.map((p) => (
              <li key={p}>
                <a href={`tel:+91${p}`} className="hover:text-brand-gold">
                  +91 {p}
                </a>
              </li>
            ))}
            <li className="pt-2 text-white/60">{ORG.address}</li>
          </ul>
        </div>

        <div>
          <h4 className="font-serif text-sm font-bold uppercase tracking-wide text-brand-gold">
            Registration
          </h4>
          <ul className="mt-4 space-y-2 text-sm text-white/70">
            <li>{ORG.registration}</li>
            <li>{ORG.branchRegistration}</li>
          </ul>
        </div>
      </div>

      <div className="border-t border-white/10">
        <div className="mx-auto flex max-w-6xl flex-col items-center justify-between gap-2 px-4 py-5 text-xs text-white/50 sm:flex-row sm:px-6">
          <p>© {new Date().getFullYear()} Asam Sahitya Sabha, Noida Branch. All rights reserved.</p>
          <a href="/admin" className="hover:text-brand-gold">Admin Login</a>
        </div>
      </div>
    </footer>
  );
}
