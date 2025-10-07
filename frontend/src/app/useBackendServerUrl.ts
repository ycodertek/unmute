import { useEffect, useState } from "react";

export const useBackendServerUrl = () => {
  const [backendServerUrl, setBackendServerUrl] = useState<string | null>(null);

  // Get the backend server URL. This is a bit involved to support different deployment methods.
  useEffect(() => {
    if (typeof window !== "undefined") {
      // Check if backend URL is explicitly configured via environment variable
      const configuredBackendUrl = process.env.NEXT_PUBLIC_BACKEND_URL?.trim();
      
      if (configuredBackendUrl) {
        // Use the configured URL as-is - it should be the complete base URL
        // Users should provide the full base URL (e.g., http://localhost:8000 or http://backend:8000)
        const url = configuredBackendUrl.endsWith('/') ? configuredBackendUrl.slice(0, -1) : configuredBackendUrl;
        setBackendServerUrl(url);
        return;
      }

      // Fall back to current logic for backward compatibility
      const isInDocker = ["true", "1"].includes(process.env.NEXT_PUBLIC_IN_DOCKER?.toLowerCase() || "");

      const prefix = isInDocker ? "/api" : "";

      const backendUrl = new URL("", window.location.href);
      if (!isInDocker) {
        backendUrl.port = "8000";
      }
      backendUrl.pathname = prefix;
      backendUrl.search = ""; // strip any query parameters
      setBackendServerUrl(backendUrl.toString().replace(/\/$/, "")); // remove trailing slash
    }
  }, []);

  return backendServerUrl;
};
