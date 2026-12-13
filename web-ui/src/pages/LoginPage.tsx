import { useState, type FormEvent } from "react";
import { Navigate, useNavigate } from "react-router-dom";
import { useAuth } from "../auth";
import { Logo } from "../components/icons";
import { ErrorBanner } from "../components/ui";

const DEMO = [
  ["dev@testpilot.local", "Developer"],
  ["qa@testpilot.local", "QA Assistant"],
  ["lead@testpilot.local", "Team Lead"],
];

export function LoginPage() {
  const { user, login } = useAuth();
  const nav = useNavigate();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<unknown>(null);
  const [busy, setBusy] = useState(false);

  if (user) return <Navigate to="/projects" replace />;

  async function submit(e: FormEvent) {
    e.preventDefault();
    setBusy(true);
    setError(null);
    try {
      await login(email, password);
      nav("/projects");
    } catch (err) {
      setError(err);
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="login">
      <section className="login-hero">
        <div className="brand">
          <span className="brand-mark"><Logo size={18} /></span>
          <span className="brand-name">TestPilot <span>AI</span></span>
        </div>
        <div>
          <h1 className="hero-title">Every test flies the same route.</h1>
          {/* The product's workflow drawn as a course line on a chart: three waypoints, in order. */}
          <svg className="route" viewBox="0 0 560 230" role="img" aria-label="Suggest, then approve, then run in the sandbox">
            <circle className="ring" cx="470" cy="70" r="58" />
            <circle className="ring" cx="470" cy="70" r="96" />
            <path className="ghost-leg" d="M10 200 L70 168" />
            <path className="leg" d="M70 168 L250 120 L470 70" />
            <g>
              <circle className="wp" cx="70" cy="168" r="9" />
              <text className="wp-label" x="52" y="208">Suggest</text>
              <text className="wp-note" x="52" y="226">AI drafts pytest cases</text>
            </g>
            <g>
              <circle className="wp" cx="250" cy="120" r="9" />
              <text className="wp-label" x="232" y="160">Approve</text>
              <text className="wp-note" x="232" y="178">a person signs off</text>
            </g>
            <g>
              <circle className="wp" cx="470" cy="70" r="9" />
              <text className="wp-label" x="440" y="28">Run</text>
              <text className="wp-note" x="440" y="46">sandbox decides</text>
            </g>
          </svg>
        </div>
        <p className="hero-foot">The AI suggests. People approve. Pass or fail comes from pytest in a locked-down sandbox, never from the AI.</p>
      </section>

      <div className="login-side">
        <form className="login-card" onSubmit={submit}>
          <div>
            <h2>Sign in</h2>
            <p className="muted" style={{ margin: ".3rem 0 0" }}>Use your team account, or pick a demo role below.</p>
          </div>
          <ErrorBanner error={error} />
          <label className="field">
            E-mail
            <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required autoFocus placeholder="you@team.dev" />
          </label>
          <label className="field">
            Password
            <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} required placeholder="••••••••" />
          </label>
          <button type="submit" className="primary" disabled={busy} style={{ padding: ".75rem" }}>
            {busy ? "Signing in…" : "Sign in"}
          </button>
          <div>
            <div className="small faint" style={{ marginBottom: ".45rem" }}>Demo roles</div>
            <div className="demo-chips">
              {DEMO.map(([mail, label]) => (
                <button
                  type="button"
                  className="demo-chip"
                  key={mail}
                  aria-pressed={email === mail}
                  onClick={() => setEmail(mail)}
                >
                  {label}
                </button>
              ))}
            </div>
          </div>
        </form>
      </div>
    </div>
  );
}
