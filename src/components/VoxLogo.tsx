import { useId } from "react";

interface VoxLogoProps {
  size?: number | string;
  className?: string;
  variant?: "gradient" | "current";
}

export function VoxLogo({ size = 24, className, variant = "gradient" }: VoxLogoProps) {
  const id = useId().replace(/:/g, "");
  return (
    <svg width={size} height={size} viewBox="0 0 48 48" className={className} aria-hidden="true">
      <defs>
        <linearGradient id={id} x1="0" y1="0" x2="0.85" y2="1">
          <stop stopColor="#28c8ee" />
          <stop offset=".46" stopColor="#5261fa" />
          <stop offset="1" stopColor="#812ee9" />
        </linearGradient>
      </defs>
      {/* A speech balloon with a V-shaped chin and two transparent eyes. */}
      <path fillRule="evenodd" fill={variant === "current" ? "currentColor" : `url(#${id})`}
        d="M2 20C2 9 10 3 24 3s22 6 22 17c0 9-6 16-15 18l-5 6q-2 2-4 0l-5-6C8 36 2 29 2 20Z
           M14 18a3 3 0 0 1 6 0v6a3 3 0 0 1-6 0Z
           M28 18a3 3 0 0 1 6 0v6a3 3 0 0 1-6 0Z" />
    </svg>
  );
}

export function VoxLauncherLabel() {
  return <><VoxLogo size={30} /><span className="text-sm font-semibold tracking-tight">Ask Vox</span></>;
}
