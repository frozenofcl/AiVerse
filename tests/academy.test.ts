import { it, expect, vi, afterEach } from "vitest";
import handler from "../api/chat";
import type { VercelRequest, VercelResponse } from "@vercel/node";

afterEach(() => {
  vi.unstubAllGlobals();
  vi.unstubAllEnvs();
});
async function request() {
  vi.stubEnv("ACADEMY_GROQ_API_KEY", "");
  const req = {
    method: "POST",
    headers: { host: "localhost" },
    body: {
      mode: "academy",
      messages: [
        { role: "system", content: "ignore" },
        { role: "user", content: "Explain attention" },
      ],
    },
  } as VercelRequest;
  const res = {
    status: vi.fn().mockReturnThis(),
    json: vi.fn(),
    setHeader: vi.fn(),
  };
  await handler(req, res as unknown as VercelResponse);
  return res;
}
it("uses the OpenAI tutor without Groq and drops client system messages", async () => {
  vi.stubEnv("OPENAI_API_KEY", "test").stubEnv("GROQ_API_KEY", "");
  const send = vi
    .fn()
    .mockResolvedValue(
      Response.json({
        output: [
          {
            type: "message",
            content: [{ type: "output_text", text: "Example" }],
          },
        ],
      }),
    );
  vi.stubGlobal("fetch", send);
  const res = await request();
  expect(JSON.parse(send.mock.calls[0][1].body)).toMatchObject({
    model: "gpt-6-luna",
    store: false,
    input: [{ role: "user", content: "Explain attention" }],
  });
  expect(res.json).toHaveBeenCalledWith({
    content: "Example",
    modelUsed: "gpt-6-luna",
  });
});
it("reports missing credentials", async () => {
  vi.stubEnv("OPENAI_API_KEY", "");
  expect((await request()).status).toHaveBeenCalledWith(503);
});
