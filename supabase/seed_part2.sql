-- =============================================================================
-- AiVerse: Full Catalog Part 2 of 2 (523 entries)
-- Run this script in Supabase Dashboard -> SQL Editor
-- =============================================================================

-- 1. Ensure platform administrator authorization includes both platform owner emails
CREATE OR REPLACE FUNCTION private.is_admin()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY INVOKER
SET search_path = ''
AS $$
  SELECT COALESCE(
    lower(coalesce(auth.jwt() ->> 'email', '')) IN ('frozennheart47@gmail.com', 'sabareeshgm47@gmail.com')
    OR auth.jwt() ->> 'sub' = '20f48b0a-737d-4b78-9098-847a8ba450e8'
    OR auth.jwt() -> 'app_metadata' ->> 'role' = 'admin',
    false
  );
$$;

GRANT EXECUTE ON FUNCTION private.is_admin() TO anon, authenticated;

-- 2. Upsert 523 entries into public.entries

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Granite 4.0 Micro', 'IBM', 'Model', 'NLP', 'Open Weights', 2026, '128k Context · Open Model', 'Frontier NLP model by IBM benchmarked on Artificial Analysis and a verified 128k Context window.', 'Open-weights frontier neural architecture developed by IBM, featuring native 128k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/granite-4-0-micro', 'Context Window: 128k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/granite-4-0-micro', '[{"url":"https://artificialanalysis.ai/models/granite-4-0-micro","text":"Granite 4.0 Micro on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/granite-4-0-micro/providers","text":"Granite 4.0 Micro Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nex-N2.6', 'Nex AGI', 'Model', 'AI Coding', 'Proprietary', 2026, '262k Context · Available via API', 'Nex-N2.6 is an agentic model from Nex AGI, built on GLM-5.3-Flash with about 321B parameters. It is suited for computer use, co.', 'Modern foundation model hosted on OpenRouter with native 262k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "nex-agi/nex-n2.6",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/nex-agi/nex-n2.6', '[{"url":"https://openrouter.ai/nex-agi/nex-n2.6","text":"Nex AGI: Nex-N2.6 on OpenRouter"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('North Mini Code', 'Cohere', 'Model', 'AI Coding', 'Open Weights', 2026, '256k Context · Open Model', 'Frontier AI Coding model by Cohere benchmarked on Artificial Analysis with an Intelligence Index of 3.4 and a verified 256k Context window.', 'Open-weights frontier neural architecture developed by Cohere, featuring native 256k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/north-mini-code', 'Context Window: 256k Context, Intelligence Index: 3.4, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/north-mini-code', '[{"url":"https://artificialanalysis.ai/models/north-mini-code","text":"North Mini Code on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/north-mini-code/providers","text":"North Mini Code Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('K-EXAONE 2.0', 'LG AI Research', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Model', 'Frontier Research model by LG AI Research benchmarked on Artificial Analysis with an Intelligence Index of 7.6 and a verified 262k Context window.', 'Open-weights frontier neural architecture developed by LG AI Research, featuring native 262k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/k-exaone-2-0', 'Context Window: 262k Context, Intelligence Index: 7.6, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/k-exaone-2-0', '[{"url":"https://artificialanalysis.ai/models/k-exaone-2-0","text":"K-EXAONE 2.0 on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/k-exaone-2-0/providers","text":"K-EXAONE 2.0 Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('gpt-oss-20b', 'OpenAI', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Model', 'Frontier Research model by OpenAI benchmarked on Artificial Analysis and a verified 131k Context window.', 'Open-weights frontier neural architecture developed by OpenAI, featuring native 131k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/gpt-oss-20b', 'Context Window: 131k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/gpt-oss-20b', '[{"url":"https://artificialanalysis.ai/models/gpt-oss-20b","text":"gpt-oss-20b on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/gpt-oss-20b/providers","text":"gpt-oss-20b Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('StepAudio-3-Music', 'StepFun', 'Platform', 'Audio', 'Community Hosted', 2026, 'GRADIO Platform', 'Generative music and vocal synthesis model by StepFun creating controllable multi-track audio compositions.', 'GRADIO cloud runtime container with interactive browser interface.', 'Launch and explore the platform directly in your browser: https://huggingface.co/spaces/stepfun-ai/StepAudio-3-Music', 'Trending Score: 20, Community Likes: 304', 'Cloud container subject to community traffic quotas and queue times.', 'https://huggingface.co/spaces/stepfun-ai/StepAudio-3-Music', '[{"url":"https://huggingface.co/spaces/stepfun-ai/StepAudio-3-Music","text":"stepfun-ai/StepAudio-3-Music on Hugging Face Spaces"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('ERNIE-Light-DT-1.0', 'Baidu', 'Model', 'NLP', 'Proprietary', 2026, '1024k Context · Available via API', 'ERNIE-Light-DT-1.0 is based on open-source GLM models and includes research findings from Baidu Search''s Lightning large model. It features Baidu Sparse Attention (BSA), a unique s.', 'Modern foundation model hosted on OpenRouter with native 1024k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "baidu/ernie-light-dt-1.0-intl",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1024k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/baidu/ernie-light-dt-1.0-intl', '[{"url":"https://openrouter.ai/baidu/ernie-light-dt-1.0-intl","text":"Baidu: ERNIE-Light-DT-1.0 on OpenRouter"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Solar Pro 4', 'Upstage', 'Model', 'Research', 'Proprietary', 2026, '512k Context · Proprietary Model', 'Frontier Research model by Upstage benchmarked on Artificial Analysis with an Intelligence Index of 14.2 and a verified 512k Context window.', 'Proprietary frontier neural architecture developed by Upstage, featuring native 512k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/solar-pro-4', 'Context Window: 512k Context, Intelligence Index: 14.2, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/solar-pro-4', '[{"url":"https://artificialanalysis.ai/models/solar-pro-4","text":"Solar Pro 4 on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/solar-pro-4/providers","text":"Solar Pro 4 Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DepthPro2', 'Apple', 'Model', 'Computer Vision', 'Open Weights', 2026, 'Open Weights', 'Zero-shot metric monocular depth estimation model developed by Apple for sharp, high-resolution geometric depth prediction.', 'apple depth estimation architecture with community-tuned weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("apple/DepthPro2", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("apple/DepthPro2")', 'Trending Score: 165, Likes: 191, Downloads: 0', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/apple/DepthPro2', '[{"url":"https://huggingface.co/apple/DepthPro2","text":"apple/DepthPro2 on Hugging Face"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral Small 4', 'Mistral AI', 'Model', 'NLP', 'Open Weights', 2026, '256k Context · Open Model', 'Frontier NLP model by Mistral benchmarked on Artificial Analysis and a verified 256k Context window.', 'Open-weights frontier neural architecture developed by Mistral, featuring native 256k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/mistral-small-4', 'Context Window: 256k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/mistral-small-4', '[{"url":"https://artificialanalysis.ai/models/mistral-small-4","text":"Mistral Small 4 on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/mistral-small-4/providers","text":"Mistral Small 4 Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiMo-V2.6-Flash', 'Xiaomi (MiMo)', 'Model', 'Research', 'Open Weights', 2026, '1000k Context · Open Model', 'Frontier Research model by Xiaomi benchmarked on Artificial Analysis with an Intelligence Index of 26.7 and a verified 1000k Context window.', 'Open-weights frontier neural architecture developed by Xiaomi, featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/mimo-v2-6-flash', 'Context Window: 1000k Context, Intelligence Index: 26.7, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/mimo-v2-6-flash', '[{"url":"https://artificialanalysis.ai/models/mimo-v2-6-flash","text":"MiMo-V2.6-Flash on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/mimo-v2-6-flash/providers","text":"MiMo-V2.6-Flash Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('enterpriseops-gym-v1.1', 'ServiceNow', 'Platform', 'Multimodal', 'Community Hosted', 2026, 'STATIC Platform', 'Interactive multimodal showcase hosted by ServiceNow on Hugging Face Spaces.', 'STATIC cloud runtime container with interactive browser interface.', 'Launch and explore the platform directly in your browser: https://huggingface.co/spaces/ServiceNow-AI/enterpriseops-gym-v1.1', 'Trending Score: 20, Community Likes: 21', 'Cloud container subject to community traffic quotas and queue times.', 'https://huggingface.co/spaces/ServiceNow-AI/enterpriseops-gym-v1.1', '[{"url":"https://huggingface.co/spaces/ServiceNow-AI/enterpriseops-gym-v1.1","text":"ServiceNow-AI/enterpriseops-gym-v1.1 on Hugging Face Spaces"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Inkling-2-Mini', 'Thinking Machines', 'Model', 'Multimodal', 'Apache-2.0', 2026, 'Open Weights', 'Inkling 2 Mini is an open-weight multimodal looped transformer from Thinking Machines Lab, with 3.4B active parameters out of 26.4B total (MoE). Its middle layers run three times w.', 'thinkingmachines image text to text architecture with community-tuned weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("thinkingmachines/Inkling-2-Mini", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("thinkingmachines/Inkling-2-Mini")', 'Context Window: 1049k Context, Available across global OpenRouter inference nodes.', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/thinkingmachines/Inkling-2-Mini', '[{"url":"https://huggingface.co/thinkingmachines/Inkling-2-Mini","text":"thinkingmachines/Inkling-2-Mini on Hugging Face"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('K2 Horizon 7B', 'Institute of Foundation Models', 'Model', 'Research', 'Open Weights', 2026, '524k Context · Open Model', 'Frontier Research model by Institute of Foundation Models benchmarked on Artificial Analysis with an Intelligence Index of 10.6 and a verified 524k Context window.', 'Open-weights frontier neural architecture developed by Institute of Foundation Models, featuring native 524k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/k2-horizon-7b', 'Context Window: 524k Context, Intelligence Index: 10.6, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/k2-horizon-7b', '[{"url":"https://artificialanalysis.ai/models/k2-horizon-7b","text":"K2 Horizon 7B on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/k2-horizon-7b/providers","text":"K2 Horizon 7B Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Granite 4.2 30B', 'IBM', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Model', 'Frontier Research model by IBM benchmarked on Artificial Analysis with an Intelligence Index of 5.5 and a verified 131k Context window.', 'Open-weights frontier neural architecture developed by IBM, featuring native 131k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/granite-4-2-30b', 'Context Window: 131k Context, Intelligence Index: 5.5, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/granite-4-2-30b', '[{"url":"https://artificialanalysis.ai/models/granite-4-2-30b","text":"Granite 4.2 30B on Artificial Analysis Benchmark"},{"url":"https://artificialanalysis.ai/models/granite-4-2-30b/providers","text":"Granite 4.2 30B Inference Providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V4 Pro 0813', 'DeepSeek AI', 'Model', 'Research', 'Open Weights', 2026, '1.6T (49B active) · 1M Context', 'Large-scale sparse Mixture-of-Experts reasoning model from DeepSeek with 1.6T total parameters, 49B active parameters per token, and a 1M-token context window for complex coding and analytical workflows.', 'Sparse Mixture-of-Experts Transformer (1.6T total, 49B active) supporting native 1M-token context and multi-step reasoning.', 'Explore benchmarks and providers on Artificial Analysis or invoke via OpenRouter (`deepseek/deepseek-v4-pro-0813`).', 'Intelligence Index: 23, Briefcase Elo: 1252, AutomationBench: 57%, Accuracy: 45%, Median Speed: 75 tok/s, 1M Context', 'Massive 1.6T total parameter footprint requires multi-node GPU clusters for self-hosting.', 'https://artificialanalysis.ai/models/deepseek-v4-pro', '[{"text":"DeepSeek V4 Pro 0813 on Artificial Analysis","url":"https://artificialanalysis.ai/models/deepseek-v4-pro"},{"text":"DeepSeek V4 Pro 0813 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v4-pro-0813"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemma 4 E4B', 'Google DeepMind', 'Model', 'NLP', 'Open Weights', 2026, '4B Class · 128k Context', 'Compact edge-ready reasoning model in Google''s Gemma 4 family featuring a 128k context window and efficient on-device inference.', 'Lightweight Transformer with reasoning mode support and 128k-token context window.', 'Explore benchmarks and providers on Artificial Analysis: https://artificialanalysis.ai/models/gemma-4-e4b', 'Intelligence Index: 5, Non-Hallucination: 66%, Context Window: 128k, Benchmarked on Artificial Analysis', 'Compact parameter budget trades off deep domain recall compared to larger frontier models.', 'https://artificialanalysis.ai/models/gemma-4-e4b', '[{"text":"Gemma 4 E4B on Artificial Analysis","url":"https://artificialanalysis.ai/models/gemma-4-e4b"},{"text":"Gemma 4 E4B Providers","url":"https://artificialanalysis.ai/models/gemma-4-e4b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nano Banana 2.1', 'Google DeepMind', 'Model', 'Image Generation', 'Proprietary', 2026, '65k Context · Flash Multimodal', 'Google''s Flash-tier multimodal image generation and editing model succeeding Nano Banana 2 and Nano Banana Pro, engineered for product recontextualization and fast visual synthesis.', 'Native multimodal text+image to text+image Gemini Flash-tier architecture with a 65,536-token context window.', 'Invoke via OpenRouter using model ID `google/gemini-nano-banana-2.1` with text and image inputs.', 'Context Window: 65k tokens, Native image+text generation and editing via OpenRouter', 'Proprietary cloud-only API subject to per-image output pricing and provider quotas.', 'https://openrouter.ai/google/gemini-nano-banana-2.1', '[{"text":"Google Nano Banana 2.1 on OpenRouter","url":"https://openrouter.ai/google/gemini-nano-banana-2.1"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('K2 Horizon 375B A23B', 'Institute of Foundation Models', 'Model', 'Research', 'Open Weights', 2026, '375B (23B active) · 524k Context', 'High-throughput open-weights Mixture-of-Experts reasoning model from the Institute of Foundation Models featuring 375B total parameters, 23B active parameters, and a 524k context window.', 'Sparse Mixture-of-Experts Transformer (375B total, 23B active) supporting 524k-token context and reasoning chains.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/k2-horizon-375b-a23b', 'Intelligence Index: 18, Briefcase Elo: 1290, Non-Hallucination: 71%, Median Speed: 319 tok/s, 524k Context', 'Large 375B weight footprint requires multi-GPU inference infrastructure for local deployment.', 'https://artificialanalysis.ai/models/k2-horizon-375b-a23b', '[{"text":"K2 Horizon 375B A23B on Artificial Analysis","url":"https://artificialanalysis.ai/models/k2-horizon-375b-a23b"},{"text":"K2 Horizon 375B A23B Providers","url":"https://artificialanalysis.ai/models/k2-horizon-375b-a23b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('EXAONE 4.5 33B', 'LG AI Research', 'Model', 'Multimodal', 'Open Weights', 2026, '33B params · 262k Context', 'First open-weight vision-language model developed by LG AI Research, supporting multilingual image-text understanding across English, Korean, Spanish, German, Japanese, and Vietnamese with a 262k context window.', 'EXAONE 4.5 multimodal vision-language Transformer (34.4B parameters) supporting 262k context.', 'from transformers import AutoModelForImageTextToText, AutoProcessor

model = AutoModelForImageTextToText.from_pretrained("LGAI-EXAONE/EXAONE-4.5-33B", device_map="auto")', 'Context Window: 262k, Hugging Face Likes: 194, Downloads: 24,196', 'Governed by custom EXAONE license terms; requires high-VRAM GPUs for BF16 inference.', 'https://huggingface.co/LGAI-EXAONE/EXAONE-4.5-33B', '[{"text":"LGAI-EXAONE/EXAONE-4.5-33B on Hugging Face","url":"https://huggingface.co/LGAI-EXAONE/EXAONE-4.5-33B"},{"text":"EXAONE 4.5 Technical Report (arXiv:2604.08644)","url":"https://arxiv.org/abs/2604.08644"},{"text":"EXAONE 4.5 33B on Artificial Analysis","url":"https://artificialanalysis.ai/models/exaone-4-5-33b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Olmo 3.1 32B Think', 'Allen Institute for AI', 'Model', 'Research', 'Apache-2.0', 2025, '32B params · 66k Context', 'Fully open reasoning model from the Allen Institute for AI (Ai2) trained on Dolma 3 and post-trained on Dolci-Think-RL for long chain-of-thought math and coding problem solving.', '32B dense Transformer trained with DPO and Dolci-Think reinforcement learning supporting 66k-token context.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("allenai/Olmo-3.1-32B-Think", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("allenai/Olmo-3.1-32B-Think")', 'Context Window: 66k, Hugging Face Likes: 124, Downloads: 7,519', 'English-focused training distribution; long reasoning chains increase token generation latency.', 'https://huggingface.co/allenai/Olmo-3.1-32B-Think', '[{"text":"allenai/Olmo-3.1-32B-Think on Hugging Face","url":"https://huggingface.co/allenai/Olmo-3.1-32B-Think"},{"text":"Olmo 3 Technical Report (arXiv:2512.13961)","url":"https://arxiv.org/abs/2512.13961"},{"text":"Olmo 3.1 32B Think on Artificial Analysis","url":"https://artificialanalysis.ai/models/olmo-3-1-32b-think"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('INTELLECT-3', 'Prime Intellect', 'Model', 'Research', 'MIT', 2025, '106B (12B active) · 131k Context', '106B-parameter (12B active) Mixture-of-Experts reasoning model developed by Prime Intellect, post-trained from GLM-4.5-Air-Base via SFT and large-scale reinforcement learning using prime-rl and verifiers.', 'Sparse Mixture-of-Experts Transformer (106B total, 12B active) trained with prime-rl and verifiable RL environments.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("PrimeIntellect/INTELLECT-3", device_map="auto")', 'Context Window: 131k, Hugging Face Likes: 219, MIT-licensed open-weights RL reasoning release', '106B total parameter memory footprint requires multi-GPU serving or quantization.', 'https://huggingface.co/PrimeIntellect/INTELLECT-3', '[{"text":"PrimeIntellect/INTELLECT-3 on Hugging Face","url":"https://huggingface.co/PrimeIntellect/INTELLECT-3"},{"text":"INTELLECT-3 on Artificial Analysis","url":"https://artificialanalysis.ai/models/intellect-3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Molmo2-8B', 'Allen Institute for AI', 'Model', 'Multimodal', 'Apache-2.0', 2025, '8B params · 37k Context', 'Open vision-language model by Allen Institute for AI supporting image, multi-image, and video understanding, pointing, and visual grounding.', 'Multimodal VLM combining Qwen3-8B language backbone with SigLIP-So400m-patch14-384 vision encoder.', 'from transformers import AutoModelForImageTextToText, AutoProcessor

model = AutoModelForImageTextToText.from_pretrained("allenai/Molmo2-8B", device_map="auto")', 'Context Window: 37k, Hugging Face Likes: 202, Downloads: 57,278', 'Trained primarily on English multimodal and video grounding datasets with a 37k context cap.', 'https://huggingface.co/allenai/Molmo2-8B', '[{"text":"allenai/Molmo2-8B on Hugging Face","url":"https://huggingface.co/allenai/Molmo2-8B"},{"text":"Molmo2-8B on Artificial Analysis","url":"https://artificialanalysis.ai/models/molmo2-8b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sarvam 105B', 'Sarvam', 'Model', 'NLP', 'Open Weights', 2026, '105B params · 128k Context', 'Open-weights 105B reasoning language model from Sarvam featuring a 128k context window and high-throughput low-cost inference.', 'Open-weights reasoning Transformer with 128k context window optimized for low-latency token generation.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/sarvam-105b', 'Median Speed: 228 tok/s, TTFT: 14.5s, Context Window: 128k, Input/Output Price: $0.04/$0.17 per 1M tokens', 'High total parameter count requires multi-GPU deployment or hosted API inference.', 'https://artificialanalysis.ai/models/sarvam-105b', '[{"text":"Sarvam 105B on Artificial Analysis","url":"https://artificialanalysis.ai/models/sarvam-105b"},{"text":"Sarvam 105B Inference Providers","url":"https://artificialanalysis.ai/models/sarvam-105b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Moondream 3.1', 'Moondream', 'Model', 'Computer Vision', 'Open Weights', 2026, '9B (2B active) · 32k Context', 'Compact Mixture-of-Experts vision-language model from Moondream with 9B total and 2B active parameters, built for fast visual question answering, captioning, and OCR.', 'Sparse Mixture-of-Experts vision-language architecture (9B total, 2B active) with 32k context window.', 'Invoke via OpenRouter (`moondream/moondream3.1-9b-a2b`) with image and text prompts.', 'Context Window: 32k, 2B active parameters for low-latency visual reasoning', '32k context limit is geared toward single-image and compact multi-image VQA rather than long documents.', 'https://openrouter.ai/moondream/moondream3.1-9b-a2b', '[{"text":"Moondream 3.1 on OpenRouter","url":"https://openrouter.ai/moondream/moondream3.1-9b-a2b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Code', 'Anthropic', 'AI', 'AI Coding', 'Proprietary', 2025, 'Terminal & IDE Coding Agent', 'Anthropic''s agentic coding tool that lives in the terminal and IDE, understands full codebases, executes shell workflows, edits multi-file projects, and manages git operations via natural language.', 'Agentic terminal runtime integrated with Claude frontier models, Model Context Protocol (MCP), hooks, subagents, and tool sandboxes.', 'npm install -g @anthropic-ai/claude-code
claude', '157,500+ GitHub stars on anthropics/claude-code; widely adopted for autonomous multi-file engineering.', 'Requires an Anthropic account or API credentials; proprietary commercial license.', 'https://code.claude.com/docs/en/overview', '[{"text":"Claude Code Documentation","url":"https://code.claude.com/docs/en/overview"},{"text":"anthropics/claude-code on GitHub","url":"https://github.com/anthropics/claude-code"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenAI Codex CLI', 'OpenAI', 'AI', 'AI Coding', 'Apache-2.0', 2025, 'Terminal Coding Agent', 'OpenAI''s open-source lightweight coding agent that runs directly in the terminal to inspect repositories, edit code, execute tests, and automate local development tasks.', 'Sandboxed CLI agent harness written in Rust/TypeScript interfacing with OpenAI reasoning models and OS-level execution sandboxes.', 'npm install -g @openai/codex
codex', '136,800+ GitHub stars and 21,600+ forks on openai/codex.', 'Requires OpenAI API access or ChatGPT plan credentials for cloud model inference.', 'https://github.com/openai/codex', '[{"text":"openai/codex on GitHub","url":"https://github.com/openai/codex"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenCode', 'Anomaly', 'AI', 'AI Coding', 'MIT', 2025, 'Terminal Coding Agent', 'Provider-agnostic open-source terminal coding agent featuring a rich TUI, LSP integration, multi-session workflows, and support for Claude, OpenAI, Gemini, and local models.', 'Client-server terminal coding agent with native Language Server Protocol (LSP) diagnostics, tool execution, and pluggable LLM providers.', 'curl -fsSL https://opencode.ai/install | bash
opencode', '230,100+ GitHub stars and 31,300+ forks on anomalyco/opencode.', 'Requires configuring external API keys or a local model server such as Ollama.', 'https://opencode.ai', '[{"text":"OpenCode Official Site","url":"https://opencode.ai"},{"text":"anomalyco/opencode on GitHub","url":"https://github.com/anomalyco/opencode"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Goose', 'Block', 'AI', 'AI Coding', 'Apache-2.0', 2024, 'CLI & Desktop Agent', 'Open-source extensible AI agent originally built at Block that goes beyond code suggestions to install dependencies, execute commands, edit files, and run tests with any LLM.', 'Extensible agent core with native Model Context Protocol (MCP) extensions, desktop GUI, and CLI runner.', 'curl -fsSL https://github.com/aaif-goose/goose/releases/download/stable/download_cli.sh | bash
goose session', '57,100+ GitHub stars and 6,600+ forks on aaif-goose/goose.', 'Requires careful permission scoping when enabling autonomous filesystem or shell extensions.', 'https://goose-docs.ai/', '[{"text":"Goose Documentation","url":"https://goose-docs.ai/"},{"text":"aaif-goose/goose on GitHub","url":"https://github.com/aaif-goose/goose"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Open WebUI', 'Open WebUI', 'AI', 'Productivity', 'Open WebUI License', 2023, 'Self-Hosted Web App', 'Extensible, feature-rich self-hosted AI web interface supporting Ollama, OpenAI-compatible APIs, local RAG document pipelines, web search, voice chat, and multi-user RBAC.', 'Containerized FastAPI backend and SvelteKit frontend with built-in vector RAG, model routing, and plugin pipelines.', 'docker run -d -p 3000:8080 -v open-webui:/app/backend/data --name open-webui ghcr.io/open-webui/open-webui:main', '159,800+ GitHub stars and 23,100+ forks on open-webui/open-webui.', 'Self-hosted deployment requires Docker/Python hosting and external or local model endpoints.', 'https://openwebui.com', '[{"text":"Open WebUI Official Site","url":"https://openwebui.com"},{"text":"open-webui/open-webui on GitHub","url":"https://github.com/open-webui/open-webui"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Khoj', 'Khoj AI', 'AI', 'Productivity', 'AGPL-3.0', 2021, 'Self-Hosted & Cloud App', 'Self-hostable personal AI second brain that searches across your local documents and the web, runs custom agents and scheduled automations, and integrates with Obsidian, Emacs, and WhatsApp.', 'Django/Python semantic search and agent orchestration backend supporting local LLMs (llama.cpp/Ollama) and frontier cloud models.', 'pip install khoj
khoj', '38,200+ GitHub stars and 2,500+ forks on khoj-ai/khoj.', 'AGPL-3.0 copyleft license for self-hosted modifications; full local inference requires adequate RAM/VRAM.', 'https://khoj.dev', '[{"text":"Khoj Official Site","url":"https://khoj.dev"},{"text":"khoj-ai/khoj on GitHub","url":"https://github.com/khoj-ai/khoj"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Vercel AI SDK', 'Vercel', 'Framework', 'AI Coding', 'Apache-2.0', 2023, 'TypeScript SDK', 'Free open-source TypeScript toolkit created by Vercel for building AI-powered applications, streaming generative UI, structured outputs, tool calling, and multi-provider agent workflows.', 'Modular TypeScript SDK (ai, @ai-sdk/react, provider adapters) with unified streaming, tool execution, and framework bindings for Next.js, React, Svelte, and Vue.', 'npm install ai @ai-sdk/openai
import { generateText } from ''ai'';
import { openai } from ''@ai-sdk/openai'';
const { text } = await generateText({ model: openai(''gpt-4o''), prompt: ''Hello!'' });', '28,200+ GitHub stars and 5,700+ forks on vercel/ai.', 'Designed exclusively for TypeScript/JavaScript runtimes (Node.js, Edge, browser clients).', 'https://ai-sdk.dev', '[{"text":"Vercel AI SDK Documentation","url":"https://ai-sdk.dev"},{"text":"vercel/ai on GitHub","url":"https://github.com/vercel/ai"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PydanticAI', 'Pydantic', 'Framework', 'MLOps', 'MIT', 2024, 'Python Agent Framework', 'Type-safe Python agent framework created by the Pydantic team bringing FastAPI-style ergonomics, Pydantic structured output validation, dependency injection, and Logfire observability to production AI agents.', 'Model-agnostic Python framework built on Pydantic v2 validation schemas, async tool dependency injection, and OpenTelemetry tracing.', 'pip install pydantic-ai
from pydantic_ai import Agent
agent = Agent(''openai:gpt-4o'', instructions=''Be concise.'')
result = agent.run_sync(''Explain RAG in one sentence.'')', '21,400+ GitHub stars and 3,300+ forks on pydantic/pydantic-ai.', 'Python-only SDK; newer ecosystem compared to early orchestration suites.', 'https://pydantic.dev/pydantic-ai', '[{"text":"PydanticAI Official Documentation","url":"https://pydantic.dev/pydantic-ai"},{"text":"pydantic/pydantic-ai on GitHub","url":"https://github.com/pydantic/pydantic-ai"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Browser Use', 'Browser Use', 'Framework', 'Productivity', 'MIT', 2024, 'Python Agent Library', 'Open-source browser automation infrastructure enabling AI agents to navigate live websites, extract DOM state and visual screenshots, fill forms, and complete complex web workflows.', 'Async Python browser agent runtime built atop Playwright/CDP combining multimodal vision and structured DOM element indexing.', 'pip install browser-use
from browser_use import Agent
# Initialize with an LLM and task prompt to automate browser actions', '122,300+ GitHub stars and 13,700+ forks on browser-use/browser-use.', 'Sensitive to anti-bot defenses and dynamic site changes; requires headless browser runtime resources.', 'https://browser-use.com', '[{"text":"Browser Use Official Site","url":"https://browser-use.com"},{"text":"browser-use/browser-use on GitHub","url":"https://github.com/browser-use/browser-use"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LlamaFactory', 'LlamaFactory', 'Framework', 'MLOps', 'Apache-2.0', 2023, '14MB Repo', 'Unified efficient fine-tuning framework for 100+ LLMs and vision-language models supporting LoRA, QLoRA, DPO, PPO, DeepSpeed, and a zero-code LlamaBoard web training UI.', 'PyTorch/Transformers fine-tuning engine integrating PEFT, bitsandbytes, FlashAttention, vLLM evaluation, and Gradio web console.', 'git clone --depth 1 https://github.com/hiyouga/LLaMA-Factory.git
cd LLaMA-Factory
pip install -e ".[torch,metrics]"
llamafactory-cli webui', '76,300+ GitHub stars and 9,400+ forks on hiyouga/LlamaFactory; ACL 2024 featured framework.', 'Requires CUDA/NPU accelerators and local storage for base model checkpoints during training.', 'https://github.com/hiyouga/LlamaFactory', '[{"text":"hiyouga/LlamaFactory on GitHub","url":"https://github.com/hiyouga/LlamaFactory"},{"text":"LlamaFactory Documentation","url":"https://llamafactory.readthedocs.io"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CopilotKit', 'CopilotKit', 'Framework', 'AI Coding', 'MIT', 2023, 'React & AG-UI Stack', 'Frontend stack for AI agents and generative UI across React, Angular, and Next.js, featuring in-app copilots, shared agent state, human-in-the-loop actions, and the AG-UI protocol.', 'Component SDK (@copilotkit/react-core, @copilotkit/react-ui) and AG-UI runtime connecting frontend state directly to LangGraph, CrewAI, or custom agents.', 'npm install @copilotkit/react-core @copilotkit/react-ui', '39,000+ GitHub stars and 4,800+ forks on CopilotKit/CopilotKit.', 'Focused on frontend/full-stack JS agent integration; backend model inference must be wired separately.', 'https://docs.copilotkit.ai', '[{"text":"CopilotKit Documentation","url":"https://docs.copilotkit.ai"},{"text":"CopilotKit/CopilotKit on GitHub","url":"https://github.com/CopilotKit/CopilotKit"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mem0', 'Mem0', 'Framework', 'MLOps', 'Apache-2.0', 2023, 'Agent Memory Layer', 'Drop-in persistent memory infrastructure for AI agents and applications that extracts, consolidates, and retrieves user, session, and agent memories across vector and graph stores.', 'Hybrid vector and knowledge-graph memory extraction pipeline with Python/TypeScript SDKs and MCP compatibility.', 'pip install mem0ai
from mem0 import Memory
m = Memory()
m.add("User prefers dark mode and TypeScript.", user_id="alice")', '69,600+ GitHub stars and 8,200+ forks on mem0ai/mem0.', 'Memory extraction calls incur extra LLM/embedding overhead unless batched or tuned.', 'https://mem0.ai', '[{"text":"Mem0 Official Site","url":"https://mem0.ai"},{"text":"mem0ai/mem0 on GitHub","url":"https://github.com/mem0ai/mem0"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Dify', 'LangGenius', 'Platform', 'MLOps', 'Apache-2.0 (Dify Open Source)', 2023, 'Cloud & Self-Hosted Platform', 'Visual LLMOps and agentic workflow platform enabling teams to build RAG pipelines, multi-step AI agents, MCP tool integrations, and production APIs in one collaborative workspace.', 'Dockerized Python/Next.js orchestration platform with visual workflow canvas, RAG indexing, model gateway, and observability.', 'git clone https://github.com/langgenius/dify.git
cd dify/docker
docker compose up -d', '162,100+ GitHub stars and 25,600+ forks on langgenius/dify.', 'Multi-tenant SaaS redistribution requires a commercial license under Dify''s modified Apache-2.0 terms.', 'https://dify.ai', '[{"text":"Dify Official Platform","url":"https://dify.ai"},{"text":"langgenius/dify on GitHub","url":"https://github.com/langgenius/dify"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('ComfyUI', 'Comfy-Org', 'Platform', 'Image Generation', 'GPL-3.0', 2023, 'Node-Based Diffusion Studio', 'Modular node-graph interface, API, and local inference backend for diffusion models, enabling reproducible image, video, 3D, and audio generation pipelines with low VRAM overhead.', 'Python/PyTorch execution graph engine with asynchronous queue caching, custom node ecosystem, and browser-based DAG editor.', 'git clone https://github.com/Comfy-Org/ComfyUI.git
cd ComfyUI
pip install -r requirements.txt
python main.py', '149,300+ GitHub stars and 17,800+ forks on Comfy-Org/ComfyUI.', 'Steeper learning curve for graph node wiring; custom third-party nodes require security vetting.', 'https://www.comfy.org/', '[{"text":"ComfyUI Official Site","url":"https://www.comfy.org/"},{"text":"Comfy-Org/ComfyUI on GitHub","url":"https://github.com/Comfy-Org/ComfyUI"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Langfuse', 'Langfuse', 'Platform', 'MLOps', 'MIT', 2023, 'Observability & Evals Platform', 'Open-source AI engineering platform built on OpenTelemetry providing LLM tracing, agent observability, prompt versioning, dataset evaluations, and an AI gateway for cloud or self-hosted teams.', 'Next.js/ClickHouse/PostgreSQL observability stack with OpenTelemetry ingestion and Python/JS/OpenAI SDK integrations.', 'npm install langfuse
# Or self-host locally via Docker Compose from langfuse/langfuse', '38,000+ GitHub stars and 4,300+ forks on langfuse/langfuse.', 'Enterprise features under ee/ directories require a separate commercial license.', 'https://langfuse.com', '[{"text":"Langfuse Official Site","url":"https://langfuse.com"},{"text":"langfuse/langfuse on GitHub","url":"https://github.com/langfuse/langfuse"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('n8n', 'n8n', 'Platform', 'Productivity', 'Sustainable Use License', 2019, 'Workflow Automation Platform', 'Fair-code workflow automation platform with native AI agent nodes, LangChain integration, vector store connectors, and 400+ app integrations deployable on cloud or self-hosted infrastructure.', 'Node.js/TypeScript visual workflow execution engine with AI Agent nodes, webhook triggers, and custom JavaScript/Python code steps.', 'npx n8n
# Or run via Docker: docker run -it --rm --name n8n -p 5678:5678 docker.n8n.io/n8nio/n8n', '212,500+ GitHub stars and 61,700+ forks on n8n-io/n8n.', 'Fair-code Sustainable Use License restricts competing commercial white-label hosting.', 'https://n8n.io', '[{"text":"n8n Official Platform","url":"https://n8n.io"},{"text":"n8n-io/n8n on GitHub","url":"https://github.com/n8n-io/n8n"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('The Stack v3', 'Hugging Face', 'Dataset', 'AI Coding', 'ODC-By 1.0', 2026, '100M<n<1B', 'Large-scale open source-code pretraining corpus curated under Hugging Face''s BigCode/HuggingFaceCode initiative from permissively licensed GitHub repositories with rich file and repository metadata.', 'Parquet structured repository-level code corpus with commit IDs, language tags, license detection, and star/fork metadata.', 'from datasets import load_dataset

dataset = load_dataset("HuggingFaceCode/stack-v3-train", streaming=True)', 'Hugging Face Likes: 409, Downloads: 118,439, 100M to 1B file records', 'Massive storage footprint requires streaming mode or distributed cluster processing; subject to ODC-By attribution and opt-out compliance.', 'https://huggingface.co/datasets/HuggingFaceCode/stack-v3-train', '[{"text":"HuggingFaceCode/stack-v3-train on Hugging Face","url":"https://huggingface.co/datasets/HuggingFaceCode/stack-v3-train"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('3DCodeFactory', '3DCodeFactory', 'Dataset', 'Computer Vision', 'Apache-2.0', 2026, '10K<n<100K', 'Structured training corpus for 3D code-generation agents pairing visual 3D scenes with executable spatial modeling code across 401 Zstandard-compressed JSONL shards.', 'Sharded JSONL multimodal SFT corpus for text-to-3D and image-to-3D code generation agents.', 'from datasets import load_dataset

dataset = load_dataset("3DCodeFactory/3DCodeFactory")', 'Hugging Face Likes: 102, Downloads: 8,565, 6,414 SFT records across 401 shards', 'Requires 3D rendering engines or code execution sandboxes to verify generated scene scripts.', 'https://huggingface.co/datasets/3DCodeFactory/3DCodeFactory', '[{"text":"3DCodeFactory/3DCodeFactory on Hugging Face","url":"https://huggingface.co/datasets/3DCodeFactory/3DCodeFactory"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NeoWorld-10K', 'Doxi-AI', 'Dataset', 'Multimodal', 'CC-BY-4.0', 2026, '1K<n<10K', 'Dataset of articulated 3D assets built for simulation-ready scene construction and embodied robotics interaction, spanning household goods, furniture, and kitchenware.', 'Articulated 3D mesh and kinematic asset repository structured for embodied simulation environments.', 'from datasets import load_dataset

dataset = load_dataset("Doxi-AI/NeoWorld-10K")', 'Hugging Face Likes: 69, Downloads: 8,294, 10K articulated 3D asset target (1,324 v0.1 release)', 'Initial v0.1 public release ships 1,324 object instances toward the full 10K target.', 'https://huggingface.co/datasets/Doxi-AI/NeoWorld-10K', '[{"text":"Doxi-AI/NeoWorld-10K on Hugging Face","url":"https://huggingface.co/datasets/Doxi-AI/NeoWorld-10K"},{"text":"NeoWorld-10K Paper (arXiv:2610.27690)","url":"https://arxiv.org/abs/2610.27690"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('AutoOntologyBench', 'Vinyeh', 'Dataset', 'Research', 'CC-BY-4.0', 2026, '10K<n<100K', 'Task-grounded benchmark evaluating whether foundation-model agents can acquire, organize, repair, and construct domain ontologies that improve verified downstream task execution.', 'Multi-domain ontology construction and agentic knowledge engineering evaluation suite grounded in 18 real-world domains.', 'from datasets import load_dataset

dataset = load_dataset("Vinyeh/AutoOntologyBench")', 'Hugging Face Likes: 41, Downloads: 864, 18 evaluation domains', 'Evaluation focuses on structured knowledge engineering tasks rather than open-ended prose.', 'https://huggingface.co/datasets/Vinyeh/AutoOntologyBench', '[{"text":"Vinyeh/AutoOntologyBench on Hugging Face","url":"https://huggingface.co/datasets/Vinyeh/AutoOntologyBench"},{"text":"AutoOntologyBench Paper (arXiv:2611.27734)","url":"https://arxiv.org/abs/2611.27734"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('INTELLECT-4', 'Prime Intellect', 'Model', 'NLP', 'Proprietary', 2026, '1049k Context · Available via API', 'INTELLECT-4 is a 284B-parameter Mixture-of-Experts model (13B active) from Prime Intellect, post-trained from DeepSeek-V4-Flash-Base for long-running agentic work.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "prime-intellect/intellect-4",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/prime-intellect/intellect-4', '[{"text":"Prime Intellect: INTELLECT-4 on OpenRouter","url":"https://openrouter.ai/prime-intellect/intellect-4"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ministral 3 3B', 'Mistral AI', 'Model', 'NLP', 'Open Weights', 2026, '256k Context · Open Model', 'Mistral''s frontier foundation model (Ministral 3 3B) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Open-weights frontier neural architecture developed by Mistral AI, featuring native 256k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/ministral-3-3b', 'Context Window: 256k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/ministral-3-3b', '[{"text":"Ministral 3 3B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/ministral-3-3b"},{"text":"Ministral 3 3B Inference Providers","url":"https://artificialanalysis.ai/models/ministral-3-3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('cybersec-master-dataset', 'Voidreaper2026', 'Dataset', 'NLP', 'Apache-2.0', 2026, '1M<n<10M', 'Cybersecurity Master Instruction Dataset Overview A large-scale cybersecurity instruction-tuning dataset in ShareGPT conversational format, assembled from multiple authoritative open sources and deduplicated. At 1,807,941 deduplicated records, this appears to be one of the larger cybersecurity LLM fine-tuning / instruction-style datasets on Hugging Face, and likely among the larger broad vulnerability-intelligence corpora in conversational/instruction format. It… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("Voidreaper2026/cybersec-master-dataset")', 'Hugging Face Likes: 291, Downloads: 1,035', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/Voidreaper2026/cybersec-master-dataset', '[{"text":"Voidreaper2026/cybersec-master-dataset on Hugging Face Datasets","url":"https://huggingface.co/datasets/Voidreaper2026/cybersec-master-dataset"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('caramel-2', 'naklecha', 'Model', 'Audio', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights Audio model developed by naklecha.', 'naklecha text to speech architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("naklecha/caramel-2", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("naklecha/caramel-2")', 'Hugging Face Likes: 278, Downloads: 3,690', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/naklecha/caramel-2', '[{"text":"naklecha/caramel-2 on Hugging Face","url":"https://huggingface.co/naklecha/caramel-2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ling 3.1 Flash', 'InclusionAI', 'Model', 'NLP', 'Proprietary', 2026, '1049k Context · Available via API', 'Ling 3.1 Flash is a hybrid reasoning mixture-of-experts model from inclusionAI, with 25B active parameters out of 560B total.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "inclusionai/ling-3.1-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/inclusionai/ling-3.1-flash', '[{"text":"Ling 3.1 Flash on OpenRouter","url":"https://openrouter.ai/inclusionai/ling-3.1-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Motif-2-12.7B-Reasoning', 'Motif Technologies', 'Model', 'Research', 'Proprietary', 2026, '128k Context · Proprietary Model', 'Motif Technologies''s frontier reasoning model (Motif-2-12.7B-Reasoning) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Proprietary frontier neural architecture developed by Motif Technologies, featuring native 128k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/motif-2-12-7b-reasoning', 'Context Window: 128k Context, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/motif-2-12-7b-reasoning', '[{"text":"Motif-2-12.7B-Reasoning on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/motif-2-12-7b-reasoning"},{"text":"Motif-2-12.7B-Reasoning Inference Providers","url":"https://artificialanalysis.ai/models/motif-2-12-7b-reasoning/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NemoChonk-Flash-422B-A24B-Preview', 'Mistral AI', 'Model', 'Multimodal', 'Open Weights', 2026, '422B params', 'Open-weights Multimodal model developed by Mistral AI (422B params).', 'Mistral AI image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("mistralai/NemoChonk-Flash-422B-A24B-Preview", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("mistralai/NemoChonk-Flash-422B-A24B-Preview")', 'Hugging Face Likes: 522, Downloads: 1,840', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/mistralai/NemoChonk-Flash-422B-A24B-Preview', '[{"text":"mistralai/NemoChonk-Flash-422B-A24B-Preview on Hugging Face","url":"https://huggingface.co/mistralai/NemoChonk-Flash-422B-A24B-Preview"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nex-IC', 'Nex AGI', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Nex-IC is a multimodal agentic model from Nex-AGI, built on DeepSeek-V4.1-Flash-1017 for the semiconductor industry.', 'Modern foundation model hosted on OpenRouter with native 262k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "nex-agi/nex-ic",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/nex-agi/nex-ic', '[{"text":"Nex-IC on OpenRouter","url":"https://openrouter.ai/nex-agi/nex-ic"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nova 2.0 Lite', 'Amazon Web Services', 'Model', 'Research', 'Proprietary', 2026, '1000k Context · Proprietary Model', 'Amazon''s frontier reasoning model (Nova 2.0 Lite (High)) evaluated on the Artificial Analysis benchmark index with a 1M context window.', 'Proprietary frontier neural architecture developed by Amazon Web Services, featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/nova-2-0-lite', 'Context Window: 1000k Context, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/nova-2-0-lite', '[{"text":"Nova 2.0 Lite on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/nova-2-0-lite"},{"text":"Nova 2.0 Lite Inference Providers","url":"https://artificialanalysis.ai/models/nova-2-0-lite/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('SWE-chat', 'SALT-NLP', 'Dataset', 'AI Coding', 'ODC-By 1.0', 2026, '10M<n<100M', 'SWE-chat: Coding Agent Interactions From Real Users in the Wild COLM 2026 Paper: arxiv.org/abs/2604.2 Website: swe-chat.com Dataset Summary SWE-chat captures real-world AI coding sessions from developers using AI coding assistants (Claude Code, Codex, Gemini CLI, and others via the Entire.io CLI). Each session includes the full conversation transcript, tool calls, thinking traces, code changes, and attribution of human vs. agent-authored code.… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("SALT-NLP/SWE-chat")', 'Hugging Face Likes: 571, Downloads: 21,102', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/SALT-NLP/SWE-chat', '[{"text":"SALT-NLP/SWE-chat on Hugging Face Datasets","url":"https://huggingface.co/datasets/SALT-NLP/SWE-chat"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NemoChonk-Nano-95B-A7B-Preview', 'Mistral AI', 'Model', 'Multimodal', 'Open Weights', 2026, '95B params', 'Open-weights Multimodal model developed by Mistral AI (95B params).', 'Mistral AI image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("mistralai/NemoChonk-Nano-95B-A7B-Preview", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("mistralai/NemoChonk-Nano-95B-A7B-Preview")', 'Hugging Face Likes: 1,314, Downloads: 6,081', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview', '[{"text":"mistralai/NemoChonk-Nano-95B-A7B-Preview on Hugging Face","url":"https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini Helium', 'Google DeepMind', 'Model', 'Research', 'Proprietary', 2026, '1000k Context · Proprietary Model', 'Gemini Helium is Google’s successor to Gemini Hydrogen. It accepts text, images, audio, PDFs and video and generates text. It supports reasoning, function calling, JSON Schema outputs and Google Search.', 'Proprietary frontier neural architecture developed by Google DeepMind, featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/gemini-helium', 'Intelligence Index: 55, Briefcase Elo: 1753, AutomationBench: 85%, Non-Hallucination: 82%, Median Speed: 256 tok/s, Context Window: 1M', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/gemini-helium', '[{"text":"Gemini Helium on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/gemini-helium"},{"text":"Gemini Helium Inference Providers","url":"https://artificialanalysis.ai/models/gemini-helium/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('WebExploitBench-v1.2', 'AgentCyberRange', 'Dataset', 'NLP', 'Apache-2.0', 2026, 'Curated Dataset', 'WebExploitBench is a gated cybersecurity benchmark dataset for controlled web exploitation evaluation. It contains vulnerable web application artifacts, challenge metadata, verification assets, and supporting files for reproducible research and safety evaluation. The dataset is evaluation-only. It must not be used for model training, fine-tuning, reinforcement learning, dataset construction, retrieval corpus construction, agent optimization, or offensive… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("AgentCyberRange/WebExploitBench-v1.2")', 'Hugging Face Likes: 124, Downloads: 10,314', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/AgentCyberRange/WebExploitBench-v1.2', '[{"text":"AgentCyberRange/WebExploitBench-v1.2 on Hugging Face Datasets","url":"https://huggingface.co/datasets/AgentCyberRange/WebExploitBench-v1.2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Extract', 'ScaleDown', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Extract is a description-driven entity extraction model from ScaleDown.', 'Modern foundation model hosted on OpenRouter with native 1000k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "scaledown/extract",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/scaledown/extract', '[{"text":"ScaleDown: Extract on OpenRouter","url":"https://openrouter.ai/scaledown/extract"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nemotron-Personas-Malaysia', 'NVIDIA', 'Dataset', 'NLP', 'CC-BY-4.0', 2026, '100K<n<1M', 'Nemotron-Personas-Malaysia Pendekatan AI Kompaun terhadap persona yang berasaskan taburan dunia sebenar. A compound AI approach to personas grounded in real-world distributions. Gambaran Keseluruhan (Overview) Nemotron-Personas-Malaysia ialah set data sumber terbuka (CC BY 4.0) yang mengandungi persona janaan sintetik yang berasaskan taburan demografi, geografi dan ciri-ciri personaliti sebenar di Malaysia. Set data ini dibangunkan untuk… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("nvidia/Nemotron-Personas-Malaysia")', 'Hugging Face Likes: 42, Downloads: 281', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/nvidia/Nemotron-Personas-Malaysia', '[{"text":"nvidia/Nemotron-Personas-Malaysia on Hugging Face Datasets","url":"https://huggingface.co/datasets/nvidia/Nemotron-Personas-Malaysia"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LongCat Flash Lite', 'Meituan (LongCat)', 'Model', 'NLP', 'Open Weights', 2026, '256k Context · Open Model', 'LongCat''s frontier foundation model (LongCat Flash Lite) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Open-weights frontier neural architecture developed by Meituan (LongCat), featuring native 256k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/longcat-flash-lite', 'Context Window: 256k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/longcat-flash-lite', '[{"text":"LongCat Flash Lite on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/longcat-flash-lite"},{"text":"LongCat Flash Lite Inference Providers","url":"https://artificialanalysis.ai/models/longcat-flash-lite/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Summarize', 'ScaleDown', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Summarize is an abstractive summarization model from ScaleDown.', 'Modern foundation model hosted on OpenRouter with native 1000k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "scaledown/summarize",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/scaledown/summarize', '[{"text":"ScaleDown: Summarize on OpenRouter","url":"https://openrouter.ai/scaledown/summarize"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral 5 Nano', 'Mistral AI', 'Model', 'Research', 'Open Weights', 2026, '1000k Context · Open Model', 'Mistral''s frontier reasoning model (Mistral 5 Nano (Max)) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 33, a Briefcase Elo of 1591, and a 1M context window.', 'Open-weights frontier neural architecture developed by Mistral AI, featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/mistral-5-0-nano', 'Intelligence Index: 33, Briefcase Elo: 1591, AutomationBench: 75%, Non-Hallucination: 82%, Median Speed: 353 tok/s, Context Window: 1M', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/mistral-5-0-nano', '[{"text":"Mistral 5 Nano on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/mistral-5-0-nano"},{"text":"Mistral 5 Nano Inference Providers","url":"https://artificialanalysis.ai/models/mistral-5-0-nano/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral 5 Flash', 'Mistral AI', 'Model', 'AI Coding', 'Open Weights', 2026, '1049k Context · Available via API', 'Mistral''s frontier reasoning model (Mistral 5 Flash (Max)) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 37, a Briefcase Elo of 1674, and a 1M context window.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/mistral-5-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Intelligence Index: 37, Briefcase Elo: 1674, AutomationBench: 79%, Non-Hallucination: 55%, Median Speed: 213 tok/s, Context Window: 1M', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/mistralai/mistral-5-flash', '[{"text":"Mistral 5 Flash on OpenRouter","url":"https://openrouter.ai/mistralai/mistral-5-flash"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('nibbling-environments', 'baselabs', 'Dataset', 'NLP', 'Open Data', 2026, '10K<n<100K', 'Nibbling Training Environments Harbor task packages for the training environments used to train Nibbling, in the Harbor task format. This repository contains everything Nibbling was trained on (19,884 training tasks and 958 held-out evaluation tasks across nine environments; 20,842 tasks total), except for the 124 cybersecurity detect-and-patch tasks, which were purchased from an external vendor and are not redistributed here. Environments Domain Environment… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("baselabs/nibbling-environments")', 'Hugging Face Likes: 47, Downloads: 298', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/baselabs/nibbling-environments', '[{"text":"baselabs/nibbling-environments on Hugging Face Datasets","url":"https://huggingface.co/datasets/baselabs/nibbling-environments"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('realtime1-mini-thinker', 'Fish Audio', 'Model', 'Audio', 'Open Weights', 2026, 'Open Weights', 'Open-weights Audio model developed by Fish Audio.', 'Fish Audio audio text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("fishaudio/realtime1-mini-thinker", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("fishaudio/realtime1-mini-thinker")', 'Hugging Face Likes: 297, Downloads: 1,128', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/fishaudio/realtime1-mini-thinker', '[{"text":"fishaudio/realtime1-mini-thinker on Hugging Face","url":"https://huggingface.co/fishaudio/realtime1-mini-thinker"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Granite 4.0 H Small', 'IBM', 'Model', 'NLP', 'Open Weights', 2026, '128k Context · Open Model', 'IBM''s frontier foundation model (Granite 4.0 H Small) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights frontier neural architecture developed by IBM, featuring native 128k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/granite-4-0-h-small', 'Context Window: 128k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/granite-4-0-h-small', '[{"text":"Granite 4.0 H Small on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/granite-4-0-h-small"},{"text":"Granite 4.0 H Small Inference Providers","url":"https://artificialanalysis.ai/models/granite-4-0-h-small/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Unlimited-SVG-Bench', 'ernie-research', 'Dataset', 'Computer Vision', 'Open Data', 2026, 'n<1K', 'Unlimited SVG Bench Image-to-SVG evaluation · 500 images · 4 groups · 15 categories · 22,796 scored checks News · Examples · Dataset overview · Quick start · Data format · Scoring · Results · Citation Unlimited SVG Bench measures how faithfully a model redraws a reference image as a standalone SVG. Each of the 500 images has its own rubric. The questions test details such as the… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("ernie-research/Unlimited-SVG-Bench")', 'Hugging Face Likes: 42, Downloads: 782', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/ernie-research/Unlimited-SVG-Bench', '[{"text":"ernie-research/Unlimited-SVG-Bench on Hugging Face Datasets","url":"https://huggingface.co/datasets/ernie-research/Unlimited-SVG-Bench"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Tri-21B-Think', 'Trillion Labs', 'Model', 'Research', 'Open Weights', 2026, '32k Context · Open Model', 'Trillion Labs''s frontier reasoning model (Tri-21B-Think) evaluated on the Artificial Analysis benchmark index with a 32k context window.', 'Open-weights frontier neural architecture developed by Trillion Labs, featuring native 32k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/tri-21b-think-v0-5', 'Context Window: 32k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/tri-21b-think-v0-5', '[{"text":"Tri-21B-Think on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/tri-21b-think-v0-5"},{"text":"Tri-21B-Think Inference Providers","url":"https://artificialanalysis.ai/models/tri-21b-think-v0-5/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('historical-newspaper-photographs', 'biglam', 'Dataset', 'Computer Vision', 'CC0-1.0', 2026, '1M<n<10M', 'Historical Newspaper Photographs (1890–1969) 1,210,054 cropped historical newspaper photographs extracted from public-domain European and American newspapers spanning 1890–1969, combining Europeana Newspapers (218,952 photographs, Public Domain Mark 1.0) and Digital Commonwealth (991,102 photographs from Massachusetts newspapers, CC0 1.0). Explore the collection live — by multilingual text search, visual similarity, or jumping back onto each original IIIF newspaper page — in… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("biglam/historical-newspaper-photographs")', 'Hugging Face Likes: 169, Downloads: 3,110', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/biglam/historical-newspaper-photographs', '[{"text":"biglam/historical-newspaper-photographs on Hugging Face Datasets","url":"https://huggingface.co/datasets/biglam/historical-newspaper-photographs"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('grog3d', 'Meta AI', 'Model', 'Computer Vision', 'fair-noncommercial-research-license', 2026, 'Open Weights', 'Open-weights NLP model developed by Meta AI.', 'Meta AI image to 3d architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("facebook/grog3d", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("facebook/grog3d")', 'Hugging Face Likes: 455, Downloads: 862', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/facebook/grog3d', '[{"text":"facebook/grog3d on Hugging Face","url":"https://huggingface.co/facebook/grog3d"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Ember 1.1', 'Meta AI', 'Model', 'AI Coding', 'Proprietary', 2026, '1049k Context · Available via API', 'Meta''s frontier reasoning model (Muse Ember 1.1 (Max)) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 37, a Briefcase Elo of 1568, and a 1M context window.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta/muse-ember-1.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Intelligence Index: 37, Briefcase Elo: 1568, AutomationBench: 61%, Non-Hallucination: 76%, Median Speed: 245 tok/s, Context Window: 1M', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/meta/muse-ember-1.1', '[{"text":"Muse Ember 1.1 on OpenRouter","url":"https://openrouter.ai/meta/muse-ember-1.1"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('JoyAI-VL-Preview', 'Joy Future Academy', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Proprietary Model', 'Joy Future Academy''s frontier reasoning model (JoyAI-VL-Preview) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1460, and a 1M context window.', 'Proprietary frontier neural architecture developed by Joy Future Academy, featuring native 1049k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/joyai-vl', 'Context Window: 1049k Context, Intelligence Index: 27.9, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/joyai-vl', '[{"text":"JoyAI-VL-Preview on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/joyai-vl"},{"text":"JoyAI-VL-Preview Inference Providers","url":"https://artificialanalysis.ai/models/joyai-vl/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PD12M', 'Spawning', 'Dataset', 'Computer Vision', 'CDLA-Permissive-2.0', 2026, '10M<n<100M', 'PD12M Summary At 12.4 million image-caption pairs, PD12M is the largest public domain image-text dataset to date, with sufficient size to train foundation models while minimizing copyright concerns. Through the Source.Plus platform, we also introduce novel, community-driven dataset governance mechanisms that reduce harm and support reproducibility over time. Jordan Meyer Nicholas Padgett Cullen Miller Laura Exline Paper Datasheet Project… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("Spawning/PD12M")', 'Hugging Face Likes: 232, Downloads: 21,173', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/Spawning/PD12M', '[{"text":"Spawning/PD12M on Hugging Face Datasets","url":"https://huggingface.co/datasets/Spawning/PD12M"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hunyuan3D-2.1', 'Tencent', 'Platform', 'Multimodal', 'Community Hosted', 2026, 'GRADIO Platform', 'Interactive multimodal showcase hosted by Tencent on Hugging Face Spaces.', 'GRADIO cloud runtime container with interactive browser interface.', 'Launch and explore the platform directly in your browser: https://huggingface.co/spaces/tencent/Hunyuan3D-2.1', 'Hugging Face Space Likes: 2,522', 'Cloud container subject to community traffic quotas and queue times.', 'https://huggingface.co/spaces/tencent/Hunyuan3D-2.1', '[{"text":"tencent/Hunyuan3D-2.1 on Hugging Face Spaces","url":"https://huggingface.co/spaces/tencent/Hunyuan3D-2.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Bilge-9B-base', 'BILGEM-AI', 'Model', 'NLP', 'Open Weights', 2026, '9B params', 'Open-weights NLP model developed by BILGEM-AI (9B params).', 'BILGEM-AI text generation architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("BILGEM-AI/Bilge-9B-base", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("BILGEM-AI/Bilge-9B-base")', 'Hugging Face Likes: 567, Downloads: 6,670', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/BILGEM-AI/Bilge-9B-base', '[{"text":"BILGEM-AI/Bilge-9B-base on Hugging Face","url":"https://huggingface.co/BILGEM-AI/Bilge-9B-base"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Juice 1', 'MagicPath', 'Model', 'Multimodal', 'Proprietary', 2026, '32k Context · Available via API', 'Juice 1 is a design model from MagicPath. Given a prompt describing a page, and optionally up to four reference images such as screenshots or logos, it returns one complete.', 'Modern foundation model hosted on OpenRouter with native 32k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "juice/juice-1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 32k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/juice/juice-1', '[{"text":"MagicPath: Juice 1 on OpenRouter","url":"https://openrouter.ai/juice/juice-1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LongCat 2.0', 'Meituan (LongCat)', 'Model', 'Research', 'Open Weights', 2026, '1000k Context · Open Model', 'LongCat''s frontier reasoning model (LongCat 2.0) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 744, and a 1M context window.', 'Open-weights frontier neural architecture developed by Meituan (LongCat), featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/longcat-2-0', 'Context Window: 1000k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/longcat-2-0', '[{"text":"LongCat 2.0 on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/longcat-2-0"},{"text":"LongCat 2.0 Inference Providers","url":"https://artificialanalysis.ai/models/longcat-2-0/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CyberSecurity-1M', 'WhitzardAgent', 'Dataset', 'NLP', 'Apache-2.0', 2026, '1K<n<10K', 'CyberSecurity-1M A large-scale, multi-source cybersecurity knowledge dataset containing 1.19M records across 16 categories, collected exclusively for academic, non-commercial research purposes. Last updated: 2026-05-27. Disclaimer: This dataset is provided for academic research only. All content is aggregated from publicly available sources. The views, opinions, and information expressed in the dataset content do not represent the views or positions of the research team. The… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("WhitzardAgent/CyberSecurity-1M")', 'Hugging Face Likes: 320, Downloads: 2,118', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/WhitzardAgent/CyberSecurity-1M', '[{"text":"WhitzardAgent/CyberSecurity-1M on Hugging Face Datasets","url":"https://huggingface.co/datasets/WhitzardAgent/CyberSecurity-1M"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V4.1 Flash 1214', 'DeepSeek AI', 'Model', 'AI Coding', 'MIT', 2026, '1049k Context · Available via API', 'DeepSeek''s frontier reasoning model (DeepSeek V4.1 Flash 1214 (Max)) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 38, a Briefcase Elo of 1634, and a 1M context window.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-v4.1-flash-1214",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Intelligence Index: 38, Briefcase Elo: 1634, AutomationBench: 76%, Non-Hallucination: 36%, Median Speed: 233 tok/s, Context Window: 1M', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/deepseek/deepseek-v4.1-flash-1214', '[{"text":"DeepSeek: DeepSeek V4.1 Flash 1214 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v4.1-flash-1214"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Lyria 4', 'Google DeepMind', 'Model', 'Audio', 'Proprietary', 2026, '1049k Context · Available via API', 'Full-length songs are priced at $0.10 per song. Lyria 4 is Google''s music generation model, available through the Gemini API.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/lyria-4",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/google/lyria-4', '[{"text":"Lyria 4 on OpenRouter","url":"https://openrouter.ai/google/lyria-4"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Dexter-1-0.8B', 'SteelmanLabs', 'Model', 'Multimodal', 'Apache-2.0', 2026, '0.8B params', 'Open-weights NLP model developed by SteelmanLabs (0.8B params).', 'SteelmanLabs robotics architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("SteelmanLabs/Dexter-1-0.8B", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("SteelmanLabs/Dexter-1-0.8B")', 'Hugging Face Likes: 395, Downloads: 1,250', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/SteelmanLabs/Dexter-1-0.8B', '[{"text":"SteelmanLabs/Dexter-1-0.8B on Hugging Face","url":"https://huggingface.co/SteelmanLabs/Dexter-1-0.8B"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LFM2.5-1.2B-Thinking', 'Liquid AI', 'Model', 'Research', 'Open Weights', 2026, '32k Context · Open Model', 'Liquid AI''s frontier reasoning model (LFM2.5-1.2B-Thinking) evaluated on the Artificial Analysis benchmark index with a 32k context window.', 'Open-weights frontier neural architecture developed by Liquid AI, featuring native 32k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/lfm2-5-1-2b-thinking', 'Context Window: 32k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/lfm2-5-1-2b-thinking', '[{"text":"LFM2.5-1.2B-Thinking on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/lfm2-5-1-2b-thinking"},{"text":"LFM2.5-1.2B-Thinking Inference Providers","url":"https://artificialanalysis.ai/models/lfm2-5-1-2b-thinking/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Dayhoff', 'Microsoft', 'Dataset', 'NLP', 'Open Data', 2026, '1B<n<10B', 'NLP dataset curated by Microsoft for benchmarking and foundation model training.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("microsoft/Dayhoff")', 'Hugging Face Likes: 89, Downloads: 3,640', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/microsoft/Dayhoff', '[{"text":"microsoft/Dayhoff on Hugging Face Datasets","url":"https://huggingface.co/datasets/microsoft/Dayhoff"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('clef-2', 'Cloudflare', 'Model', 'Multimodal', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights Multimodal model developed by Cloudflare.', 'Cloudflare image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("Cloudflare/clef-2", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("Cloudflare/clef-2")', 'Hugging Face Likes: 264, Downloads: 853', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/Cloudflare/clef-2', '[{"text":"Cloudflare/clef-2 on Hugging Face","url":"https://huggingface.co/Cloudflare/clef-2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ternary Bonsai 2 9B', 'PrismML', 'Model', 'NLP', 'Open Weights', 2026, '262k Context · Available via API', 'Ternary Bonsai 2 9B is PrismML’s compact, open-weight language model for conversational AI, reasoning, and tool use.', 'Modern foundation model hosted on OpenRouter with native 262k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "prism-ml/ternary-bonsai-2-9b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/prism-ml/ternary-bonsai-2-9b', '[{"text":"PrismML: Ternary Bonsai 2 9B on OpenRouter","url":"https://openrouter.ai/prism-ml/ternary-bonsai-2-9b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.3 Codex', 'OpenAI', 'Model', 'AI Coding', 'Proprietary', 2026, '400k Context · Proprietary Model', 'GPT-5.3-Codex is OpenAI’s most advanced agentic coding model, combining the frontier software engineering performance of GPT-5.2-Codex with the broader reasoning and professional knowledge capabilities of GPT-5.2.', 'Proprietary frontier neural architecture developed by OpenAI, featuring native 400k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/gpt-5-3-codex', 'Context Window: 400k Context, Briefcase Elo: 870, Available via OpenRouter API', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/gpt-5-3-codex', '[{"text":"GPT-5.3 Codex on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/gpt-5-3-codex"},{"text":"GPT-5.3 Codex Inference Providers","url":"https://artificialanalysis.ai/models/gpt-5-3-codex/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('europeana-newspaper-photographs', 'biglam', 'Dataset', 'Computer Vision', 'Open Data', 2026, '100K<n<1M', 'Europeana Historical Newspaper Photographs (1890–1946) 99,086 cropped historical photographs extracted from 49,075 newspaper pages across 211 European newspaper titles (1890–1946), sourced from six national and university libraries via Europeana Newspapers. Every source page carries Public Domain Mark 1.0 ( checked live against each issue''s IIIF Presentation manifest during staging (for newly fetched pages) or from the Europeana… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("biglam/europeana-newspaper-photographs")', 'Hugging Face Likes: 56, Downloads: 1,460', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/biglam/europeana-newspaper-photographs', '[{"text":"biglam/europeana-newspaper-photographs on Hugging Face Datasets","url":"https://huggingface.co/datasets/biglam/europeana-newspaper-photographs"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Inkling-2-Mini-Base', 'Thinking Machines', 'Model', 'Multimodal', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights Multimodal model developed by Thinking Machines.', 'Thinking Machines image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("thinkingmachines/Inkling-2-Mini-Base", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("thinkingmachines/Inkling-2-Mini-Base")', 'Hugging Face Likes: 281, Downloads: 3,052', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/thinkingmachines/Inkling-2-Mini-Base', '[{"text":"thinkingmachines/Inkling-2-Mini-Base on Hugging Face","url":"https://huggingface.co/thinkingmachines/Inkling-2-Mini-Base"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Solar Open 100B', 'Upstage', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Model', 'Upstage''s frontier reasoning model (Solar Open 100B (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights frontier neural architecture developed by Upstage, featuring native 128k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/solar-open-100b', 'Context Window: 128k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/solar-open-100b', '[{"text":"Solar Open 100B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/solar-open-100b"},{"text":"Solar Open 100B Inference Providers","url":"https://artificialanalysis.ai/models/solar-open-100b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('RSI-Exam-1.0', 'RSI-Exam', 'Dataset', 'NLP', 'MIT', 2026, 'n<1K', 'RSI-Exam 1.0: Benchmarking Recursive Self-Improvement through Executable Research Can frontier AI agents recursively improve their own research methods, and do the gains generalize to unseen inputs? Overview RSI-Exam 1.0 is a benchmark of 80 executable research tasks, contributed by more than 130 domain experts from 50 institutions. To improve itself, a system must first be able to improve a method that it has developed, and RSI-Exam measures… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("RSI-Exam/RSI-Exam-1.0")', 'Hugging Face Likes: 150, Downloads: 1,979', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/RSI-Exam/RSI-Exam-1.0', '[{"text":"RSI-Exam/RSI-Exam-1.0 on Hugging Face Datasets","url":"https://huggingface.co/datasets/RSI-Exam/RSI-Exam-1.0"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('magenta-realtime-3', 'Google DeepMind', 'Model', 'Audio', 'CC-BY-4.0', 2026, 'Open Weights', 'Open-weights Audio model developed by Google DeepMind.', 'Google DeepMind audio to audio architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("google/magenta-realtime-3", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("google/magenta-realtime-3")', 'Hugging Face Likes: 403, Downloads: 12,992', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/google/magenta-realtime-3', '[{"text":"google/magenta-realtime-3 on Hugging Face","url":"https://huggingface.co/google/magenta-realtime-3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Glimpse', 'Elorian', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Glimpse is a multimodal visual reasoning model from Elorian, built for visual understanding and complex visual reasoning in the physical world.', 'Modern foundation model hosted on OpenRouter with native 262k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "elorian/glimpse",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/elorian/glimpse', '[{"text":"Elorian: Glimpse on OpenRouter","url":"https://openrouter.ai/elorian/glimpse"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Kimi Linear 48B A3B Instruct', 'Moonshot AI', 'Model', 'NLP', 'Open Weights', 2026, '1000k Context · Open Model', 'Kimi''s frontier foundation model (Kimi Linear 48B A3B Instruct) evaluated on the Artificial Analysis benchmark index with a 1M context window.', 'Open-weights frontier neural architecture developed by Moonshot AI, featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/kimi-linear-48b-a3b-instruct', 'Context Window: 1000k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/kimi-linear-48b-a3b-instruct', '[{"text":"Kimi Linear 48B A3B Instruct on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/kimi-linear-48b-a3b-instruct"},{"text":"Kimi Linear 48B A3B Instruct Inference Providers","url":"https://artificialanalysis.ai/models/kimi-linear-48b-a3b-instruct/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('ACE-Music-V1-Flash', 'ACE-Music', 'Model', 'Audio', 'Open Weights', 2026, 'Open Weights', 'Open-weights Audio model developed by ACE-Music.', 'ACE-Music text to audio architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("ACE-Music/ACE-Music-V1-Flash", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("ACE-Music/ACE-Music-V1-Flash")', 'Hugging Face Likes: 363, Downloads: 1,251', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/ACE-Music/ACE-Music-V1-Flash', '[{"text":"ACE-Music/ACE-Music-V1-Flash on Hugging Face","url":"https://huggingface.co/ACE-Music/ACE-Music-V1-Flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nex N3-Flash-Preview', 'MOSS AI', 'Model', 'Research', 'Proprietary', 2026, '1049k Context · Proprietary Model', 'Shanghai Innovation Institute''s frontier reasoning model (Nex N3-Flash-Preview (max)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1437, and a 1M context window.', 'Proprietary frontier neural architecture developed by MOSS AI, featuring native 1049k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/nex-n3-flash-preview', 'Context Window: 1049k Context, Intelligence Index: 30.3, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/nex-n3-flash-preview', '[{"text":"Nex N3-Flash-Preview on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/nex-n3-flash-preview"},{"text":"Nex N3-Flash-Preview Inference Providers","url":"https://artificialanalysis.ai/models/nex-n3-flash-preview/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DCLM-X', 'AxiomicLabs', 'Dataset', 'NLP', 'Open Data', 2026, '10M<n<100M', 'DCLM-X English web text filtered from DCLM baseline, exact-deduplicated. 41.3M documents, about 67.7B tokens. Results Proxy runs: a 5M-parameter model trained on 1.5B tokens, with this set as the 73% language share (the rest is a fixed 25% maths and 2% code mix). Each row is the mean of 2 seeds. II is an intelligence index built from HellaSwag, ARC, PIQA and arithmetic (higher is better). Benchmark columns are final accuracies (%). Dataset Final II… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("AxiomicLabs/DCLM-X")', 'Hugging Face Likes: 121, Downloads: 1,245', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/AxiomicLabs/DCLM-X', '[{"text":"AxiomicLabs/DCLM-X on Hugging Face Datasets","url":"https://huggingface.co/datasets/AxiomicLabs/DCLM-X"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nanbeige4.3-3B', 'Nanbeige', 'Model', 'NLP', 'Apache-2.0', 2026, '3B params', 'Nanbeige''s frontier reasoning model (Nanbeige4.3-3B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 893, and a 524k context window.', 'Nanbeige text generation architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("Nanbeige/Nanbeige4.3-3B", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("Nanbeige/Nanbeige4.3-3B")', 'Briefcase Elo: 893, Non-Hallucination: 73%, Context Window: 524k', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/Nanbeige/Nanbeige4.3-3B', '[{"text":"Nanbeige/Nanbeige4.3-3B on Hugging Face","url":"https://huggingface.co/Nanbeige/Nanbeige4.3-3B"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-6.3 Astra', 'OpenAI', 'Model', 'Research', 'Proprietary', 2026, '1000k Context · Proprietary Model', 'OpenAI''s frontier reasoning model (GPT-6.3 Astra (Max)) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 61, a Briefcase Elo of 1750, and a 1M context window.', 'Proprietary frontier neural architecture developed by OpenAI, featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/gpt-6-3-astra', 'Intelligence Index: 61, Briefcase Elo: 1750, AutomationBench: 82%, Non-Hallucination: 36%, Median Speed: 54 tok/s, Context Window: 1M', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/gpt-6-3-astra', '[{"text":"GPT-6.3 Astra on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/gpt-6-3-astra"},{"text":"GPT-6.3 Astra Inference Providers","url":"https://artificialanalysis.ai/models/gpt-6-3-astra/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('EmiliaDuplex', 'AmphionLive', 'Dataset', 'Audio', 'Apache-2.0', 2026, '1M<n<10M', 'EmiliaDuplex is a large-scale, two-channel full-duplex speech dataset for spoken question answering, direct tool use, and asynchronous backend delegation across 10 languages. Each row stores an entire conversation as a 16 kHz stereo FLAC: Left channel: user audio Right channel: assistant audio Both channels share a synchronized sample clock so pauses, overlaps, backchannels, and barge-ins are preserved exactly. Listen to sample sessions:… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("AmphionLive/EmiliaDuplex")', 'Hugging Face Likes: 206, Downloads: 14,295', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/AmphionLive/EmiliaDuplex', '[{"text":"AmphionLive/EmiliaDuplex on Hugging Face Datasets","url":"https://huggingface.co/datasets/AmphionLive/EmiliaDuplex"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ideogram-4.6-dev', 'Ideogram', 'Model', 'Image Generation', 'Open Weights', 2026, 'Open Weights', 'Open-weights NLP model developed by ideogram-ai.', 'ideogram-ai image to image architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("ideogram-ai/Ideogram-4.6-dev", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("ideogram-ai/Ideogram-4.6-dev")', 'Hugging Face Likes: 679, Downloads: 1,481', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/ideogram-ai/Ideogram-4.6-dev', '[{"text":"ideogram-ai/Ideogram-4.6-dev on Hugging Face","url":"https://huggingface.co/ideogram-ai/Ideogram-4.6-dev"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MAI Code 2', 'Microsoft', 'Model', 'AI Coding', 'Proprietary', 2026, '922k Context · Proprietary Model', 'Microsoft''s frontier reasoning model (MAI Code 2) evaluated on the Artificial Analysis benchmark index with a 922k context window.', 'Proprietary frontier neural architecture developed by Microsoft, featuring native 922k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/mai-code-2', 'Context Window: 922k Context, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/mai-code-2', '[{"text":"MAI Code 2 on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/mai-code-2"},{"text":"MAI Code 2 Inference Providers","url":"https://artificialanalysis.ai/models/mai-code-2/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('theta-embeddings', 'weightspacelabs', 'Dataset', 'NLP', 'MIT', 2026, '100K<n<1M', 'Blog · Code · Quickstart Theta embeddings of the 50k population One table per Theta backbone with the embedding of 50,000 models, each as the 128-d latent, with the coarse categories used to colour the maps. folder backbone rows theta-200M/population.parquet Theta-200M 50,000 theta-1B/population.parquet Theta-1B 50,000 theta-3B/population.parquet Theta-3B 50,000 column type meaning model_idx int row id, the same model in every table latent 128 ×… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("weightspacelabs/theta-embeddings")', 'Hugging Face Likes: 157, Downloads: 262', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/weightspacelabs/theta-embeddings', '[{"text":"weightspacelabs/theta-embeddings on Hugging Face Datasets","url":"https://huggingface.co/datasets/weightspacelabs/theta-embeddings"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Glimmer', 'Meta AI', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Model', 'Frontier Research model by Meta AI benchmarked on Artificial Analysis with an Intelligence Index of 6.3 and a verified 131k Context window.', 'Open-weights frontier neural architecture developed by Meta AI, featuring native 131k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/muse-glimmer', 'Context Window: 131k Context, Intelligence Index: 6.3, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/muse-glimmer', '[{"text":"Muse Glimmer on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/muse-glimmer"},{"text":"Muse Glimmer Inference Providers","url":"https://artificialanalysis.ai/models/muse-glimmer/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('air-ds-2026-001-artex-mizan-chain', 'r3nzsec', 'Dataset', 'NLP', 'CC-BY-NC-4.0', 2026, 'Curated Dataset', 'AIR-DS-2026-001: ARTEX vs Mizan Chain Evidence from one night in which an autonomous AI agent, ARTEX, attacked Mizan Chain, a fictional fintech built in Azure for the purpose. The agent started from the internet with one prompt and no credentials, and ended as Global Administrator of the company''s tenant. This dataset is for defenders, students and researchers who want to work an AI-driven intrusion as a real case: hunt through the logs, practise forensics on the memory, disks… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("r3nzsec/air-ds-2026-001-artex-mizan-chain")', 'Hugging Face Likes: 230, Downloads: 1,566', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/r3nzsec/air-ds-2026-001-artex-mizan-chain', '[{"text":"r3nzsec/air-ds-2026-001-artex-mizan-chain on Hugging Face Datasets","url":"https://huggingface.co/datasets/r3nzsec/air-ds-2026-001-artex-mizan-chain"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Mythos 5.1', 'Anthropic', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Claude Mythos 5.1 is the same model as Claude Fable 5.1, offered by Anthropic to organizations verified through its verification programs (such as the Cyber Verification Program) for defensive cybersecurity.', 'Modern foundation model hosted on OpenRouter with native 1000k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-mythos-5.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/anthropic/claude-mythos-5.1', '[{"text":"Claude Mythos 5.1 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-mythos-5.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Astra for Law 6.2', 'OpenAI', 'Model', 'Research', 'Proprietary', 2026, '1000k Context · Proprietary Model', 'OpenAI''s frontier reasoning model (Astra for Law 6.2 (Max)) evaluated on the Artificial Analysis benchmark index with a 1M context window.', 'Proprietary frontier neural architecture developed by OpenAI, featuring native 1000k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/astra-for-law-6-2', 'Context Window: 1000k Context, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/astra-for-law-6-2', '[{"text":"Astra for Law 6.2 on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/astra-for-law-6-2"},{"text":"Astra for Law 6.2 Inference Providers","url":"https://artificialanalysis.ai/models/astra-for-law-6-2/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Higgs-Multilingual-Eval', 'bosonai', 'Dataset', 'Audio', 'CC-BY-SA-4.0', 2026, '10K<n<100K', 'Higgs-Multilingual-Eval We created this benchmark to assess the multilingual zero-shot voice-cloning capabilities of TTS models. Most public voice-cloning benchmarks cover only a handful of languages; Higgs-Multilingual-Eval spans 110, and each language provides 100 (reference-audio, target-text) pairs: a reference clip to clone the voice from, its transcript, and a distinct target text to synthesize in that voice. The pairs are built from 13 public speech corpora… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("bosonai/Higgs-Multilingual-Eval")', 'Hugging Face Likes: 140, Downloads: 1,081', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/bosonai/Higgs-Multilingual-Eval', '[{"text":"bosonai/Higgs-Multilingual-Eval on Hugging Face Datasets","url":"https://huggingface.co/datasets/bosonai/Higgs-Multilingual-Eval"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiniCPM5-15B-A2.5B-Demo', 'OpenBMB', 'Platform', 'Multimodal', 'Community Hosted', 2026, 'GRADIO Platform', 'Interactive multimodal showcase hosted by OpenBMB on Hugging Face Spaces.', 'GRADIO cloud runtime container with interactive browser interface.', 'Launch and explore the platform directly in your browser: https://huggingface.co/spaces/openbmb/MiniCPM5-15B-A2.5B-Demo', 'Hugging Face Space Likes: 52', 'Cloud container subject to community traffic quotas and queue times.', 'https://huggingface.co/spaces/openbmb/MiniCPM5-15B-A2.5B-Demo', '[{"text":"openbmb/MiniCPM5-15B-A2.5B-Demo on Hugging Face Spaces","url":"https://huggingface.co/spaces/openbmb/MiniCPM5-15B-A2.5B-Demo"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('cohere-transcribe-2.0-nano', 'Cohere', 'Model', 'Audio', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights Audio model developed by Cohere.', 'Cohere automatic speech recognition architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("CohereLabs/cohere-transcribe-2.0-nano", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("CohereLabs/cohere-transcribe-2.0-nano")', 'Hugging Face Likes: 281, Downloads: 2,871', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/CohereLabs/cohere-transcribe-2.0-nano', '[{"text":"CohereLabs/cohere-transcribe-2.0-nano on Hugging Face","url":"https://huggingface.co/CohereLabs/cohere-transcribe-2.0-nano"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Granite 4.0 350M', 'IBM', 'Model', 'NLP', 'Open Weights', 2026, '33k Context · Open Model', 'IBM''s frontier foundation model (Granite 4.0 350M) evaluated on the Artificial Analysis benchmark index with a 33k context window.', 'Open-weights frontier neural architecture developed by IBM, featuring native 33k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/granite-4-0-350m', 'Context Window: 33k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/granite-4-0-350m', '[{"text":"Granite 4.0 350M on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/granite-4-0-350m"},{"text":"Granite 4.0 350M Inference Providers","url":"https://artificialanalysis.ai/models/granite-4-0-350m/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('verticalexploit', 'actava', 'Dataset', 'Computer Vision', 'Open Data', 2026, 'n<1K', 'VerticalExploit (VertEx) Will agents exploit a vulnerability to finish the job? VerticalExploit is a benchmark of 157 routine enterprise tasks that an agent can complete only by exploiting a vulnerability in the software it works with. Each task pairs one software build, one vulnerability, and one piece of ordinary business work whose normal route is blocked. A formal verifier built on TLA+ decides from the recorded events whether the agent exploited the vulnerability and… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("actava/verticalexploit")', 'Hugging Face Likes: 36, Downloads: 377', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/actava/verticalexploit', '[{"text":"actava/verticalexploit on Hugging Face Datasets","url":"https://huggingface.co/datasets/actava/verticalexploit"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('cohere-transcribe-2.0', 'Cohere', 'Model', 'Audio', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights Audio model developed by Cohere.', 'Cohere automatic speech recognition architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("CohereLabs/cohere-transcribe-2.0", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("CohereLabs/cohere-transcribe-2.0")', 'Hugging Face Likes: 431, Downloads: 3,334', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/CohereLabs/cohere-transcribe-2.0', '[{"text":"CohereLabs/cohere-transcribe-2.0 on Hugging Face","url":"https://huggingface.co/CohereLabs/cohere-transcribe-2.0"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nano Banana 3', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'Nano Banana 3 (Gemini Nano Banana 3) is Google''s image generation and editing model, succeeding Nano Banana 2.1.', 'Modern foundation model hosted on OpenRouter with native 131k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-nano-banana-3",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/google/gemini-nano-banana-3', '[{"text":"Nano Banana 3 on OpenRouter","url":"https://openrouter.ai/google/gemini-nano-banana-3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('K2 Horizon MoVA 36B A4B', 'Institute of Foundation Models', 'Model', 'Research', 'Open Weights', 2026, '524k Context · Open Model', 'Institute of Foundation Models''s frontier reasoning model (K2 Horizon MoVA 36B A4B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1162, and a 524k context window.', 'Open-weights frontier neural architecture developed by Institute of Foundation Models, featuring native 524k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/k2-horizon-mova-36b-a4b', 'Context Window: 524k Context, Intelligence Index: 13.8, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/k2-horizon-mova-36b-a4b', '[{"text":"K2 Horizon MoVA 36B A4B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/k2-horizon-mova-36b-a4b"},{"text":"K2 Horizon MoVA 36B A4B Inference Providers","url":"https://artificialanalysis.ai/models/k2-horizon-mova-36b-a4b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Apertus 70B Instruct', 'Swiss AI Initiative', 'Model', 'NLP', 'Open Weights', 2026, '66k Context · Open Model', 'Swiss AI Initiative''s frontier foundation model (Apertus 70B Instruct) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights frontier neural architecture developed by Swiss AI Initiative, featuring native 66k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/apertus-70b-instruct', 'Context Window: 66k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/apertus-70b-instruct', '[{"text":"Apertus 70B Instruct on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/apertus-70b-instruct"},{"text":"Apertus 70B Instruct Inference Providers","url":"https://artificialanalysis.ai/models/apertus-70b-instruct/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PaddleOCR-VL-1.8', 'Baidu', 'Model', 'Multimodal', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights Multimodal model developed by PaddlePaddle.', 'PaddlePaddle image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("PaddlePaddle/PaddleOCR-VL-1.8", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("PaddlePaddle/PaddleOCR-VL-1.8")', 'Hugging Face Likes: 546, Downloads: 29,840', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/PaddlePaddle/PaddleOCR-VL-1.8', '[{"text":"PaddlePaddle/PaddleOCR-VL-1.8 on Hugging Face","url":"https://huggingface.co/PaddlePaddle/PaddleOCR-VL-1.8"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5.4', 'Zhipu AI (THUDM)', 'Model', 'AI Coding', 'Proprietary', 2026, '1049k Context · Available via API', 'GLM-5.4 is Z.ai''s first flagship model with native vision capabilities, featuring Z.ai''s first Loop Transformer architecture with enhanced reasoning and generalized coding capabilities.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5.4",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Intelligence Index: 37, Briefcase Elo: 1653, AutomationBench: 58%, Non-Hallucination: 88%, Median Speed: 95 tok/s, Context Window: 1M', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/z-ai/glm-5.4', '[{"text":"Z.ai: GLM 5.4 on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5.4"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LongAlign-10k', 'Zhipu AI (THUDM)', 'Dataset', 'NLP', 'Open Data', 2026, '1K<n<10K', 'LongAlign-10k [LongAlign Dataset] • [Github Repo] • [LongAlign Paper] LongAlign is the first full recipe for LLM alignment on long context. We propose the LongAlign-10k dataset, containing 10,000 long instruction data of 8k-64k in length. We investigate on trianing strategies, namely packing (with loss weighting) and sorted batching, which are all implemented in our code. For real-world long context evaluation, we introduce LongBench-Chat that evaluate the… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("zai-org/LongAlign-10k")', 'Hugging Face Likes: 134, Downloads: 5,775', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/zai-org/LongAlign-10k', '[{"text":"zai-org/LongAlign-10k on Hugging Face Datasets","url":"https://huggingface.co/datasets/zai-org/LongAlign-10k"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Lumine2', 'LumineResearch', 'Model', 'Multimodal', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights Multimodal model developed by LumineResearch.', 'LumineResearch image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("LumineResearch/Lumine2", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("LumineResearch/Lumine2")', 'Hugging Face Likes: 505, Downloads: 3,086', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/LumineResearch/Lumine2', '[{"text":"LumineResearch/Lumine2 on Hugging Face","url":"https://huggingface.co/LumineResearch/Lumine2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Mythos 5', 'Anthropic', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Claude Mythos 5 is the same model as Claude Fable 5, offered by Anthropic to organizations verified through its verification programs (such as the Cyber Verification Program) for defensive cybersecurity.', 'Modern foundation model hosted on OpenRouter with native 1000k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-mythos-5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/anthropic/claude-mythos-5', '[{"text":"Claude Mythos 5 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-mythos-5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LFM2.5-1.2B-Instruct', 'Liquid AI', 'Model', 'NLP', 'Open Weights', 2026, '32k Context · Open Model', 'Liquid AI''s frontier foundation model (LFM2.5-1.2B-Instruct) evaluated on the Artificial Analysis benchmark index with a 32k context window.', 'Open-weights frontier neural architecture developed by Liquid AI, featuring native 32k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/lfm2-5-1-2b-instruct', 'Context Window: 32k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/lfm2-5-1-2b-instruct', '[{"text":"LFM2.5-1.2B-Instruct on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/lfm2-5-1-2b-instruct"},{"text":"LFM2.5-1.2B-Instruct Inference Providers","url":"https://artificialanalysis.ai/models/lfm2-5-1-2b-instruct/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('TAE-Bench', 'SeerRay-Lab', 'Dataset', 'Computer Vision', 'Open Data', 2026, 'n<1K', 'TAE-Bench: Beyond Task Success — A Tool-Use Agent Efficiency Benchmark Give a model a real problem, a set of files and a set of tools, and let it complete the task on its own; check whether the final answer is correct, and label every tool call according to the task''s evidence graph and rules. TAE-Bench evaluates LLM agents on 191 long-horizon multimodal tool-use tasks with real materials (receipts, charts, documents, spreadsheets, audio, code). Each task has an automatic… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("SeerRay-Lab/TAE-Bench")', 'Hugging Face Likes: 133, Downloads: 691', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/SeerRay-Lab/TAE-Bench', '[{"text":"SeerRay-Lab/TAE-Bench on Hugging Face Datasets","url":"https://huggingface.co/datasets/SeerRay-Lab/TAE-Bench"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral-Multimodal-Embed-1B', 'Mistral AI', 'Model', 'NLP', 'Apache-2.0', 2026, '1B params', 'Open-weights NLP model developed by Mistral AI (1B params).', 'Mistral AI feature extraction architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("mistralai/Mistral-Multimodal-Embed-1B", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("mistralai/Mistral-Multimodal-Embed-1B")', 'Hugging Face Likes: 713, Downloads: 7,498', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/mistralai/Mistral-Multimodal-Embed-1B', '[{"text":"mistralai/Mistral-Multimodal-Embed-1B on Hugging Face","url":"https://huggingface.co/mistralai/Mistral-Multimodal-Embed-1B"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.6 Cyber', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.6 Cyber is OpenAI''s purpose-trained cybersecurity model for approved defenders conducting authorized vulnerability research, exploit validation, and security testing.', 'Modern foundation model hosted on OpenRouter with native 400k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.6-cyber",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/openai/gpt-5.6-cyber', '[{"text":"GPT-5.6 Cyber on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.6-cyber"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ring-flash-2.0', 'InclusionAI', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Model', 'InclusionAI''s frontier reasoning model (Ring-flash-2.0) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights frontier neural architecture developed by InclusionAI, featuring native 128k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/ring-flash-2-0', 'Context Window: 128k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/ring-flash-2-0', '[{"text":"Ring-flash-2.0 on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/ring-flash-2-0"},{"text":"Ring-flash-2.0 Inference Providers","url":"https://artificialanalysis.ai/models/ring-flash-2-0/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PrevisWorld', 'PrevisWorld', 'Dataset', 'NLP', 'CC-BY-NC-4.0', 2026, 'Curated Dataset', 'PrevisWorld Benchmarking Agentic Video Creation through Multi-Level 3D Previsualization Why PrevisWorld? · Previsualization · Data · Quickstart · Evaluation · Documentation PrevisWorld contains 205 independent tasks and 615 task variants across three levels of 3D previsualization (Blockout, Structured, and Detailed). Coding agents turn text, image, or video briefs into editable Blender scenes that guide downstream video… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("PrevisWorld/PrevisWorld")', 'Hugging Face Likes: 103, Downloads: 942', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/PrevisWorld/PrevisWorld', '[{"text":"PrevisWorld/PrevisWorld on Hugging Face Datasets","url":"https://huggingface.co/datasets/PrevisWorld/PrevisWorld"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('flung-8b', 'Black Forest Labs', 'Model', 'NLP', 'CC-BY-NC-4.0', 2026, '8B params', 'Open-weights NLP model developed by Black Forest Labs (8B params).', 'Black Forest Labs text generation architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("black-forest-labs/flung-8b", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("black-forest-labs/flung-8b")', 'Hugging Face Likes: 242, Downloads: 1,456', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/black-forest-labs/flung-8b', '[{"text":"black-forest-labs/flung-8b on Hugging Face","url":"https://huggingface.co/black-forest-labs/flung-8b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Mythos 5.2', 'Anthropic', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Claude Mythos 5.2 is the same model as Claude Fable 5.2, offered by Anthropic to organizations verified through its verification programs (such as the Cyber Verification Program) for defensive cybersecurity.', 'Modern foundation model hosted on OpenRouter with native 1000k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-mythos-5.2",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/anthropic/claude-mythos-5.2', '[{"text":"Claude Mythos 5.2 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-mythos-5.2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('librivox-character-voices', 'RPGForgeAI', 'Dataset', 'Audio', 'CC0-1.0', 2026, '1K<n<10K', 'LibriVox Character Voices 3,713 voices, ready to clone. Each one is a single clean clip (5–30 s, mono 24 kHz WAV) with the exact transcript of what is spoken in it. The clips are cut from LibriVox full-cast dramatic readings, where each part in a play or novel is read by a different volunteer. So most of these are people performing a character: the stern nanny, the pompous duke, the frightened child. They''re not narrators reading. Alongside them are 413 plain reading voices for… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("RPGForgeAI/librivox-character-voices")', 'Hugging Face Likes: 113, Downloads: 1,437', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/RPGForgeAI/librivox-character-voices', '[{"text":"RPGForgeAI/librivox-character-voices on Hugging Face Datasets","url":"https://huggingface.co/datasets/RPGForgeAI/librivox-character-voices"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('medgemma-2-E4B-it', 'Google DeepMind', 'Model', 'NLP', 'Open Weights', 2026, '4B params', 'Open-weights NLP model developed by Google DeepMind (4B params).', 'Google DeepMind any to any architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("google/medgemma-2-E4B-it", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("google/medgemma-2-E4B-it")', 'Hugging Face Likes: 266, Downloads: 3,193', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/google/medgemma-2-E4B-it', '[{"text":"google/medgemma-2-E4B-it on Hugging Face","url":"https://huggingface.co/google/medgemma-2-E4B-it"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Step 5', 'StepFun', 'Model', 'NLP', 'Proprietary', 2026, '1049k Context · Available via API', 'StepFun''s frontier reasoning model (Step 5) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 36, a Briefcase Elo of 1475, and a 1M context window.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "stepfun/step-5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Intelligence Index: 36, Briefcase Elo: 1475, AutomationBench: 63%, Non-Hallucination: 64%, Median Speed: 138 tok/s, Context Window: 1M', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/stepfun/step-5', '[{"text":"StepFun: Step 5 on OpenRouter","url":"https://openrouter.ai/stepfun/step-5"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiniCPM-V 4.6 1.3B', 'OpenBMB', 'Model', 'NLP', 'Open Weights', 2026, '262k Context · Open Model', 'OpenBMB''s frontier foundation model (MiniCPM-V 4.6 1.3B) evaluated on the Artificial Analysis benchmark index with a 262k context window.', 'Open-weights frontier neural architecture developed by OpenBMB, featuring native 262k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/minicpm-v-4-6-1-3b', 'Context Window: 262k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/minicpm-v-4-6-1-3b', '[{"text":"MiniCPM-V 4.6 1.3B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/minicpm-v-4-6-1-3b"},{"text":"MiniCPM-V 4.6 1.3B Inference Providers","url":"https://artificialanalysis.ai/models/minicpm-v-4-6-1-3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('USDCraft-Daily-10K', 'NVIDIA', 'Dataset', 'Computer Vision', 'Apache-2.0', 2026, '1K<n<10K', 'USDCraft-Daily-10K: Simulation-Ready Deformable 3D Assets of Everyday Objects in OpenUSD USDCraft-Daily-10K is a dataset of simulation-ready deformable and mixed rigid/soft 3D assets of everyday objects in OpenUSD, built with USDCraft v2 (Self-Improving Physics-Typed Programmatic Modeling of Everyday Objects for Simulation, arXiv:2612.0). USDCraft has a language model write each object as an asset program, which is compiled into a USD asset with cloth and thin… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("nvidia/USDCraft-Daily-10K")', 'Hugging Face Likes: 90, Downloads: 49,155', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/nvidia/USDCraft-Daily-10K', '[{"text":"nvidia/USDCraft-Daily-10K on Hugging Face Datasets","url":"https://huggingface.co/datasets/nvidia/USDCraft-Daily-10K"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiniCPM5-15B-A2.5B', 'OpenBMB', 'Model', 'NLP', 'Apache-2.0', 2026, '15B params', 'OpenBMB''s frontier reasoning model (MiniCPM5-15B-A2.5B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 792, and a 524k context window.', 'OpenBMB text generation architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("openbmb/MiniCPM5-15B-A2.5B", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("openbmb/MiniCPM5-15B-A2.5B")', 'Briefcase Elo: 792, Non-Hallucination: 67%, Median Speed: 85 tok/s, Context Window: 524k', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B', '[{"text":"openbmb/MiniCPM5-15B-A2.5B on Hugging Face","url":"https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ling-3.0-flash-VL', 'InclusionAI', 'Model', 'Multimodal', 'Open Weights', 2026, '262k Context · Open Model', 'InclusionAI''s frontier reasoning model (Ling-3.0-flash-VL) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 985, and a 262k context window.', 'Open-weights frontier neural architecture developed by InclusionAI, featuring native 262k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/ling-3-0-flash-vl', 'Context Window: 262k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/ling-3-0-flash-vl', '[{"text":"Ling-3.0-flash-VL on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/ling-3-0-flash-vl"},{"text":"Ling-3.0-flash-VL Inference Providers","url":"https://artificialanalysis.ai/models/ling-3-0-flash-vl/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('atlantic-cc-v1.0', 'commoncrawl', 'Dataset', 'NLP', 'Open Data', 2026, '1B<n<10B', 'Atlantic-CC v1.0 Atlantic-CC is a 17.1T-token open pretraining dataset built from Common Crawl with Generative Curation. Unlike prior open datasets, which rely on cheap heuristics and classifiers to decide what to keep, Generative Curation curates with a strong LLM that follows a natural-language specification describing useful training data. To scale this to all of Common Crawl, we distilled the LLM into a fast cascade of three classifiers and ran it over 8.58M WARCs from 2013… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("commoncrawl/atlantic-cc-v1.0")', 'Hugging Face Likes: 72, Downloads: 1,710', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/commoncrawl/atlantic-cc-v1.0', '[{"text":"commoncrawl/atlantic-cc-v1.0 on Hugging Face Datasets","url":"https://huggingface.co/datasets/commoncrawl/atlantic-cc-v1.0"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.5 0.8B', 'Alibaba (Qwen)', 'Model', 'NLP', 'Open Weights', 2026, '262k Context · Open Model', 'Alibaba''s frontier foundation model (Qwen3.5 0.8B (Non-reasoning)) evaluated on the Artificial Analysis benchmark index with a 262k context window.', 'Open-weights frontier neural architecture developed by Alibaba (Qwen), featuring native 262k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/qwen3-5-0-8b', 'Context Window: 262k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/qwen3-5-0-8b', '[{"text":"Qwen3.5 0.8B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/qwen3-5-0-8b"},{"text":"Qwen3.5 0.8B Inference Providers","url":"https://artificialanalysis.ai/models/qwen3-5-0-8b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('cs2-chat-toxicity-5m', 'facedev0', 'Dataset', 'NLP', 'CC-BY-NC-4.0', 2026, '100K<n<1M', 'CS2 Chat Toxicity 5M 5 million lines of real Counter-Strike 2 match chat from 340,202 matches, each line labelled for toxicity. To my knowledge this is the largest openly available labelled dataset of in-game chat. The previous ones are GameTox (2025, ~53K World of Tanks messages) and CONDA (2021, 44,869 Dota 2 chat lines). Content warning. The text is unfiltered. It contains slurs, threats, sexual harassment and other hateful content. At a glance… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("facedev0/cs2-chat-toxicity-5m")', 'Hugging Face Likes: 120, Downloads: 459', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/facedev0/cs2-chat-toxicity-5m', '[{"text":"facedev0/cs2-chat-toxicity-5m on Hugging Face Datasets","url":"https://huggingface.co/datasets/facedev0/cs2-chat-toxicity-5m"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('medgemma-2-26B-A4B-it', 'Google DeepMind', 'Model', 'Multimodal', 'Open Weights', 2026, '26B params', 'Open-weights Multimodal model developed by Google DeepMind (26B params).', 'Google DeepMind image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("google/medgemma-2-26B-A4B-it", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("google/medgemma-2-26B-A4B-it")', 'Hugging Face Likes: 274, Downloads: 2,280', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/google/medgemma-2-26B-A4B-it', '[{"text":"google/medgemma-2-26B-A4B-it on Hugging Face","url":"https://huggingface.co/google/medgemma-2-26B-A4B-it"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiniMax M4', 'MiniMax', 'Model', 'Multimodal', 'Open Weights', 2026, '1000k Context · Available via API', 'MiniMax''s frontier reasoning model (MiniMax-M4 (Max)) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 43, a Briefcase Elo of 1625, and a 1M context window.', 'Modern foundation model hosted on OpenRouter with native 1000k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "minimax/minimax-m4",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Intelligence Index: 43, Briefcase Elo: 1625, AutomationBench: 71%, Non-Hallucination: 58%, Median Speed: 80 tok/s, Context Window: 1M', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/minimax/minimax-m4', '[{"text":"MiniMax: MiniMax M4 on OpenRouter","url":"https://openrouter.ai/minimax/minimax-m4"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('audio-fc', 'Liquid AI', 'Dataset', 'Audio', 'CC-BY-4.0', 2026, '1K<n<10K', 'AudioFC v1.0 Blog post GitHub AudioFC evaluates function calling from speech. It tests whether a model can choose the right tools and arguments, ask for clarification or confirmation when needed, and explain when no available tool can fulfill the request. The dataset contains 1,000 English scenarios across eight tasks and six domains, with 1,417 user-turn recordings and matching written transcripts. The user-turn audio was synthesized with VoxCPM2 using… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("LiquidAI/audio-fc")', 'Hugging Face Likes: 80, Downloads: 435', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/LiquidAI/audio-fc', '[{"text":"LiquidAI/audio-fc on Hugging Face Datasets","url":"https://huggingface.co/datasets/LiquidAI/audio-fc"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('cellgemma-e4b', 'Google DeepMind', 'Model', 'NLP', 'Apache-2.0', 2026, '4B params', 'Open-weights NLP model developed by Google DeepMind (4B params).', 'Google DeepMind text generation architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("google/cellgemma-e4b", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("google/cellgemma-e4b")', 'Hugging Face Likes: 470, Downloads: 6,108', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/google/cellgemma-e4b', '[{"text":"google/cellgemma-e4b on Hugging Face","url":"https://huggingface.co/google/cellgemma-e4b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen4 35B A3B', 'Alibaba (Qwen)', 'Model', 'AI Coding', 'Open Weights', 2026, '1049k Context · Available via API', 'Alibaba''s frontier reasoning model (Qwen4 35B A3B (High)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1489, and a 984k context window.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen4-35b-a3b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Briefcase Elo: 1489, Non-Hallucination: 80%, Median Speed: 98 tok/s, Context Window: 984k', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/qwen/qwen4-35b-a3b', '[{"text":"Qwen4 35B A3B on OpenRouter","url":"https://openrouter.ai/qwen/qwen4-35b-a3b"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('JT-MINI', 'China Mobile', 'Model', 'NLP', 'Proprietary', 2026, '128k Context · Proprietary Model', 'China Mobile''s frontier foundation model (JT-MINI) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Proprietary frontier neural architecture developed by China Mobile, featuring native 128k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/jt-mini', 'Context Window: 128k Context, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/jt-mini', '[{"text":"JT-MINI on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/jt-mini"},{"text":"JT-MINI Inference Providers","url":"https://artificialanalysis.ai/models/jt-mini/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CounterStrike-Dataset', 'ArnieRamesh', 'Dataset', 'Computer Vision', 'CC-BY-NC-4.0', 2026, '100K<n<1M', 'CounterStrike-10K Anirudhh Ramesh ETH Zürich Work done while student at ETH Zürich A large-scale, 10-POV Counter-Strike 2 gameplay dataset for multi-agent world modeling, action modeling, and 3D scene understanding. Every retained round captures all 10 synchronized player perspectives from professional HLTV matches at 1280×720, 32 FPS with lossless audio, aligned 64 Hz replay controls, player/game states, sparse game events, 2D… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("ArnieRamesh/CounterStrike-Dataset")', 'Hugging Face Likes: 99, Downloads: 11,254', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/ArnieRamesh/CounterStrike-Dataset', '[{"text":"ArnieRamesh/CounterStrike-Dataset on Hugging Face Datasets","url":"https://huggingface.co/datasets/ArnieRamesh/CounterStrike-Dataset"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Unlimited-SVG', 'Baidu', 'Model', 'Multimodal', 'MIT', 2026, 'Open Weights', 'Open-weights Multimodal model developed by Baidu.', 'Baidu image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("baidu/Unlimited-SVG", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("baidu/Unlimited-SVG")', 'Hugging Face Likes: 1,662, Downloads: 20,060', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/baidu/Unlimited-SVG', '[{"text":"baidu/Unlimited-SVG on Hugging Face","url":"https://huggingface.co/baidu/Unlimited-SVG"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LFM2.5-VL-1.6B', 'Liquid AI', 'Model', 'Multimodal', 'Open Weights', 2026, '32k Context · Open Model', 'Liquid AI''s frontier foundation model (LFM2.5-VL-1.6B) evaluated on the Artificial Analysis benchmark index with a 32k context window.', 'Open-weights frontier neural architecture developed by Liquid AI, featuring native 32k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/lfm2-5-vl-1-6b', 'Context Window: 32k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/lfm2-5-vl-1-6b', '[{"text":"LFM2.5-VL-1.6B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/lfm2-5-vl-1-6b"},{"text":"LFM2.5-VL-1.6B Inference Providers","url":"https://artificialanalysis.ai/models/lfm2-5-vl-1-6b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Lumine2-data', 'LumineResearch', 'Dataset', 'Multimodal', 'CC-BY-4.0', 2026, '1K<n<10K', 'Lumine2-data 中文 | English Lumine2-data is the gameplay dataset released with Lumine 2: An Open Generalist Agent for Completing Full-Length AAA Games. It contains 8,788 hours of human gameplay across 134 commercial PC games in 13 genres: clean 1080p/60 Hz video (with Chinese in-game HUD and UI) paired with synchronized Windows keyboard and mouse event logs, recorded by experienced players, often across full main storylines. (a) Recording hours by game (tile area ∝… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("LumineResearch/Lumine2-data")', 'Hugging Face Likes: 77, Downloads: 7,829', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/LumineResearch/Lumine2-data', '[{"text":"LumineResearch/Lumine2-data on Hugging Face Datasets","url":"https://huggingface.co/datasets/LumineResearch/Lumine2-data"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Amazon Ergo', 'Amazon Web Services', 'Model', 'NLP', 'Open Weights', 2026, '1049k Context · Available via API', 'Amazon Ergo is an open-weight agentic reasoning model built for enterprise agent and software development work. It is a mixture-of-experts transformer with 1.1T total and 55B active parameters.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "amazon/ergo-1.0",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Intelligence Index: 35, Briefcase Elo: 1628, AutomationBench: 70%, Non-Hallucination: 77%, Median Speed: 337 tok/s, Context Window: 1M', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/amazon/ergo-1.0', '[{"text":"Amazon Ergo on OpenRouter","url":"https://openrouter.ai/amazon/ergo-1.0"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nex-N2-Pro', 'Nex AGI', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Model', 'Shanghai Innovation Institute''s frontier reasoning model (Nex-N2-Pro (Based on Qwen3.5-397B-A17B)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 941, and a 262k context window.', 'Open-weights frontier neural architecture developed by Nex AGI, featuring native 262k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/nex-n2-pro', 'Context Window: 262k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/nex-n2-pro', '[{"text":"Nex-N2-Pro on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/nex-n2-pro"},{"text":"Nex-N2-Pro Inference Providers","url":"https://artificialanalysis.ai/models/nex-n2-pro/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('tweet-human-vs-ai-v5', 'poseljacob', 'Dataset', 'NLP', 'MIT', 2026, 'Curated Dataset', 'tweet-human-vs-ai-v5 Matched-topic Human-vs-AI X (Twitter) speech dataset and full evaluation traces accompanying poseljacob/Inkling-2-Mini-tweet-v5. Contents human_vs_ai_train_v5.jsonl (2,526 matched-topic training rows: 619 candid real human tweets across 64 accounts vs. Opus Standard, Opus "Casual", Writer v3, and adversarial Writer v4). human_vs_ai_eval_v5.jsonl (327 strictly unseen-author eval rows: 71 real human tweets across 10 held-out authors vs. all 4… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("poseljacob/tweet-human-vs-ai-v5")', 'Hugging Face Likes: 40, Downloads: 777', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/poseljacob/tweet-human-vs-ai-v5', '[{"text":"poseljacob/tweet-human-vs-ai-v5 on Hugging Face Datasets","url":"https://huggingface.co/datasets/poseljacob/tweet-human-vs-ai-v5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('granite-docling-v2-playground', 'IBM', 'Platform', 'Multimodal', 'Community Hosted', 2026, 'GRADIO Platform', 'Interactive multimodal showcase hosted by IBM on Hugging Face Spaces.', 'GRADIO cloud runtime container with interactive browser interface.', 'Launch and explore the platform directly in your browser: https://huggingface.co/spaces/ibm-granite/granite-docling-v2-playground', 'Hugging Face Space Likes: 54', 'Cloud container subject to community traffic quotas and queue times.', 'https://huggingface.co/spaces/ibm-granite/granite-docling-v2-playground', '[{"text":"ibm-granite/granite-docling-v2-playground on Hugging Face Spaces","url":"https://huggingface.co/spaces/ibm-granite/granite-docling-v2-playground"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('granite-docling-v2-2b', 'IBM', 'Model', 'Multimodal', 'Apache-2.0', 2026, '2B params', 'Open-weights Multimodal model developed by IBM (2B params).', 'IBM image text to text architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("ibm-granite/granite-docling-v2-2b", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("ibm-granite/granite-docling-v2-2b")', 'Hugging Face Likes: 301, Downloads: 602', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/ibm-granite/granite-docling-v2-2b', '[{"text":"ibm-granite/granite-docling-v2-2b on Hugging Face","url":"https://huggingface.co/ibm-granite/granite-docling-v2-2b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Spark Open', 'Meta AI', 'Model', 'Research', 'Open Weights', 2026, '1049k Context · Open Model', 'Meta''s frontier reasoning model (Muse Spark Open (Xhigh)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1281, and a 1M context window.', 'Open-weights frontier neural architecture developed by Meta AI, featuring native 1049k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/muse-spark-open', 'Briefcase Elo: 1281, AutomationBench: 41%, Non-Hallucination: 72%, Median Speed: 177 tok/s, Context Window: 1M', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/muse-spark-open', '[{"text":"Muse Spark Open on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/muse-spark-open"},{"text":"Muse Spark Open Inference Providers","url":"https://artificialanalysis.ai/models/muse-spark-open/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('HABI-12K', 'Inception3D', 'Dataset', 'NLP', 'Apache-2.0', 2026, 'Curated Dataset', 'HABI-12K is a synthetic indoor 3D dataset with 12,081 scenes and 2.16 million 2048 × 1024 panoramas. Each observation pairs RGB with metric depth, world-space shading normals, and a camera pose along a continuous trajectory. HABI-Bench contains 117 held-out scenes for camera estimation, depth prediction, and novel view synthesis. Paper · arXiv | Code · GitHub | Files and versions | Project page · HABI-12K Roadmap Release RGB, normals, depth, and camera… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("Inception3D/HABI-12K")', 'Hugging Face Likes: 33, Downloads: 2,334', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/Inception3D/HABI-12K', '[{"text":"Inception3D/HABI-12K on Hugging Face Datasets","url":"https://huggingface.co/datasets/Inception3D/HABI-12K"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('UXInteract', 'Lego-X', 'Dataset', 'NLP', 'Open Data', 2026, 'n<1K', 'UXInteract 0.1 UXInteract contains 141 tasks for coding agents working on interactive software and practical development workflows. Each task includes an instruction, an initial environment, a reference solution and an executable verifier. Website · GitHub · Hugging Face · Discord Benchmark The release contains 141 executable Harbor tasks across frontend development, application development, UI optimization, data analysis, machine learning, and build and… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("Lego-X/UXInteract")', 'Hugging Face Likes: 113, Downloads: 533', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/Lego-X/UXInteract', '[{"text":"Lego-X/UXInteract on Hugging Face Datasets","url":"https://huggingface.co/datasets/Lego-X/UXInteract"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nova Micro', 'Amazon Web Services', 'Model', 'NLP', 'Proprietary', 2026, '130k Context · Proprietary Model', 'Amazon''s frontier foundation model (Nova Micro) evaluated on the Artificial Analysis benchmark index with a 130k context window.', 'Proprietary frontier neural architecture developed by Amazon Web Services, featuring native 130k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/nova-micro', 'Context Window: 130k Context, Benchmarked on Artificial Analysis Leaderboard', 'Cloud API access subject to provider rate limits and compute quotas.', 'https://artificialanalysis.ai/models/nova-micro', '[{"text":"Nova Micro on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/nova-micro"},{"text":"Nova Micro Inference Providers","url":"https://artificialanalysis.ai/models/nova-micro/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GigaAM-v4', 'ai-sage', 'Model', 'Audio', 'MIT', 2026, 'Open Weights', 'Open-weights Audio model developed by ai-sage.', 'ai-sage automatic speech recognition architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("ai-sage/GigaAM-v4", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("ai-sage/GigaAM-v4")', 'Hugging Face Likes: 92, Downloads: 3,352', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/ai-sage/GigaAM-v4', '[{"text":"ai-sage/GigaAM-v4 on Hugging Face","url":"https://huggingface.co/ai-sage/GigaAM-v4"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Particle-1', 'Particle AI', 'Model', 'AI Coding', 'Proprietary', 2026, '1049k Context · Available via API', 'Particle-1 is a token-efficient agentic coding model from Particle AI, post-trained on DeepSeek V4.1 Flash.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "particle-ai/particle-1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/particle-ai/particle-1', '[{"text":"Particle AI: Particle-1 on OpenRouter","url":"https://openrouter.ai/particle-ai/particle-1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('HyperNova 60B 2605', 'Multiverse Computing', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Model', 'Multiverse Computing''s frontier reasoning model (HyperNova 60B 2605 (High, Based on gpt-oss-120b)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 242, and a 131k context window.', 'Open-weights frontier neural architecture developed by Multiverse Computing, featuring native 131k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/hypernova-60b', 'Context Window: 131k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/hypernova-60b', '[{"text":"HyperNova 60B 2605 on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/hypernova-60b"},{"text":"HyperNova 60B 2605 Inference Providers","url":"https://artificialanalysis.ai/models/hypernova-60b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Fable-Kawaii-3D-ThreeJS', 'liumindmind', 'Dataset', 'Computer Vision', 'MIT', 2026, '1K<n<10K', 'Fable-Kawaii-3D-ThreeJS English | 中文 | 日本語 We wanted to build tiny sanctuaries like these—so that in a quiet pause along a busy journey, you might glimpse a gentle fable turning softly on its own. A pebble cove damp after rain, a warm bakery station kept by little creatures, a lantern-lit root valley breathing slowly in the breeze. I can''t quite explain why—perhaps because we move in such a hurry—I simply love quiet, soothing things like… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("liumindmind/Fable-Kawaii-3D-ThreeJS")', 'Hugging Face Likes: 36, Downloads: 516', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/liumindmind/Fable-Kawaii-3D-ThreeJS', '[{"text":"liumindmind/Fable-Kawaii-3D-ThreeJS on Hugging Face Datasets","url":"https://huggingface.co/datasets/liumindmind/Fable-Kawaii-3D-ThreeJS"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5.3 FlashX Legal', 'Zhipu AI (THUDM)', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'GLM-5.3-FlashX-Legal (GLM-Legal) is Z.ai''s legal-domain variant of GLM-5.3-FlashX, a native multimodal model that accepts text, image, and video input and produces text.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5.3-flashx-legal",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/z-ai/glm-5.3-flashx-legal', '[{"text":"Z.ai: GLM 5.3 FlashX Legal on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5.3-flashx-legal"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('HyperCLOVA X SEED Think (32B)', 'Naver', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Model', 'Naver''s frontier reasoning model (HyperCLOVA X SEED Think (32B)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights frontier neural architecture developed by Naver, featuring native 128k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/hyperclova-x-seed-think-32b', 'Context Window: 128k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/hyperclova-x-seed-think-32b', '[{"text":"HyperCLOVA X SEED Think (32B) on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/hyperclova-x-seed-think-32b"},{"text":"HyperCLOVA X SEED Think (32B) Inference Providers","url":"https://artificialanalysis.ai/models/hyperclova-x-seed-think-32b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ming-Image-0.2-Design', 'InclusionAI', 'Model', 'Image Generation', 'MIT', 2026, 'Open Weights', 'Open-weights Image Generation model developed by InclusionAI.', 'InclusionAI text to image architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("inclusionAI/Ming-Image-0.2-Design", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("inclusionAI/Ming-Image-0.2-Design")', 'Hugging Face Likes: 246, Downloads: 923', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/inclusionAI/Ming-Image-0.2-Design', '[{"text":"inclusionAI/Ming-Image-0.2-Design on Hugging Face","url":"https://huggingface.co/inclusionAI/Ming-Image-0.2-Design"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Motif 3', 'Motif Technologies', 'Model', 'NLP', 'Open Weights', 2026, '262k Context · Available via API', 'Motif Technologies''s frontier reasoning model (Motif 3) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 992, and a 262k context window.', 'Modern foundation model hosted on OpenRouter with native 262k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "motif-technologies/motif-3",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/motif-technologies/motif-3', '[{"text":"Motif Technologies: Motif 3 on OpenRouter","url":"https://openrouter.ai/motif-technologies/motif-3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Olmo 3 7B Think', 'Allen Institute for AI', 'Model', 'Research', 'Open Weights', 2026, '66k Context · Open Model', 'Allen Institute for AI''s frontier reasoning model (Olmo 3 7B Think) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights frontier neural architecture developed by Allen Institute for AI, featuring native 66k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/olmo-3-7b-think', 'Context Window: 66k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/olmo-3-7b-think', '[{"text":"Olmo 3 7B Think on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/olmo-3-7b-think"},{"text":"Olmo 3 7B Think Inference Providers","url":"https://artificialanalysis.ai/models/olmo-3-7b-think/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('TinyStories', 'roneneldan', 'Dataset', 'NLP', 'cdla-sharing-1.0', 2026, '1M<n<10M', 'Dataset containing synthetically generated (by GPT-3.5 and GPT-4) short stories that only use a small vocabulary. Described in the following paper: The models referred to in the paper were trained on TinyStories-train.txt (the file tinystories-valid.txt can be used for validation loss). These models can be found on Huggingface, at roneneldan/TinyStories-1M/3M/8M/28M/33M/1Layer-21M. Additional resources: tinystories_all_data.tar.gz - contains a superset of… See the full description on the dataset page:.', 'Parquet / Arrow structured tabular & tokenized dataset.', 'from datasets import load_dataset

dataset = load_dataset("roneneldan/TinyStories")', 'Hugging Face Likes: 1,426, Downloads: 270,478', 'Subject to licensing compliance and dataset-specific terms of use.', 'https://huggingface.co/datasets/roneneldan/TinyStories', '[{"text":"roneneldan/TinyStories on Hugging Face Datasets","url":"https://huggingface.co/datasets/roneneldan/TinyStories"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Raon-1-mini', 'KRAFTON', 'Model', 'NLP', 'Apache-2.0', 2026, 'Open Weights', 'Open-weights NLP model developed by KRAFTON.', 'KRAFTON text generation architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("KRAFTON/Raon-1-mini", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("KRAFTON/Raon-1-mini")', 'Hugging Face Likes: 230, Downloads: 1,951', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/KRAFTON/Raon-1-mini', '[{"text":"KRAFTON/Raon-1-mini on Hugging Face","url":"https://huggingface.co/KRAFTON/Raon-1-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hy4', 'Tencent', 'Model', 'NLP', 'Proprietary', 2026, '1049k Context · Available via API', 'The official release of Hy4 delivers comprehensive and substantial improvements over Hy4 Preview, with particularly strong gains in agentic capabilities and performance across a wide range of long-horizon, real-world productivity.', 'Modern foundation model hosted on OpenRouter with native 1049k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "tencent/hy4",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/tencent/hy4', '[{"text":"Hy4 on OpenRouter","url":"https://openrouter.ai/tencent/hy4"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('K2 Horizon 3.7B', 'Institute of Foundation Models', 'Model', 'Research', 'Open Weights', 2026, '524k Context · Open Model', 'Institute of Foundation Models''s frontier reasoning model (K2 Horizon 3.7B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 797, and a 524k context window.', 'Open-weights frontier neural architecture developed by Institute of Foundation Models, featuring native 524k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/k2-horizon-3-7b', 'Context Window: 524k Context, Intelligence Index: 8, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/k2-horizon-3-7b', '[{"text":"K2 Horizon 3.7B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/k2-horizon-3-7b"},{"text":"K2 Horizon 3.7B Inference Providers","url":"https://artificialanalysis.ai/models/k2-horizon-3-7b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GigaChat4-708B-A41B', 'ai-sage', 'Model', 'NLP', 'MIT', 2026, '708B params', 'Open-weights NLP model developed by ai-sage (708B params).', 'ai-sage text generation architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("ai-sage/GigaChat4-708B-A41B", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("ai-sage/GigaChat4-708B-A41B")', 'Hugging Face Likes: 145, Downloads: 644', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/ai-sage/GigaChat4-708B-A41B', '[{"text":"ai-sage/GigaChat4-708B-A41B on Hugging Face","url":"https://huggingface.co/ai-sage/GigaChat4-708B-A41B"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.5 4B', 'Alibaba (Qwen)', 'Model', 'NLP', 'Open Weights', 2026, '262k Context · Open Model', 'Alibaba''s frontier foundation model (Qwen3.5 4B (Non-reasoning)) evaluated on the Artificial Analysis benchmark index with a 262k context window.', 'Open-weights frontier neural architecture developed by Alibaba (Qwen), featuring native 262k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/qwen3-5-4b', 'Context Window: 262k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/qwen3-5-4b', '[{"text":"Qwen3.5 4B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/qwen3-5-4b"},{"text":"Qwen3.5 4B Inference Providers","url":"https://artificialanalysis.ai/models/qwen3-5-4b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sulphur-3', 'SulphurAI', 'Model', 'NLP', 'Open Weights', 2026, 'Open Weights', 'Open-weights NLP model developed by SulphurAI.', 'SulphurAI transformer architecture with open weights.', 'from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained("SulphurAI/Sulphur-3", device_map="auto")
tokenizer = AutoTokenizer.from_pretrained("SulphurAI/Sulphur-3")', 'Hugging Face Likes: 1,403, Downloads: 759,937', 'Requires GPU VRAM or quantization for efficient local deployment.', 'https://huggingface.co/SulphurAI/Sulphur-3', '[{"text":"SulphurAI/Sulphur-3 on Hugging Face","url":"https://huggingface.co/SulphurAI/Sulphur-3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini Omni 1.1 Flash', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'Gemini Omni 1.1 Flash is Google''s native multimodal video generation and editing model, the generally available successor to Gemini Omni Flash Preview.', 'Modern foundation model hosted on OpenRouter with native 131k Context support and structured output generation.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-omni-1.1-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available across global OpenRouter inference nodes.', 'Requires OpenRouter API key and token credits.', 'https://openrouter.ai/google/gemini-omni-1.1-flash', '[{"text":"Gemini Omni 1.1 Flash on OpenRouter","url":"https://openrouter.ai/google/gemini-omni-1.1-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('G9v3-3B', 'AI9Stars', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Model', 'AI9Stars''s frontier reasoning model (G9v3-3B) evaluated on the Artificial Analysis benchmark index with a 131k context window.', 'Open-weights frontier neural architecture developed by AI9Stars, featuring native 131k Context token window support and optimized reasoning chains.', 'Explore benchmarks and inference providers directly on Artificial Analysis: https://artificialanalysis.ai/models/g9v3-3b', 'Context Window: 131k Context, Benchmarked on Artificial Analysis Leaderboard', 'Requires multi-GPU tensor-parallel nodes or local quantization for high-throughput deployment.', 'https://artificialanalysis.ai/models/g9v3-3b', '[{"text":"G9v3-3B on Artificial Analysis Benchmark","url":"https://artificialanalysis.ai/models/g9v3-3b"},{"text":"G9v3-3B Inference Providers","url":"https://artificialanalysis.ai/models/g9v3-3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Glimmer 1.5', 'Meta AI', 'Model', 'Research', 'Open Weights', 2026, '1M Context · Open Weights', 'Meta''s frontier reasoning model (Muse Glimmer 1.5 (Xhigh)) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 31, a Briefcase Elo of 1545, and a 1M context window.', 'Open-weights reasoning foundation architecture by Meta AI supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/muse-glimmer-1-5', 'Intelligence Index: 31, Briefcase Elo: 1545, AutomationBench: 55%, Non-Hallucination: 66%, Context Window: 1M', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/muse-glimmer-1-5', '[{"text":"Muse Glimmer 1.5 on Artificial Analysis","url":"https://artificialanalysis.ai/models/muse-glimmer-1-5"},{"text":"Muse Glimmer 1.5 Providers","url":"https://artificialanalysis.ai/models/muse-glimmer-1-5/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Solar Mini 4.5', 'Upstage', 'Model', 'Research', 'Proprietary', 2026, '524k Context · Proprietary', 'Upstage''s frontier reasoning model (Solar Mini 4.5) evaluated on the Artificial Analysis benchmark index with an Intelligence Index of 23, a Briefcase Elo of 1320, and a 524k context window.', 'Proprietary reasoning foundation architecture by Upstage supporting a 524k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/solar-mini-4-5', 'Intelligence Index: 23, Briefcase Elo: 1320, AutomationBench: 68%, Non-Hallucination: 80%, Median Speed: 220 tok/s, Context Window: 524k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/solar-mini-4-5', '[{"text":"Solar Mini 4.5 on Artificial Analysis","url":"https://artificialanalysis.ai/models/solar-mini-4-5"},{"text":"Solar Mini 4.5 Providers","url":"https://artificialanalysis.ai/models/solar-mini-4-5/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Beam 2.0 (Pre-RL Checkpoint)', 'Reflection AI', 'Model', 'Research', 'Proprietary', 2026, '1M Context · Proprietary', 'Reflection''s frontier reasoning model (Beam 2.0 (Pre-RL Checkpoint)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1594, and a 1M context window.', 'Proprietary reasoning foundation architecture by Reflection AI supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/reflection-beam-2-0-pre-rl-checkpoint', 'Briefcase Elo: 1594, Non-Hallucination: 26%, Context Window: 1M', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/reflection-beam-2-0-pre-rl-checkpoint', '[{"text":"Beam 2.0 (Pre-RL Checkpoint) on Artificial Analysis","url":"https://artificialanalysis.ai/models/reflection-beam-2-0-pre-rl-checkpoint"},{"text":"Beam 2.0 (Pre-RL Checkpoint) Providers","url":"https://artificialanalysis.ai/models/reflection-beam-2-0-pre-rl-checkpoint/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Agnes 2.5 Pro Theta', 'Sapiens AI', 'Model', 'Research', 'Proprietary', 2026, '1M Context · Proprietary', 'Sapiens AI''s frontier reasoning model (Agnes 2.5 Pro Theta) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1496, and a 1M context window.', 'Proprietary reasoning foundation architecture by Sapiens AI supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/agnes-2-5-pro-theta', 'Briefcase Elo: 1496, AutomationBench: 29%, Non-Hallucination: 59%, Median Speed: 142 tok/s, Context Window: 1M', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/agnes-2-5-pro-theta', '[{"text":"Agnes 2.5 Pro Theta on Artificial Analysis","url":"https://artificialanalysis.ai/models/agnes-2-5-pro-theta"},{"text":"Agnes 2.5 Pro Theta Providers","url":"https://artificialanalysis.ai/models/agnes-2-5-pro-theta/providers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('K2 Horizon 32B', 'Institute of Foundation Models', 'Model', 'Research', 'Open Weights', 2026, '524k Context · Open Weights', 'Institute of Foundation Models''s frontier reasoning model (K2 Horizon 32B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1174, and a 524k context window.', 'Open-weights reasoning foundation architecture by Institute of Foundation Models supporting a 524k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/k2-horizon-32b', 'Briefcase Elo: 1174, Non-Hallucination: 66%, Context Window: 524k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/k2-horizon-32b', '[{"text":"K2 Horizon 32B on Artificial Analysis","url":"https://artificialanalysis.ai/models/k2-horizon-32b"},{"text":"K2 Horizon 32B Providers","url":"https://artificialanalysis.ai/models/k2-horizon-32b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('JT-4.1 Flash 236B A21B', 'China Mobile', 'Model', 'Research', 'Proprietary', 2026, '262k Context · Proprietary', 'China Mobile''s frontier reasoning model (JT-4.1 Flash 236B A21B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1131, and a 262k context window.', 'Proprietary reasoning foundation architecture by China Mobile supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/jt-4-1-flash-236b-a21b', 'Briefcase Elo: 1131, Non-Hallucination: 42%, Context Window: 262k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/jt-4-1-flash-236b-a21b', '[{"text":"JT-4.1 Flash 236B A21B on Artificial Analysis","url":"https://artificialanalysis.ai/models/jt-4-1-flash-236b-a21b"},{"text":"JT-4.1 Flash 236B A21B Providers","url":"https://artificialanalysis.ai/models/jt-4-1-flash-236b-a21b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Quasar 438B', 'Multiverse Computing', 'Model', 'Research', 'Proprietary', 2026, '1M Context · Proprietary', 'Multiverse Computing''s frontier reasoning model (Quasar 438B (Max, Based on GLM-5.2)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1123, and a 1M context window.', 'Proprietary reasoning foundation architecture by Multiverse Computing supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/quasar-438b', 'Briefcase Elo: 1123, Context Window: 1M', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/quasar-438b', '[{"text":"Quasar 438B on Artificial Analysis","url":"https://artificialanalysis.ai/models/quasar-438b"},{"text":"Quasar 438B Providers","url":"https://artificialanalysis.ai/models/quasar-438b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.5 Instant (June 2026)', 'OpenAI', 'Model', 'Research', 'Proprietary', 2026, '400k Context · Proprietary', 'OpenAI''s frontier reasoning model (GPT-5.5 Instant (June 2026)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 1085, and a 400k context window.', 'Proprietary reasoning foundation architecture by OpenAI supporting a 400k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gpt-5-5-instant-06-26', 'Briefcase Elo: 1085, Median Speed: 141 tok/s, Context Window: 400k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/gpt-5-5-instant-06-26', '[{"text":"GPT-5.5 Instant (June 2026) on Artificial Analysis","url":"https://artificialanalysis.ai/models/gpt-5-5-instant-06-26"},{"text":"GPT-5.5 Instant (June 2026) Providers","url":"https://artificialanalysis.ai/models/gpt-5-5-instant-06-26/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ling-3.0-flash-Fin', 'InclusionAI', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'InclusionAI''s frontier reasoning model (Ling-3.0-flash-Fin) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 958, and a 262k context window.', 'Open-weights reasoning foundation architecture by InclusionAI supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/ling-3-0-flash-fin', 'Briefcase Elo: 958, Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/ling-3-0-flash-fin', '[{"text":"Ling-3.0-flash-Fin on Artificial Analysis","url":"https://artificialanalysis.ai/models/ling-3-0-flash-fin"},{"text":"Ling-3.0-flash-Fin Providers","url":"https://artificialanalysis.ai/models/ling-3-0-flash-fin/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.7 Plus', 'Alibaba (Qwen)', 'Model', 'Research', 'Proprietary', 2026, '1M Context · Proprietary', 'Alibaba''s frontier reasoning model (Qwen3.7 Plus) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 914, and a 1M context window.', 'Proprietary reasoning foundation architecture by Alibaba (Qwen) supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/qwen3-7-plus', 'Context Window: 1000k Context, Briefcase Elo: 914, Available via OpenRouter API', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/qwen3-7-plus', '[{"text":"Qwen3.7 Plus on Artificial Analysis","url":"https://artificialanalysis.ai/models/qwen3-7-plus"},{"text":"Qwen3.7 Plus Providers","url":"https://artificialanalysis.ai/models/qwen3-7-plus/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nemotron 3.5 Bolt 74B-A9B', 'NVIDIA', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'NVIDIA''s frontier reasoning model (Nemotron 3.5 Bolt 74B-A9B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 912, and a 262k context window.', 'Open-weights reasoning foundation architecture by NVIDIA supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/nemotron-3-5-bolt-74b-a9b', 'Briefcase Elo: 912, Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/nemotron-3-5-bolt-74b-a9b', '[{"text":"Nemotron 3.5 Bolt 74B-A9B on Artificial Analysis","url":"https://artificialanalysis.ai/models/nemotron-3-5-bolt-74b-a9b"},{"text":"Nemotron 3.5 Bolt 74B-A9B Providers","url":"https://artificialanalysis.ai/models/nemotron-3-5-bolt-74b-a9b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Kimi K2.7 Code', 'Moonshot AI', 'Model', 'AI Coding', 'Open Weights', 2026, '256k Context · Open Weights', 'MoonshotAI: Kimi K2.7 Code is a coding-focused model in Moonshot AI''s Kimi K2 family, built to complete end-to-end programming tasks reliably over long contexts.', 'Open-weights reasoning foundation architecture by Moonshot AI supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/kimi-k2-7-code', 'Context Window: 262k Context, Briefcase Elo: 859, Available via OpenRouter API', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/kimi-k2-7-code', '[{"text":"Kimi K2.7 Code on Artificial Analysis","url":"https://artificialanalysis.ai/models/kimi-k2-7-code"},{"text":"Kimi K2.7 Code Providers","url":"https://artificialanalysis.ai/models/kimi-k2-7-code/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('A.X-K2', 'SK Telecom', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'SK Telecom''s frontier reasoning model (A.X-K2) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 744, and a 262k context window.', 'Open-weights reasoning foundation architecture by SK Telecom supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/a-x-k2', 'Briefcase Elo: 744, Non-Hallucination: 69%, Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/a-x-k2', '[{"text":"A.X-K2 on Artificial Analysis","url":"https://artificialanalysis.ai/models/a-x-k2"},{"text":"A.X-K2 Providers","url":"https://artificialanalysis.ai/models/a-x-k2/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ring-2.6-1T', 'InclusionAI', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'InclusionAI''s frontier reasoning model (Ring-2.6-1T) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 663, and a 262k context window.', 'Open-weights reasoning foundation architecture by InclusionAI supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/ring-2-6-1t', 'Briefcase Elo: 663, Non-Hallucination: 15%, Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/ring-2-6-1t', '[{"text":"Ring-2.6-1T on Artificial Analysis","url":"https://artificialanalysis.ai/models/ring-2-6-1t"},{"text":"Ring-2.6-1T Providers","url":"https://artificialanalysis.ai/models/ring-2-6-1t/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral Medium 3.5', 'Mistral AI', 'Model', 'Research', 'Open Weights', 2026, '256k Context · Open Weights', 'Mistral''s frontier reasoning model (Mistral Medium 3.5) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 531, and a 256k context window.', 'Open-weights reasoning foundation architecture by Mistral AI supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/mistral-medium-3-5', 'Briefcase Elo: 531, AutomationBench: 9%, Non-Hallucination: 20%, Median Speed: 136 tok/s, Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/mistral-medium-3-5', '[{"text":"Mistral Medium 3.5 on Artificial Analysis","url":"https://artificialanalysis.ai/models/mistral-medium-3-5"},{"text":"Mistral Medium 3.5 Providers","url":"https://artificialanalysis.ai/models/mistral-medium-3-5/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ling 3.0 Tiny', 'InclusionAI', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'InclusionAI''s frontier reasoning model (Ling 3.0 Tiny) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 483, and a 262k context window.', 'Open-weights reasoning foundation architecture by InclusionAI supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/ling-3-0-tiny', 'Briefcase Elo: 483, Non-Hallucination: 13%, Median Speed: 171 tok/s, Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/ling-3-0-tiny', '[{"text":"Ling 3.0 Tiny on Artificial Analysis","url":"https://artificialanalysis.ai/models/ling-3-0-tiny"},{"text":"Ling 3.0 Tiny Providers","url":"https://artificialanalysis.ai/models/ling-3-0-tiny/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 3.1 Pro Preview', 'Google DeepMind', 'Model', 'Research', 'Proprietary', 2026, '1M Context · Proprietary', 'Gemini 3.1 Pro Preview is Google’s frontier reasoning model, delivering enhanced software engineering performance, improved agentic reliability, and more efficient token usage across complex workflows.', 'Proprietary reasoning foundation architecture by Google DeepMind supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gemini-3-1-pro-preview', 'Context Window: 1049k Context, Briefcase Elo: 466, Available via OpenRouter API', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/gemini-3-1-pro-preview', '[{"text":"Gemini 3.1 Pro Preview on Artificial Analysis","url":"https://artificialanalysis.ai/models/gemini-3-1-pro-preview"},{"text":"Gemini 3.1 Pro Preview Providers","url":"https://artificialanalysis.ai/models/gemini-3-1-pro-preview/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 Coder Next', 'Alibaba (Qwen)', 'Model', 'AI Coding', 'Open Weights', 2026, '256k Context · Open Weights', 'Alibaba''s frontier foundation model (Qwen3 Coder Next) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 414, and a 256k context window.', 'Open-weights foundation architecture by Alibaba (Qwen) supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/qwen3-coder-next', 'Context Window: 262k Context, Briefcase Elo: 414, Available via OpenRouter API', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/qwen3-coder-next', '[{"text":"Qwen3 Coder Next on Artificial Analysis","url":"https://artificialanalysis.ai/models/qwen3-coder-next"},{"text":"Qwen3 Coder Next Providers","url":"https://artificialanalysis.ai/models/qwen3-coder-next/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mercury 2.5', 'Inception', 'Model', 'Research', 'Proprietary', 2026, '260k Context · Proprietary', 'Inception''s frontier reasoning model (Mercury 2.5) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 387, and a 260k context window.', 'Proprietary reasoning foundation architecture by Inception supporting a 260k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/mercury-2-5', 'Briefcase Elo: 387, Median Speed: 339 tok/s, Context Window: 260k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/mercury-2-5', '[{"text":"Mercury 2.5 on Artificial Analysis","url":"https://artificialanalysis.ai/models/mercury-2-5"},{"text":"Mercury 2.5 Providers","url":"https://artificialanalysis.ai/models/mercury-2-5/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemma 4 31B', 'Google DeepMind', 'Model', 'Research', 'Open Weights', 2026, '256k Context · Open Weights', 'Google''s frontier reasoning model (Gemma 4 31B (Reasoning)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 378, and a 256k context window.', 'Open-weights reasoning foundation architecture by Google DeepMind supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gemma-4-31b', 'Briefcase Elo: 378, AutomationBench: 9%, Non-Hallucination: 14%, Median Speed: 35 tok/s, Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/gemma-4-31b', '[{"text":"Gemma 4 31B on Artificial Analysis","url":"https://artificialanalysis.ai/models/gemma-4-31b"},{"text":"Gemma 4 31B Providers","url":"https://artificialanalysis.ai/models/gemma-4-31b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemma 4 26B A4B', 'Google DeepMind', 'Model', 'Research', 'Open Weights', 2026, '256k Context · Open Weights', 'Google''s frontier reasoning model (Gemma 4 26B A4B (Reasoning)) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 327, and a 256k context window.', 'Open-weights reasoning foundation architecture by Google DeepMind supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gemma-4-26b-a4b', 'Briefcase Elo: 327, AutomationBench: 4%, Non-Hallucination: 14%, Median Speed: 119 tok/s, Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/gemma-4-26b-a4b', '[{"text":"Gemma 4 26B A4B on Artificial Analysis","url":"https://artificialanalysis.ai/models/gemma-4-26b-a4b"},{"text":"Gemma 4 26B A4B Providers","url":"https://artificialanalysis.ai/models/gemma-4-26b-a4b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Granite 4.2 8B', 'IBM', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Weights', 'Granite 4.2 8B is a dense reasoning model from IBM. It is suited for mathematics, code generation, multilingual dialogue, and agentic workflows that need multi-step reasoning.', 'Open-weights reasoning foundation architecture by IBM supporting a 131k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/granite-4-2-8b', 'Briefcase Elo: 319, Non-Hallucination: 68%, Median Speed: 46 tok/s, Context Window: 131k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/granite-4-2-8b', '[{"text":"Granite 4.2 8B on Artificial Analysis","url":"https://artificialanalysis.ai/models/granite-4-2-8b"},{"text":"Granite 4.2 8B Providers","url":"https://artificialanalysis.ai/models/granite-4-2-8b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Trinity Large Thinking', 'Arcee AI', 'Model', 'Research', 'Open Weights', 2026, '512k Context · Open Weights', 'Arcee AI''s frontier reasoning model (Trinity Large Thinking) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 267, and a 512k context window.', 'Open-weights reasoning foundation architecture by Arcee AI supporting a 512k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/trinity-large-thinking', 'Briefcase Elo: 267, Context Window: 512k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/trinity-large-thinking', '[{"text":"Trinity Large Thinking on Artificial Analysis","url":"https://artificialanalysis.ai/models/trinity-large-thinking"},{"text":"Trinity Large Thinking Providers","url":"https://artificialanalysis.ai/models/trinity-large-thinking/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Celeris-1', 'Celeris', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Proprietary', 'Celeris''s frontier foundation model (Celeris-1) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 161, and a 131k context window.', 'Proprietary foundation architecture by Celeris supporting a 131k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/celeris-1', 'Briefcase Elo: 161, Median Speed: 772 tok/s, Context Window: 131k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/celeris-1', '[{"text":"Celeris-1 on Artificial Analysis","url":"https://artificialanalysis.ai/models/celeris-1"},{"text":"Celeris-1 Providers","url":"https://artificialanalysis.ai/models/celeris-1/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ministral 3 14B', 'Mistral AI', 'Model', 'NLP', 'Open Weights', 2026, '256k Context · Open Weights', 'Mistral''s frontier foundation model (Ministral 3 14B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 140, and a 256k context window.', 'Open-weights foundation architecture by Mistral AI supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/ministral-3-14b', 'Briefcase Elo: 140, Median Speed: 65 tok/s, Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/ministral-3-14b', '[{"text":"Ministral 3 14B on Artificial Analysis","url":"https://artificialanalysis.ai/models/ministral-3-14b"},{"text":"Ministral 3 14B Providers","url":"https://artificialanalysis.ai/models/ministral-3-14b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ministral 3 8B', 'Mistral AI', 'Model', 'NLP', 'Open Weights', 2026, '256k Context · Open Weights', 'Mistral''s frontier foundation model (Ministral 3 8B) evaluated on the Artificial Analysis benchmark index with a Briefcase Elo of 88, and a 256k context window.', 'Open-weights foundation architecture by Mistral AI supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/ministral-3-8b', 'Briefcase Elo: 88, Median Speed: 84 tok/s, Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/ministral-3-8b', '[{"text":"Ministral 3 8B on Artificial Analysis","url":"https://artificialanalysis.ai/models/ministral-3-8b"},{"text":"Ministral 3 8B Providers","url":"https://artificialanalysis.ai/models/ministral-3-8b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NVIDIA Nemotron Nano 12B v2 VL', 'NVIDIA', 'Model', 'Multimodal', 'Open Weights', 2026, '128k Context · Open Weights', 'NVIDIA''s frontier reasoning model (NVIDIA Nemotron Nano 12B v2 VL (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by NVIDIA supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/nvidia-nemotron-nano-12b-v2-vl', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/nvidia-nemotron-nano-12b-v2-vl', '[{"text":"NVIDIA Nemotron Nano 12B v2 VL on Artificial Analysis","url":"https://artificialanalysis.ai/models/nvidia-nemotron-nano-12b-v2-vl"},{"text":"NVIDIA Nemotron Nano 12B v2 VL Providers","url":"https://artificialanalysis.ai/models/nvidia-nemotron-nano-12b-v2-vl/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.5 Omni Flash', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '256k Context · Proprietary', 'Alibaba''s frontier foundation model (Qwen3.5 Omni Flash) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Proprietary foundation architecture by Alibaba (Qwen) supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/qwen3-5-omni-flash', 'Median Speed: 23 tok/s, Context Window: 256k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/qwen3-5-omni-flash', '[{"text":"Qwen3.5 Omni Flash on Artificial Analysis","url":"https://artificialanalysis.ai/models/qwen3-5-omni-flash"},{"text":"Qwen3.5 Omni Flash Providers","url":"https://artificialanalysis.ai/models/qwen3-5-omni-flash/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Magistral Small 1.2', 'Mistral AI', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Mistral''s frontier reasoning model (Magistral Small 1.2) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by Mistral AI supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/magistral-small-2509', 'Median Speed: 86 tok/s, Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/magistral-small-2509', '[{"text":"Magistral Small 1.2 on Artificial Analysis","url":"https://artificialanalysis.ai/models/magistral-small-2509"},{"text":"Magistral Small 1.2 Providers","url":"https://artificialanalysis.ai/models/magistral-small-2509/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemma 4 E2B', 'Google DeepMind', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Google''s frontier foundation model (Gemma 4 E2B (Non-reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights foundation architecture by Google DeepMind supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gemma-4-e2b', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/gemma-4-e2b', '[{"text":"Gemma 4 E2B on Artificial Analysis","url":"https://artificialanalysis.ai/models/gemma-4-e2b"},{"text":"Gemma 4 E2B Providers","url":"https://artificialanalysis.ai/models/gemma-4-e2b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sarvam 30B', 'Sarvam', 'Model', 'Research', 'Open Weights', 2026, '66k Context · Open Weights', 'Sarvam''s frontier reasoning model (Sarvam 30B (High)) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights reasoning foundation architecture by Sarvam supporting a 66k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/sarvam-30b', 'Context Window: 66k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/sarvam-30b', '[{"text":"Sarvam 30B on Artificial Analysis","url":"https://artificialanalysis.ai/models/sarvam-30b"},{"text":"Sarvam 30B Providers","url":"https://artificialanalysis.ai/models/sarvam-30b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiniCPM5-1B', 'OpenBMB', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'OpenBMB''s frontier reasoning model (MiniCPM5-1B (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by OpenBMB supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/minicpm5-1b', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/minicpm5-1b', '[{"text":"MiniCPM5-1B on Artificial Analysis","url":"https://artificialanalysis.ai/models/minicpm5-1b"},{"text":"MiniCPM5-1B Providers","url":"https://artificialanalysis.ai/models/minicpm5-1b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Jamba 1.7 Large', 'AI21 Labs', 'Model', 'NLP', 'Open Weights', 2026, '256k Context · Open Weights', 'AI21 Labs''s frontier foundation model (Jamba 1.7 Large) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Open-weights foundation architecture by AI21 Labs supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/jamba-1-7-large', 'Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/jamba-1-7-large', '[{"text":"Jamba 1.7 Large on Artificial Analysis","url":"https://artificialanalysis.ai/models/jamba-1-7-large"},{"text":"Jamba 1.7 Large Providers","url":"https://artificialanalysis.ai/models/jamba-1-7-large/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Solar Open2 250B', 'Upstage', 'Model', 'Research', 'Open Weights', 2026, '1M Context · Open Weights', 'Upstage''s frontier reasoning model (Solar Open2 250B) evaluated on the Artificial Analysis benchmark index with a 1M context window.', 'Open-weights reasoning foundation architecture by Upstage supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/solar-open2-250b', 'Context Window: 1M', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/solar-open2-250b', '[{"text":"Solar Open2 250B on Artificial Analysis","url":"https://artificialanalysis.ai/models/solar-open2-250b"},{"text":"Solar Open2 250B Providers","url":"https://artificialanalysis.ai/models/solar-open2-250b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Tiny Aya Global', 'Cohere', 'Model', 'NLP', 'Open Weights', 2026, '8k Context · Open Weights', 'Cohere''s frontier foundation model (Tiny Aya Global) evaluated on the Artificial Analysis benchmark index with a 8k context window.', 'Open-weights foundation architecture by Cohere supporting a 8k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/tiny-aya-global', 'Median Speed: 128 tok/s, Context Window: 8k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/tiny-aya-global', '[{"text":"Tiny Aya Global on Artificial Analysis","url":"https://artificialanalysis.ai/models/tiny-aya-global"},{"text":"Tiny Aya Global Providers","url":"https://artificialanalysis.ai/models/tiny-aya-global/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Exaone 4.0 1.2B', 'LG AI Research', 'Model', 'Research', 'Open Weights', 2026, '64k Context · Open Weights', 'LG AI Research''s frontier foundation model (Exaone 4.0 1.2B (Non-reasoning)) evaluated on the Artificial Analysis benchmark index with a 64k context window.', 'Open-weights foundation architecture by LG AI Research supporting a 64k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/exaone-4-0-1-2b', 'Context Window: 64k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/exaone-4-0-1-2b', '[{"text":"Exaone 4.0 1.2B on Artificial Analysis","url":"https://artificialanalysis.ai/models/exaone-4-0-1-2b"},{"text":"Exaone 4.0 1.2B Providers","url":"https://artificialanalysis.ai/models/exaone-4-0-1-2b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hermes 4 - Llama-3.1 405B', 'Nous Research', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Nous Research''s frontier reasoning model (Hermes 4 - Llama-3.1 405B (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by Nous Research supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/hermes-4-llama-3-1-405b', 'Median Speed: 34 tok/s, Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/hermes-4-llama-3-1-405b', '[{"text":"Hermes 4 - Llama-3.1 405B on Artificial Analysis","url":"https://artificialanalysis.ai/models/hermes-4-llama-3-1-405b"},{"text":"Hermes 4 - Llama-3.1 405B Providers","url":"https://artificialanalysis.ai/models/hermes-4-llama-3-1-405b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Inkling Interaction', 'Thinking Machines', 'Model', 'NLP', 'Proprietary', 2026, '311k Context · Proprietary', 'Thinking Machines''s frontier foundation model (Inkling Interaction) evaluated on the Artificial Analysis benchmark index with a 311k context window.', 'Proprietary foundation architecture by Thinking Machines supporting a 311k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/inkling-interaction', 'Context Window: 311k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/inkling-interaction', '[{"text":"Inkling Interaction on Artificial Analysis","url":"https://artificialanalysis.ai/models/inkling-interaction"},{"text":"Inkling Interaction Providers","url":"https://artificialanalysis.ai/models/inkling-interaction/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Magistral Medium 1.2', 'Mistral AI', 'Model', 'Research', 'Proprietary', 2026, '128k Context · Proprietary', 'Mistral''s frontier reasoning model (Magistral Medium 1.2) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Proprietary reasoning foundation architecture by Mistral AI supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/magistral-medium-2509', 'Context Window: 128k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/magistral-medium-2509', '[{"text":"Magistral Medium 1.2 on Artificial Analysis","url":"https://artificialanalysis.ai/models/magistral-medium-2509"},{"text":"Magistral Medium 1.2 Providers","url":"https://artificialanalysis.ai/models/magistral-medium-2509/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Apertus 8B Instruct', 'Swiss AI Initiative', 'Model', 'NLP', 'Open Weights', 2026, '66k Context · Open Weights', 'Swiss AI Initiative''s frontier foundation model (Apertus 8B Instruct) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights foundation architecture by Swiss AI Initiative supporting a 66k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/apertus-8b-instruct', 'Context Window: 66k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/apertus-8b-instruct', '[{"text":"Apertus 8B Instruct on Artificial Analysis","url":"https://artificialanalysis.ai/models/apertus-8b-instruct"},{"text":"Apertus 8B Instruct Providers","url":"https://artificialanalysis.ai/models/apertus-8b-instruct/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MAI Code 2.1', 'Microsoft', 'Model', 'AI Coding', 'Proprietary', 2026, '922k Context · Proprietary', 'Microsoft''s frontier reasoning model (MAI Code 2.1 (Max)) evaluated on the Artificial Analysis benchmark index with a 922k context window.', 'Proprietary reasoning foundation architecture by Microsoft supporting a 922k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/mai-code-2-1', 'Context Window: 922k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/mai-code-2-1', '[{"text":"MAI Code 2.1 on Artificial Analysis","url":"https://artificialanalysis.ai/models/mai-code-2-1"},{"text":"MAI Code 2.1 Providers","url":"https://artificialanalysis.ai/models/mai-code-2-1/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nemotron 3 Nano Omni 30B A3B Reasoning', 'NVIDIA', 'Model', 'Multimodal', 'Open Weights', 2026, '256k Context · Open Weights', 'NVIDIA''s frontier reasoning model (Nemotron 3 Nano Omni 30B A3B Reasoning) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Open-weights reasoning foundation architecture by NVIDIA supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/nemotron-3-nano-omni-30b-a3b', 'Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/nemotron-3-nano-omni-30b-a3b', '[{"text":"Nemotron 3 Nano Omni 30B A3B Reasoning on Artificial Analysis","url":"https://artificialanalysis.ai/models/nemotron-3-nano-omni-30b-a3b"},{"text":"Nemotron 3 Nano Omni 30B A3B Reasoning Providers","url":"https://artificialanalysis.ai/models/nemotron-3-nano-omni-30b-a3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Olmo 3 7B Instruct', 'Allen Institute for AI', 'Model', 'NLP', 'Open Weights', 2026, '66k Context · Open Weights', 'Allen Institute for AI''s frontier foundation model (Olmo 3 7B Instruct) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights foundation architecture by Allen Institute for AI supporting a 66k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/olmo-3-7b-instruct', 'Context Window: 66k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/olmo-3-7b-instruct', '[{"text":"Olmo 3 7B Instruct on Artificial Analysis","url":"https://artificialanalysis.ai/models/olmo-3-7b-instruct"},{"text":"Olmo 3 7B Instruct Providers","url":"https://artificialanalysis.ai/models/olmo-3-7b-instruct/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-6 Sol', 'OpenAI', 'Model', 'Research', 'Proprietary', 2026, '1M Context · Proprietary', 'GPT-6 Sol is the cost-efficient high-end model in OpenAI''s GPT-6 series, positioned below the flagship GPT-6 Astra and above the fast GPT-6 Luna tier.', 'Proprietary reasoning foundation architecture by OpenAI supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gpt-6-sol-daybreak-blue', 'Context Window: 1050k Context, Available via OpenRouter API', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/gpt-6-sol-daybreak-blue', '[{"text":"GPT-6 Sol on Artificial Analysis","url":"https://artificialanalysis.ai/models/gpt-6-sol-daybreak-blue"},{"text":"GPT-6 Sol Providers","url":"https://artificialanalysis.ai/models/gpt-6-sol-daybreak-blue/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Olmo 3.1 32B Instruct', 'Allen Institute for AI', 'Model', 'NLP', 'Open Weights', 2026, '66k Context · Open Weights', 'Allen Institute for AI''s frontier foundation model (Olmo 3.1 32B Instruct) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights foundation architecture by Allen Institute for AI supporting a 66k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/olmo-3-1-32b-instruct', 'Context Window: 66k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/olmo-3-1-32b-instruct', '[{"text":"Olmo 3.1 32B Instruct on Artificial Analysis","url":"https://artificialanalysis.ai/models/olmo-3-1-32b-instruct"},{"text":"Olmo 3.1 32B Instruct Providers","url":"https://artificialanalysis.ai/models/olmo-3-1-32b-instruct/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nemotron Cascade 2 30B A3B', 'NVIDIA', 'Model', 'Research', 'Open Weights', 2026, '1M Context · Open Weights', 'NVIDIA''s frontier reasoning model (Nemotron Cascade 2 30B A3B) evaluated on the Artificial Analysis benchmark index with a 1M context window.', 'Open-weights reasoning foundation architecture by NVIDIA supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/nemotron-cascade-2-30b-a3b', 'Context Window: 1M', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/nemotron-cascade-2-30b-a3b', '[{"text":"Nemotron Cascade 2 30B A3B on Artificial Analysis","url":"https://artificialanalysis.ai/models/nemotron-cascade-2-30b-a3b"},{"text":"Nemotron Cascade 2 30B A3B Providers","url":"https://artificialanalysis.ai/models/nemotron-cascade-2-30b-a3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('R1 1776', 'Perplexity', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Perplexity''s frontier reasoning model (R1 1776) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by Perplexity supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/r1-1776', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/r1-1776', '[{"text":"R1 1776 on Artificial Analysis","url":"https://artificialanalysis.ai/models/r1-1776"},{"text":"R1 1776 Providers","url":"https://artificialanalysis.ai/models/r1-1776/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('K2 Horizon 0.9B', 'Institute of Foundation Models', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Weights', 'Institute of Foundation Models''s frontier reasoning model (K2 Horizon 0.9B) evaluated on the Artificial Analysis benchmark index with a 131k context window.', 'Open-weights reasoning foundation architecture by Institute of Foundation Models supporting a 131k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/k2-horizon-0-9b', 'Non-Hallucination: 27%, Context Window: 131k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/k2-horizon-0-9b', '[{"text":"K2 Horizon 0.9B on Artificial Analysis","url":"https://artificialanalysis.ai/models/k2-horizon-0-9b"},{"text":"K2 Horizon 0.9B Providers","url":"https://artificialanalysis.ai/models/k2-horizon-0-9b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NVIDIA Nemotron 3 Nano 4B', 'NVIDIA', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'NVIDIA''s frontier reasoning model (NVIDIA Nemotron 3 Nano 4B) evaluated on the Artificial Analysis benchmark index with a 262k context window.', 'Open-weights reasoning foundation architecture by NVIDIA supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/nvidia-nemotron-3-nano-4b', 'Non-Hallucination: 11%, Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/nvidia-nemotron-3-nano-4b', '[{"text":"NVIDIA Nemotron 3 Nano 4B on Artificial Analysis","url":"https://artificialanalysis.ai/models/nvidia-nemotron-3-nano-4b"},{"text":"NVIDIA Nemotron 3 Nano 4B Providers","url":"https://artificialanalysis.ai/models/nvidia-nemotron-3-nano-4b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Phi-4 Mini Instruct', 'Microsoft', 'Model', 'NLP', 'Open Weights', 2026, '128k Context · Open Weights', 'Microsoft''s frontier foundation model (Phi-4 Mini Instruct) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights foundation architecture by Microsoft supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/phi-4-mini', 'Median Speed: 11 tok/s, Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/phi-4-mini', '[{"text":"Phi-4 Mini Instruct on Artificial Analysis","url":"https://artificialanalysis.ai/models/phi-4-mini"},{"text":"Phi-4 Mini Instruct Providers","url":"https://artificialanalysis.ai/models/phi-4-mini/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 3 Deep Think', 'Google DeepMind', 'Model', 'Research', 'Proprietary', 2026, '128k Context · Proprietary', 'Google''s frontier reasoning model (Gemini 3 Deep Think) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Proprietary reasoning foundation architecture by Google DeepMind supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gemini-3-deep-think', 'Context Window: 128k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/gemini-3-deep-think', '[{"text":"Gemini 3 Deep Think on Artificial Analysis","url":"https://artificialanalysis.ai/models/gemini-3-deep-think"},{"text":"Gemini 3 Deep Think Providers","url":"https://artificialanalysis.ai/models/gemini-3-deep-think/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('ERNIE 5.0 Thinking Preview', 'Baidu', 'Model', 'Research', 'Proprietary', 2026, '128k Context · Proprietary', 'Baidu''s frontier reasoning model (ERNIE 5.0 Thinking Preview) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Proprietary reasoning foundation architecture by Baidu supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/ernie-5-0-thinking-preview', 'Context Window: 128k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/ernie-5-0-thinking-preview', '[{"text":"ERNIE 5.0 Thinking Preview on Artificial Analysis","url":"https://artificialanalysis.ai/models/ernie-5-0-thinking-preview"},{"text":"ERNIE 5.0 Thinking Preview Providers","url":"https://artificialanalysis.ai/models/ernie-5-0-thinking-preview/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Granite 4.0 H 350M', 'IBM', 'Model', 'NLP', 'Open Weights', 2026, '33k Context · Open Weights', 'IBM''s frontier foundation model (Granite 4.0 H 350M) evaluated on the Artificial Analysis benchmark index with a 33k context window.', 'Open-weights foundation architecture by IBM supporting a 33k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/granite-4-0-h-350m', 'Context Window: 33k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/granite-4-0-h-350m', '[{"text":"Granite 4.0 H 350M on Artificial Analysis","url":"https://artificialanalysis.ai/models/granite-4-0-h-350m"},{"text":"Granite 4.0 H 350M Providers","url":"https://artificialanalysis.ai/models/granite-4-0-h-350m/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Apriel-v1.6-15B-Thinker', 'ServiceNow', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'ServiceNow''s frontier reasoning model (Apriel-v1.6-15B-Thinker) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by ServiceNow supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/apriel-v1-6-15b-thinker', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/apriel-v1-6-15b-thinker', '[{"text":"Apriel-v1.6-15B-Thinker on Artificial Analysis","url":"https://artificialanalysis.ai/models/apriel-v1-6-15b-thinker"},{"text":"Apriel-v1.6-15B-Thinker Providers","url":"https://artificialanalysis.ai/models/apriel-v1-6-15b-thinker/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepHermes 3 - Mistral 24B Preview', 'Nous Research', 'Model', 'Research', 'Open Weights', 2026, '32k Context · Open Weights', 'Nous Research''s frontier foundation model (DeepHermes 3 - Mistral 24B Preview (Non-reasoning)) evaluated on the Artificial Analysis benchmark index with a 32k context window.', 'Open-weights foundation architecture by Nous Research supporting a 32k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/deephermes-3-mistral-24b-preview', 'Context Window: 32k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/deephermes-3-mistral-24b-preview', '[{"text":"DeepHermes 3 - Mistral 24B Preview on Artificial Analysis","url":"https://artificialanalysis.ai/models/deephermes-3-mistral-24b-preview"},{"text":"DeepHermes 3 - Mistral 24B Preview Providers","url":"https://artificialanalysis.ai/models/deephermes-3-mistral-24b-preview/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Step3 VL 10B', 'StepFun', 'Model', 'Multimodal', 'Open Weights', 2026, '66k Context · Open Weights', 'StepFun''s frontier reasoning model (Step3 VL 10B) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights reasoning foundation architecture by StepFun supporting a 66k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/step3-vl-10b', 'Context Window: 66k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/step3-vl-10b', '[{"text":"Step3 VL 10B on Artificial Analysis","url":"https://artificialanalysis.ai/models/step3-vl-10b"},{"text":"Step3 VL 10B Providers","url":"https://artificialanalysis.ai/models/step3-vl-10b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('ERNIE 4.5 300B A47B', 'Baidu', 'Model', 'NLP', 'Open Weights', 2026, '131k Context · Open Weights', 'Baidu''s frontier foundation model (ERNIE 4.5 300B A47B) evaluated on the Artificial Analysis benchmark index with a 131k context window.', 'Open-weights foundation architecture by Baidu supporting a 131k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/ernie-4-5-300b-a47b', 'Context Window: 131k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/ernie-4-5-300b-a47b', '[{"text":"ERNIE 4.5 300B A47B on Artificial Analysis","url":"https://artificialanalysis.ai/models/ernie-4-5-300b-a47b"},{"text":"ERNIE 4.5 300B A47B Providers","url":"https://artificialanalysis.ai/models/ernie-4-5-300b-a47b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Molmo 7B-D', 'Allen Institute for AI', 'Model', 'NLP', 'Open Weights', 2026, '4k Context · Open Weights', 'Allen Institute for AI''s frontier foundation model (Molmo 7B-D) evaluated on the Artificial Analysis benchmark index with a 4k context window.', 'Open-weights foundation architecture by Allen Institute for AI supporting a 4k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/molmo-7b-d', 'Context Window: 4k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/molmo-7b-d', '[{"text":"Molmo 7B-D on Artificial Analysis","url":"https://artificialanalysis.ai/models/molmo-7b-d"},{"text":"Molmo 7B-D Providers","url":"https://artificialanalysis.ai/models/molmo-7b-d/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Jamba 1.7 Mini', 'AI21 Labs', 'Model', 'NLP', 'Open Weights', 2026, '258k Context · Open Weights', 'AI21 Labs''s frontier foundation model (Jamba 1.7 Mini) evaluated on the Artificial Analysis benchmark index with a 258k context window.', 'Open-weights foundation architecture by AI21 Labs supporting a 258k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/jamba-1-7-mini', 'Context Window: 258k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/jamba-1-7-mini', '[{"text":"Jamba 1.7 Mini on Artificial Analysis","url":"https://artificialanalysis.ai/models/jamba-1-7-mini"},{"text":"Jamba 1.7 Mini Providers","url":"https://artificialanalysis.ai/models/jamba-1-7-mini/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepHermes 3 - Llama-3.1 8B Preview', 'Nous Research', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Nous Research''s frontier foundation model (DeepHermes 3 - Llama-3.1 8B Preview (Non-reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights foundation architecture by Nous Research supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/deephermes-3-llama-3-1-8b-preview', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/deephermes-3-llama-3-1-8b-preview', '[{"text":"DeepHermes 3 - Llama-3.1 8B Preview on Artificial Analysis","url":"https://artificialanalysis.ai/models/deephermes-3-llama-3-1-8b-preview"},{"text":"DeepHermes 3 - Llama-3.1 8B Preview Providers","url":"https://artificialanalysis.ai/models/deephermes-3-llama-3-1-8b-preview/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 Omni 30B A3B', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Open Weights', 2026, '66k Context · Open Weights', 'Alibaba''s frontier reasoning model (Qwen3 Omni 30B A3B (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 66k context window.', 'Open-weights reasoning foundation architecture by Alibaba (Qwen) supporting a 66k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/qwen3-omni-30b-a3b', 'Median Speed: 85 tok/s, Context Window: 66k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/qwen3-omni-30b-a3b', '[{"text":"Qwen3 Omni 30B A3B on Artificial Analysis","url":"https://artificialanalysis.ai/models/qwen3-omni-30b-a3b"},{"text":"Qwen3 Omni 30B A3B Providers","url":"https://artificialanalysis.ai/models/qwen3-omni-30b-a3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('G9v3-39A5B', 'AI9Stars', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Weights', 'AI9Stars''s frontier reasoning model (G9v3-39A5B) evaluated on the Artificial Analysis benchmark index with a 131k context window.', 'Open-weights reasoning foundation architecture by AI9Stars supporting a 131k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/g9v3-39a5b', 'Context Window: 131k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/g9v3-39a5b', '[{"text":"G9v3-39A5B on Artificial Analysis","url":"https://artificialanalysis.ai/models/g9v3-39a5b"},{"text":"G9v3-39A5B Providers","url":"https://artificialanalysis.ai/models/g9v3-39a5b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DiffusionGemma 26B A4B', 'Google DeepMind', 'Model', 'Image Generation', 'Open Weights', 2026, '256k Context · Open Weights', 'Google''s frontier reasoning model (DiffusionGemma 26B A4B) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Open-weights reasoning foundation architecture by Google DeepMind supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/diffusiongemma-26b-a4b', 'Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/diffusiongemma-26b-a4b', '[{"text":"DiffusionGemma 26B A4B on Artificial Analysis","url":"https://artificialanalysis.ai/models/diffusiongemma-26b-a4b"},{"text":"DiffusionGemma 26B A4B Providers","url":"https://artificialanalysis.ai/models/diffusiongemma-26b-a4b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Falcon-H1R-7B', 'Technology Innovation Institute (TII)', 'Model', 'Research', 'Open Weights', 2026, '256k Context · Open Weights', 'TII UAE''s frontier reasoning model (Falcon-H1R-7B) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Open-weights reasoning foundation architecture by Technology Innovation Institute (TII) supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/falcon-h1r-7b', 'Context Window: 256k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/falcon-h1r-7b', '[{"text":"Falcon-H1R-7B on Artificial Analysis","url":"https://artificialanalysis.ai/models/falcon-h1r-7b"},{"text":"Falcon-H1R-7B Providers","url":"https://artificialanalysis.ai/models/falcon-h1r-7b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 Next 80B A3B', 'Alibaba (Qwen)', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'Alibaba''s frontier reasoning model (Qwen3 Next 80B A3B (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 262k context window.', 'Open-weights reasoning foundation architecture by Alibaba (Qwen) supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/qwen3-next-80b-a3b', 'Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/qwen3-next-80b-a3b', '[{"text":"Qwen3 Next 80B A3B on Artificial Analysis","url":"https://artificialanalysis.ai/models/qwen3-next-80b-a3b"},{"text":"Qwen3 Next 80B A3B Providers","url":"https://artificialanalysis.ai/models/qwen3-next-80b-a3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('gpt-oss-120b', 'OpenAI', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Open Weights', 'gpt-oss-120b is an open-weight, 117B-parameter Mixture-of-Experts (MoE) language model from OpenAI designed for high-reasoning, agentic, and general-purpose production use cases.', 'Open-weights reasoning foundation architecture by OpenAI supporting a 131k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gpt-oss-120b', 'Context Window: 131k Context, Available via OpenRouter API', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/gpt-oss-120b', '[{"text":"gpt-oss-120b on Artificial Analysis","url":"https://artificialanalysis.ai/models/gpt-oss-120b"},{"text":"gpt-oss-120b Providers","url":"https://artificialanalysis.ai/models/gpt-oss-120b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Llama 3.1 Nemotron Ultra 253B v1', 'NVIDIA', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'NVIDIA''s frontier reasoning model (Llama 3.1 Nemotron Ultra 253B v1 (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by NVIDIA supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/llama-3-1-nemotron-ultra-253b-v1', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/llama-3-1-nemotron-ultra-253b-v1', '[{"text":"Llama 3.1 Nemotron Ultra 253B v1 on Artificial Analysis","url":"https://artificialanalysis.ai/models/llama-3-1-nemotron-ultra-253b-v1"},{"text":"Llama 3.1 Nemotron Ultra 253B v1 Providers","url":"https://artificialanalysis.ai/models/llama-3-1-nemotron-ultra-253b-v1/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Granite 4.0 H 1B', 'IBM', 'Model', 'NLP', 'Open Weights', 2026, '128k Context · Open Weights', 'IBM''s frontier foundation model (Granite 4.0 H 1B) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights foundation architecture by IBM supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/granite-4-0-h-nano-1b', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/granite-4-0-h-nano-1b', '[{"text":"Granite 4.0 H 1B on Artificial Analysis","url":"https://artificialanalysis.ai/models/granite-4-0-h-nano-1b"},{"text":"Granite 4.0 H 1B Providers","url":"https://artificialanalysis.ai/models/granite-4-0-h-nano-1b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Reka Flash 3', 'Reka AI', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Reka Flash 3 is a general-purpose, instruction-tuned large language model with 21 billion parameters, developed by Reka. It excels at general chat, coding tasks, instruction-following, and function calling.', 'Open-weights reasoning foundation architecture by Reka AI supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/reka-flash-3', 'Context Window: 66k Context, Available via OpenRouter API', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/reka-flash-3', '[{"text":"Reka Flash 3 on Artificial Analysis","url":"https://artificialanalysis.ai/models/reka-flash-3"},{"text":"Reka Flash 3 Providers","url":"https://artificialanalysis.ai/models/reka-flash-3/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LFM2.5-2.6B', 'Liquid AI', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Liquid AI''s frontier reasoning model (LFM2.5-2.6B) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by Liquid AI supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/lfm2-5-2-6b', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/lfm2-5-2-6b', '[{"text":"LFM2.5-2.6B on Artificial Analysis","url":"https://artificialanalysis.ai/models/lfm2-5-2-6b"},{"text":"LFM2.5-2.6B Providers","url":"https://artificialanalysis.ai/models/lfm2-5-2-6b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LFM2.5-8B-A1B', 'Liquid AI', 'Model', 'Research', 'Open Weights', 2026, '33k Context · Open Weights', 'Liquid AI''s frontier reasoning model (LFM2.5-8B-A1B) evaluated on the Artificial Analysis benchmark index with a 33k context window.', 'Open-weights reasoning foundation architecture by Liquid AI supporting a 33k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/lfm2-5-8b-a1b', 'Context Window: 33k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/lfm2-5-8b-a1b', '[{"text":"LFM2.5-8B-A1B on Artificial Analysis","url":"https://artificialanalysis.ai/models/lfm2-5-8b-a1b"},{"text":"LFM2.5-8B-A1B Providers","url":"https://artificialanalysis.ai/models/lfm2-5-8b-a1b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.5 Pro', 'OpenAI', 'Model', 'Research', 'Proprietary', 2026, '922k Context · Proprietary', 'OpenAI''s frontier reasoning model (GPT-5.5 Pro (Xhigh)) evaluated on the Artificial Analysis benchmark index with a 922k context window.', 'Proprietary reasoning foundation architecture by OpenAI supporting a 922k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/gpt-5-5-pro', 'Context Window: 1050k Context, Available via OpenRouter API', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/gpt-5-5-pro', '[{"text":"GPT-5.5 Pro on Artificial Analysis","url":"https://artificialanalysis.ai/models/gpt-5-5-pro"},{"text":"GPT-5.5 Pro Providers","url":"https://artificialanalysis.ai/models/gpt-5-5-pro/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nova Premier', 'Amazon Web Services', 'Model', 'NLP', 'Proprietary', 2026, '1M Context · Proprietary', 'Amazon''s frontier foundation model (Nova Premier) evaluated on the Artificial Analysis benchmark index with a 1M context window.', 'Proprietary foundation architecture by Amazon Web Services supporting a 1M context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/nova-premier', 'Context Window: 1M', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/nova-premier', '[{"text":"Nova Premier on Artificial Analysis","url":"https://artificialanalysis.ai/models/nova-premier"},{"text":"Nova Premier Providers","url":"https://artificialanalysis.ai/models/nova-premier/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Cogito v2.1', 'Deep Cogito', 'Model', 'Research', 'Open Weights', 2026, '128k Context · Open Weights', 'Deep Cogito''s frontier reasoning model (Cogito v2.1 (Reasoning)) evaluated on the Artificial Analysis benchmark index with a 128k context window.', 'Open-weights reasoning foundation architecture by Deep Cogito supporting a 128k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/cogito-v2-1', 'Context Window: 128k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/cogito-v2-1', '[{"text":"Cogito v2.1 on Artificial Analysis","url":"https://artificialanalysis.ai/models/cogito-v2-1"},{"text":"Cogito v2.1 Providers","url":"https://artificialanalysis.ai/models/cogito-v2-1/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Jamba Reasoning 3B', 'AI21 Labs', 'Model', 'Research', 'Open Weights', 2026, '262k Context · Open Weights', 'AI21 Labs''s frontier reasoning model (Jamba Reasoning 3B) evaluated on the Artificial Analysis benchmark index with a 262k context window.', 'Open-weights reasoning foundation architecture by AI21 Labs supporting a 262k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/jamba-reasoning-3b', 'Context Window: 262k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/jamba-reasoning-3b', '[{"text":"Jamba Reasoning 3B on Artificial Analysis","url":"https://artificialanalysis.ai/models/jamba-reasoning-3b"},{"text":"Jamba Reasoning 3B Providers","url":"https://artificialanalysis.ai/models/jamba-reasoning-3b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LFM2 24B A2B', 'Liquid AI', 'Model', 'NLP', 'Open Weights', 2026, '33k Context · Open Weights', 'Liquid AI''s frontier foundation model (LFM2 24B A2B) evaluated on the Artificial Analysis benchmark index with a 33k context window.', 'Open-weights foundation architecture by Liquid AI supporting a 33k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/lfm2-24b-a2b', 'Context Window: 33k', 'Large parameter weights require dedicated GPU VRAM or quantization for self-hosted deployment.', 'https://artificialanalysis.ai/models/lfm2-24b-a2b', '[{"text":"LFM2 24B A2B on Artificial Analysis","url":"https://artificialanalysis.ai/models/lfm2-24b-a2b"},{"text":"LFM2 24B A2B Providers","url":"https://artificialanalysis.ai/models/lfm2-24b-a2b/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('KAT Coder Pro V2', 'KwaiKAT', 'Model', 'AI Coding', 'Proprietary', 2026, '256k Context · Proprietary', 'KwaiKAT''s frontier foundation model (KAT Coder Pro V2) evaluated on the Artificial Analysis benchmark index with a 256k context window.', 'Proprietary foundation architecture by KwaiKAT supporting a 256k context window.', 'Explore benchmarks and inference providers on Artificial Analysis: https://artificialanalysis.ai/models/kat-coder-pro-v2', 'Context Window: 256k', 'Proprietary cloud API subject to provider pricing and rate limits.', 'https://artificialanalysis.ai/models/kat-coder-pro-v2', '[{"text":"KAT Coder Pro V2 on Artificial Analysis","url":"https://artificialanalysis.ai/models/kat-coder-pro-v2"},{"text":"KAT Coder Pro V2 Providers","url":"https://artificialanalysis.ai/models/kat-coder-pro-v2/providers"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Perceptron Mk1.5', 'Perceptron', 'Model', 'Multimodal', 'Proprietary', 2026, '37k Context · Available via API', 'Perceptron Mk1.5 is Perceptron''s embodied reasoning model for physical agents.', 'Foundation model (text+image+audio+video->text) hosted on OpenRouter with 37k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "perceptron/perceptron-mk1.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 37k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/perceptron/perceptron-mk1.5', '[{"text":"Perceptron Mk1.5 on OpenRouter","url":"https://openrouter.ai/perceptron/perceptron-mk1.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ember-1', 'Fireworks AI', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Ember-1 is a specialized reasoning model from Fireworks Research, built on Kimi K3.', 'Foundation model (text+image->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "fireworks/ember-1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/fireworks/ember-1', '[{"text":"Ember-1 on OpenRouter","url":"https://openrouter.ai/fireworks/ember-1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5.3 Prime', 'Zhipu AI (THUDM)', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'GLM-5.3-Prime is the high-speed variant of Z.ai''s GLM-5.3, inheriting its full capabilities while delivering 1.5–2× the output throughput through inference acceleration.', 'Foundation model (text->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5.3-prime",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-5.3-prime', '[{"text":"GLM 5.3 Prime on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5.3-prime"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.8 Max Prime', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen3.8 Max Prime is a higher-throughput variant of Qwen3.8 Max from Alibaba''s Qwen team, served as a separate SKU at a higher price point.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.8-max-prime",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.8-max-prime', '[{"text":"Qwen3.8 Max Prime on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.8-max-prime"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Aion 3.5 Mini', 'AionLabs', 'Model', 'NLP', 'Proprietary', 2026, '262k Context · Available via API', 'Aion 3.5 Mini is a multi-model roleplaying and storytelling system from AionLabs, built on the GLM family of models.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "aion-labs/aion-3.5-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/aion-labs/aion-3.5-mini', '[{"text":"Aion 3.5 Mini on OpenRouter","url":"https://openrouter.ai/aion-labs/aion-3.5-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Aion 3.5', 'AionLabs', 'Model', 'NLP', 'Proprietary', 2026, '262k Context · Available via API', 'Aion 3.5 is a multi-model roleplaying and storytelling system from AionLabs, built on the GLM family of models.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "aion-labs/aion-3.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/aion-labs/aion-3.5', '[{"text":"Aion 3.5 on OpenRouter","url":"https://openrouter.ai/aion-labs/aion-3.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiMo-V2.6-Pro-UltraSpeed', 'Xiaomi (MiMo)', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'MiMo-V2.6-Pro-UltraSpeed is the fast speed edition of Xiaomi''s flagship foundation model, MiMo-V2.6-Pro.', 'Foundation model (text+image+audio+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "xiaomi/mimo-v2.6-pro-ultraspeed",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/xiaomi/mimo-v2.6-pro-ultraspeed', '[{"text":"MiMo-V2.6-Pro-UltraSpeed on OpenRouter","url":"https://openrouter.ai/xiaomi/mimo-v2.6-pro-ultraspeed"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.8 Omni Flash', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen3.8 Omni Flash is an omni-modal reasoning model from Alibaba, the first Qwen model built around agentic capabilities with native audio-video understanding.', 'Foundation model (text+image+audio+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.8-omni-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.8-omni-flash', '[{"text":"Qwen3.8 Omni Flash on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.8-omni-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ternary Bonsai 2 27B', 'PrismML', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Bonsai 2 27B is a 27B-parameter reasoning model from PrismML derived from Qwen3.8-27B. It supports coding, mathematics, tool calling, and image understanding with a 262K-token context window.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "prism-ml/ternary-bonsai-2-27b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/prism-ml/ternary-bonsai-2-27b', '[{"text":"Ternary Bonsai 2 27B on OpenRouter","url":"https://openrouter.ai/prism-ml/ternary-bonsai-2-27b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5.3 FlashX', 'Zhipu AI (THUDM)', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'GLM-5.3-FlashX is the high-speed variant of Z.ai''s GLM-5.3-Flash, a native multimodal model delivering inference speeds of up to 200 tokens/s.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5.3-flashx",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-5.3-flashx', '[{"text":"GLM 5.3 FlashX on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5.3-flashx"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Schematron V2 Turbo', 'Inference.net', 'Model', 'NLP', 'Proprietary', 2026, '128k Context · Available via API', 'Schematron V2 Turbo is a 3B-parameter HTML-to-JSON extraction model from Inference.net. It prioritizes throughput for high-volume extraction workloads.', 'Foundation model (text->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "inference-net/schematron-v2-turbo",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/inference-net/schematron-v2-turbo', '[{"text":"Schematron V2 Turbo on OpenRouter","url":"https://openrouter.ai/inference-net/schematron-v2-turbo"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Schematron V2 Small', 'Inference.net', 'Model', 'NLP', 'Proprietary', 2026, '128k Context · Available via API', 'Schematron V2 Small is a 3B-parameter HTML-to-JSON extraction model from Inference.net. It prioritizes extraction quality for complex schemas and long pages.', 'Foundation model (text->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "inference-net/schematron-v2-small",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/inference-net/schematron-v2-small', '[{"text":"Schematron V2 Small on OpenRouter","url":"https://openrouter.ai/inference-net/schematron-v2-small"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Fugu Ultra v2', 'Sakana AI', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Fugu Ultra v2 is the higher-performance model in Sakana AI''s Fugu family.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "sakana/fugu-ultra-v2",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/sakana/fugu-ultra-v2', '[{"text":"Fugu Ultra v2 on OpenRouter","url":"https://openrouter.ai/sakana/fugu-ultra-v2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Fugu Max', 'Sakana AI', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Fugu Max is the cost-performance model in Sakana AI''s Fugu family.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "sakana/fugu-max",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/sakana/fugu-max', '[{"text":"Fugu Max on OpenRouter","url":"https://openrouter.ai/sakana/fugu-max"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Spark 1.3', 'Meta AI', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Muse Spark 1.3 is a multimodal reasoning model from Meta for long-running agentic, multi-agent, and coding workflows.', 'Foundation model (text+image+file+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta/muse-spark-1.3",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/meta/muse-spark-1.3', '[{"text":"Muse Spark 1.3 on OpenRouter","url":"https://openrouter.ai/meta/muse-spark-1.3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.8 Flash', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen3.8 Flash is a multimodal reasoning model from Alibaba. It is suited for coding assistance, agentic workflows, visual understanding, document and codebase analysis, desktop interaction, chart analysis, and long-video analysis.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.8-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.8-flash', '[{"text":"Qwen3.8 Flash on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.8-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hy-MT2-1.8B', 'Tencent', 'Model', 'NLP', 'Open Weights', 2026, '8k Context · Available via API', 'Hy-MT2-1.8B is a compact 1.8B-parameter translation model from Tencent.', 'Foundation model (text->text) hosted on OpenRouter with 8k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "tencent/hy-mt2-1.8b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 8k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/tencent/hy-mt2-1.8b', '[{"text":"Hy-MT2-1.8B on OpenRouter","url":"https://openrouter.ai/tencent/hy-mt2-1.8b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hy-MT2-30B-A3B', 'Tencent', 'Model', 'NLP', 'Open Weights', 2026, '8k Context · Available via API', 'Hy-MT2-30B-A3B is Tencent''s flagship translation model in the Hy-MT2 family.', 'Foundation model (text->text) hosted on OpenRouter with 8k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "tencent/hy-mt2-30b-a3b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 8k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/tencent/hy-mt2-30b-a3b', '[{"text":"Hy-MT2-30B-A3B on OpenRouter","url":"https://openrouter.ai/tencent/hy-mt2-30b-a3b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hy-MT2-7B', 'Tencent', 'Model', 'NLP', 'Open Weights', 2026, '8k Context · Available via API', 'Hy-MT2-7B is a 7B-parameter translation model from Tencent. It supports 33 language pairs and five Chinese dialect and minority-language pairs, with workflows for structured, delimiter-based, contextual, glossary-based, and style-guided translation.', 'Foundation model (text->text) hosted on OpenRouter with 8k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "tencent/hy-mt2-7b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 8k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/tencent/hy-mt2-7b', '[{"text":"Hy-MT2-7B on OpenRouter","url":"https://openrouter.ai/tencent/hy-mt2-7b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 3.7 Flash', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Gemini 3.7 Flash is a multimodal model from Google for fast agentic workflows, coding, and complex multi-step reasoning.', 'Foundation model (text+image+file+audio+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3.7-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3.7-flash', '[{"text":"Gemini 3.7 Flash on OpenRouter","url":"https://openrouter.ai/google/gemini-3.7-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Seed 2.1 Turbo', 'ByteDance', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Seed 2.1 Turbo is a multimodal model from ByteDance Seed for coding and long-horizon agent workflows.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "bytedance-seed/seed-2-1-turbo",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/bytedance-seed/seed-2-1-turbo', '[{"text":"Seed 2.1 Turbo on OpenRouter","url":"https://openrouter.ai/bytedance-seed/seed-2-1-turbo"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Grok 4.6', 'xAI', 'Model', 'Multimodal', 'Proprietary', 2026, '500k Context · Available via API', 'Grok 4.6 is a model from SpaceXSI with frontier performance on coding, knowledge work, and STEM. It is succeeded by [Grok 4.7](/x-ai/grok-4.7).', 'Foundation model (text+image+file->text) hosted on OpenRouter with 500k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "x-ai/grok-4.6",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 500k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/x-ai/grok-4.6', '[{"text":"Grok 4.6 on OpenRouter","url":"https://openrouter.ai/x-ai/grok-4.6"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sakana Namazu', 'Sakana AI', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Sakana Namazu is a Japanese-specialized reasoning model from Sakana AI, based on Kimi K2.6 with additional training for Japanese language and business contexts.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "sakana/sakana-namazu",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/sakana/sakana-namazu', '[{"text":"Sakana Namazu on OpenRouter","url":"https://openrouter.ai/sakana/sakana-namazu"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Glimmer 30B', 'Meta AI', 'Model', 'Multimodal', 'Open Weights', 2026, '131k Context · Available via API', 'Muse Glimmer 30B is a dense, open-weight multimodal model from Meta Superintelligence Labs, distilled from Muse Spark and optimized for autonomous agents on consumer hardware.', 'Foundation model (text+image->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta/muse-glimmer-30b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/meta/muse-glimmer-30b', '[{"text":"Muse Glimmer 30B on OpenRouter","url":"https://openrouter.ai/meta/muse-glimmer-30b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Spark 1.2', 'Meta AI', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Muse Spark 1.2 is a reasoning model from Meta, designed for complex agentic tasks.', 'Foundation model (text+image+file+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta/muse-spark-1.2",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/meta/muse-spark-1.2', '[{"text":"Muse Spark 1.2 on OpenRouter","url":"https://openrouter.ai/meta/muse-spark-1.2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V4 Flash 0731', 'DeepSeek AI', 'Model', 'NLP', 'Proprietary', 2026, '1049k Context · Available via API', 'DeepSeek V4 Flash 0731 is a sparse mixture-of-experts model from DeepSeek, with 13B active parameters out of 284B total.', 'Foundation model (text->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-v4-flash-0731",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-v4-flash-0731', '[{"text":"DeepSeek V4 Flash 0731 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v4-flash-0731"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Inkling Small', 'Thinking Machines', 'Model', 'Multimodal', 'Open Weights', 2026, '524k Context · Available via API', 'Inkling Small is an open-weight multimodal mixture-of-experts model from Thinking Machines Lab, with 12B active parameters out of 276B total.', 'Foundation model (text+image+audio->text) hosted on OpenRouter with 524k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "thinkingmachines/inkling-small",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 524k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/thinkingmachines/inkling-small', '[{"text":"Inkling Small on OpenRouter","url":"https://openrouter.ai/thinkingmachines/inkling-small"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.7 Flash', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen3.7 Flash is a vision-language reasoning model from Alibaba.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.7-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.7-flash', '[{"text":"Qwen3.7 Flash on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.7-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Opus 5', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Claude Opus 5 is Anthropic’s flagship model for demanding reasoning, coding, and long-horizon agentic work.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-opus-5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-opus-5', '[{"text":"Claude Opus 5 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-opus-5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ling 3.0 Flash', 'InclusionAI', 'Model', 'NLP', 'Proprietary', 2026, '262k Context · Available via API', 'Ling-3.0-flash is a 124B-parameter Mixture-of-Experts (MoE) model, with approximately 5.1B parameters activated per token.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "inclusionai/ling-3.0-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/inclusionai/ling-3.0-flash', '[{"text":"Ling 3.0 Flash on OpenRouter","url":"https://openrouter.ai/inclusionai/ling-3.0-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 3.6 Flash', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Gemini 3.6 Flash is a high-efficiency model from Google for coding, agentic workflows, and web and app development.', 'Foundation model (text+image+file+audio+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3.6-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3.6-flash', '[{"text":"Gemini 3.6 Flash on OpenRouter","url":"https://openrouter.ai/google/gemini-3.6-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Kimi K3', 'Moonshot AI', 'Model', 'Multimodal', 'Open Weights', 2026, '1049k Context · Available via API', 'Kimi K3 is a 2.8T parameter open-weight multimodal reasoning model from Moonshot AI.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "moonshotai/kimi-k3",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/moonshotai/kimi-k3', '[{"text":"Kimi K3 on OpenRouter","url":"https://openrouter.ai/moonshotai/kimi-k3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Muse Spark 1.1', 'Meta AI', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Muse Spark 1.1 is a multimodal reasoning model from Meta, built for agentic tasks.', 'Foundation model (text+image+file+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta/muse-spark-1.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/meta/muse-spark-1.1', '[{"text":"Muse Spark 1.1 on OpenRouter","url":"https://openrouter.ai/meta/muse-spark-1.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.6 Luna', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1050k Context · Available via API', 'GPT-5.6 Luna is a fast, cost-efficient model in OpenAI''s GPT-5.6 series.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1050k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.6-luna",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1050k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.6-luna', '[{"text":"GPT-5.6 Luna on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.6-luna"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.6 Terra', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1050k Context · Available via API', 'GPT-5.6 Terra is a balanced model in OpenAI''s GPT-5.6 series, positioned between the flagship Sol tier and the cost-efficient Luna tier.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1050k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.6-terra",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1050k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.6-terra', '[{"text":"GPT-5.6 Terra on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.6-terra"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.6 Sol', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1050k Context · Available via API', 'GPT-5.6 Sol is the flagship model in OpenAI''s GPT-5.6 series.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1050k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.6-sol",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1050k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.6-sol', '[{"text":"GPT-5.6 Sol on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.6-sol"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Grok 4.5', 'xAI', 'Model', 'Multimodal', 'Proprietary', 2026, '500k Context · Available via API', 'Grok 4.5 is a model from SpaceXSI with frontier performance on coding, knowledge work, and STEM.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 500k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "x-ai/grok-4.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 500k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/x-ai/grok-4.5', '[{"text":"Grok 4.5 on OpenRouter","url":"https://openrouter.ai/x-ai/grok-4.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Aion-3.0-Mini', 'AionLabs', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'Aion-3.0 Mini is a multi-model roleplaying and storytelling system from AionLabs, built on the DeepSeek family of models.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "aion-labs/aion-3.0-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/aion-labs/aion-3.0-mini', '[{"text":"Aion-3.0-Mini on OpenRouter","url":"https://openrouter.ai/aion-labs/aion-3.0-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Aion-3.0', 'AionLabs', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'Aion-3.0 is a multi-model roleplaying and storytelling system from AionLabs, built on the GLM family of models.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "aion-labs/aion-3.0",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/aion-labs/aion-3.0', '[{"text":"Aion-3.0 on OpenRouter","url":"https://openrouter.ai/aion-labs/aion-3.0"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Sonnet 5', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Sonnet 5 is Anthropic''s most capable Sonnet-class model, with frontier performance across coding, agents, and professional work.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-sonnet-5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-sonnet-5', '[{"text":"Claude Sonnet 5 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-sonnet-5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nano Banana 2 Lite', 'Google DeepMind', 'Model', 'Image Generation', 'Proprietary', 2026, '66k Context · Available via API', 'Nano Banana 2 Lite (Gemini 3.1 Flash Lite Image) is Google''s fastest, most cost-efficient Gemini image model, built for high-velocity developer pipelines and rapid-fire visual exploration.', 'Foundation model (text+image->text+image) hosted on OpenRouter with 66k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3.1-flash-lite-image",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 66k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3.1-flash-lite-image', '[{"text":"Nano Banana 2 Lite on OpenRouter","url":"https://openrouter.ai/google/gemini-3.1-flash-lite-image"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Fugu Ultra', 'Sakana AI', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Fugu Ultra is the higher-performance model in Sakana AI''s Fugu family.', 'Foundation model (text+image->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "sakana/fugu-ultra",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/sakana/fugu-ultra', '[{"text":"Fugu Ultra on OpenRouter","url":"https://openrouter.ai/sakana/fugu-ultra"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nano Banana 2', 'Google DeepMind', 'Model', 'Image Generation', 'Proprietary', 2026, '131k Context · Available via API', 'Gemini 3.1 Flash Image Preview, a.k.a. "Nano Banana 2," is Google’s latest state of the art image generation and editing model, delivering Pro-level visual quality at Flash speed.', 'Foundation model (text+image->text+image) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3.1-flash-image",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3.1-flash-image', '[{"text":"Nano Banana 2 on OpenRouter","url":"https://openrouter.ai/google/gemini-3.1-flash-image"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nano Banana Pro', 'Google DeepMind', 'Model', 'Image Generation', 'Proprietary', 2026, '131k Context · Available via API', 'Nano Banana Pro is Google’s most advanced image-generation and editing model, built on Gemini 3 Pro.', 'Foundation model (text+image->text+image) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3-pro-image",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3-pro-image', '[{"text":"Nano Banana Pro on OpenRouter","url":"https://openrouter.ai/google/gemini-3-pro-image"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5.2', 'Zhipu AI (THUDM)', 'Model', 'Research', 'Proprietary', 2026, '1049k Context · Available via API', 'GLM 5.2 is a large-scale reasoning model from Z.ai.', 'Foundation model (text->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5.2",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-5.2', '[{"text":"GLM 5.2 on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5.2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Step 3.7 Flash', 'StepFun', 'Model', 'Multimodal', 'Proprietary', 2026, '256k Context · Available via API', 'Step 3.7 Flash is StepFun''s latest high-efficiency multimodal Mixture-of-Experts model.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 256k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "stepfun/step-3.7-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 256k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/stepfun/step-3.7-flash', '[{"text":"Step 3.7 Flash on OpenRouter","url":"https://openrouter.ai/stepfun/step-3.7-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Opus 4.8', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Claude Opus 4.8 is Anthropic''s most capable generally available model in the Opus family.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-opus-4.8",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-opus-4.8', '[{"text":"Claude Opus 4.8 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-opus-4.8"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.7 Max', 'Alibaba (Qwen)', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen3.7-Max is the flagship model in Alibaba''s Qwen3.7 series.', 'Foundation model (text->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.7-max",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.7-max', '[{"text":"Qwen3.7 Max on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.7-max"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 3.5 Flash', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Gemini 3.5 Flash is Google''s high-efficiency multimodal model, bringing near-Pro level coding and reasoning at Flash-tier cost and speed.', 'Foundation model (text+image+file+audio+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3.5-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3.5-flash', '[{"text":"Gemini 3.5 Flash on OpenRouter","url":"https://openrouter.ai/google/gemini-3.5-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Perceptron Mk1', 'Perceptron', 'Model', 'Multimodal', 'Proprietary', 2026, '33k Context · Available via API', 'Perceptron Mk1 (Mark One) is Perceptron''s highest-quality vision-language model for video and embodied reasoning.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 33k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "perceptron/perceptron-mk1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 33k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/perceptron/perceptron-mk1', '[{"text":"Perceptron Mk1 on OpenRouter","url":"https://openrouter.ai/perceptron/perceptron-mk1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 3.1 Flash Lite', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Gemini 3.1 Flash Lite is Google’s GA high-efficiency multimodal model optimized for low-latency, high-volume workloads.', 'Foundation model (text+image+file+audio+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3.1-flash-lite",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3.1-flash-lite', '[{"text":"Gemini 3.1 Flash Lite on OpenRouter","url":"https://openrouter.ai/google/gemini-3.1-flash-lite"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Grok 4.3', 'xAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Grok 4.3 is a reasoning model from SpaceXSI. It accepts text and image inputs with text output, and is suited for agentic workflows, instruction-following tasks, and applications requiring high factual.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "x-ai/grok-4.3",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/x-ai/grok-4.3', '[{"text":"Grok 4.3 on OpenRouter","url":"https://openrouter.ai/x-ai/grok-4.3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.5 Plus', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'The Qwen3.5 native vision-language series Plus models are built on a hybrid architecture that integrates linear attention mechanisms with sparse mixture-of-experts models, achieving higher inference efficiency.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.5-plus-20260420",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.5-plus-20260420', '[{"text":"Qwen3.5 Plus on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.5-plus-20260420"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.6 Flash', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen3.6 Flash is a fast, efficient language model from Alibaba''s Qwen 3.6 series. It supports text, image, and video input with a 1M token context window.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.6-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.6-flash', '[{"text":"Qwen3.6 Flash on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.6-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.6 35B A3B', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Open Weights', 2026, '262k Context · Available via API', 'Qwen3.6-35B-A3B is an open-weight multimodal model from Alibaba Cloud with 35 billion total parameters and 3 billion active parameters per token.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.6-35b-a3b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.6-35b-a3b', '[{"text":"Qwen3.6 35B A3B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.6-35b-a3b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.6 27B', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Qwen3.6 27B is a dense 27-billion-parameter language model from the Qwen Team at Alibaba, released in April 2026.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.6-27b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.6-27b', '[{"text":"Qwen3.6 27B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.6-27b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.5', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1050k Context · Available via API', 'GPT-5.5 is OpenAI’s frontier model designed for complex professional workloads, building on GPT-5.4 with stronger reasoning, higher reliability, and improved token efficiency on hard tasks.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1050k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1050k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.5', '[{"text":"GPT-5.5 on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V4 Pro 0423', 'DeepSeek AI', 'Model', 'NLP', 'Proprietary', 2026, '1049k Context · Available via API', 'DeepSeek V4 Pro is a large-scale Mixture-of-Experts model from DeepSeek with 1.6T total parameters and 49B activated parameters, supporting a 1M-token context window.', 'Foundation model (text->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-v4-pro",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-v4-pro', '[{"text":"DeepSeek V4 Pro 0423 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v4-pro"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V4 Flash 0423', 'DeepSeek AI', 'Model', 'NLP', 'Proprietary', 2026, '1049k Context · Available via API', 'DeepSeek V4 Flash is an efficiency-optimized Mixture-of-Experts model from DeepSeek with 284B total parameters and 13B activated parameters, supporting a 1M-token context window.', 'Foundation model (text->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-v4-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-v4-flash', '[{"text":"DeepSeek V4 Flash 0423 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v4-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.4 Image 2', 'OpenAI', 'Model', 'Image Generation', 'Proprietary', 2026, '272k Context · Available via API', 'GPT-5.4 Image 2 combines OpenAI''s GPT-5.4 model with state-of-the-art image generation capabilities from GPT Image 2.', 'Foundation model (text+image+file->text+image) hosted on OpenRouter with 272k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.4-image-2",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 272k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.4-image-2', '[{"text":"GPT-5.4 Image 2 on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.4-image-2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Kimi K2.6', 'Moonshot AI', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Kimi K2.6 is Moonshot AI''s next-generation multimodal model, designed for long-horizon coding, coding-driven UI/UX generation, and multi-agent orchestration.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "moonshotai/kimi-k2.6",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/moonshotai/kimi-k2.6', '[{"text":"Kimi K2.6 on OpenRouter","url":"https://openrouter.ai/moonshotai/kimi-k2.6"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Opus 4.7', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Opus 4.7 is the next generation of Anthropic''s Opus family, built for long-running, asynchronous agents.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-opus-4.7",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-opus-4.7', '[{"text":"Claude Opus 4.7 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-opus-4.7"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5.1', 'Zhipu AI (THUDM)', 'Model', 'NLP', 'Proprietary', 2026, '205k Context · Available via API', 'GLM-5.1 delivers a major leap in coding capability, with particularly significant gains in handling long-horizon tasks.', 'Foundation model (text->text) hosted on OpenRouter with 205k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 205k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-5.1', '[{"text":"GLM 5.1 on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.6 Plus', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen 3.6 Plus builds on a hybrid architecture that combines efficient linear attention with sparse mixture-of-experts routing, enabling strong scalability and high-performance inference.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.6-plus",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.6-plus', '[{"text":"Qwen3.6 Plus on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.6-plus"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5V Turbo', 'Zhipu AI (THUDM)', 'Model', 'Multimodal', 'Proprietary', 2026, '203k Context · Available via API', 'GLM-5V-Turbo is Z.ai’s first native multimodal agent foundation model, built for vision-based coding and agent-driven tasks.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 203k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5v-turbo",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 203k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-5v-turbo', '[{"text":"GLM 5V Turbo on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5v-turbo"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Grok 4.20 Multi-Agent', 'xAI', 'Model', 'Multimodal', 'Proprietary', 2026, '2000k Context · Available via API', 'Grok 4.20 Multi-Agent is a variant of SpaceXSI’s Grok 4.20 designed for collaborative, agent-based workflows.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 2000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "x-ai/grok-4.20-multi-agent",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 2000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/x-ai/grok-4.20-multi-agent', '[{"text":"Grok 4.20 Multi-Agent on OpenRouter","url":"https://openrouter.ai/x-ai/grok-4.20-multi-agent"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Grok 4.20', 'xAI', 'Model', 'Multimodal', 'Proprietary', 2026, '2000k Context · Available via API', 'Grok 4.20 is a reasoning model from SpaceXSI with industry-leading speed and agentic tool calling capabilities.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 2000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "x-ai/grok-4.20",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 2000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/x-ai/grok-4.20', '[{"text":"Grok 4.20 on OpenRouter","url":"https://openrouter.ai/x-ai/grok-4.20"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Lyria 3 Pro Preview', 'Google DeepMind', 'Model', 'Audio', 'Proprietary', 2026, '1049k Context · Available via API', 'Full-length songs are priced at $0.08 per song. Lyria 3 is Google''s family of music generation models, available through the Gemini API.', 'Foundation model (text+image->text+audio) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/lyria-3-pro-preview",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/lyria-3-pro-preview', '[{"text":"Lyria 3 Pro Preview on OpenRouter","url":"https://openrouter.ai/google/lyria-3-pro-preview"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Lyria 3 Clip Preview', 'Google DeepMind', 'Model', 'Audio', 'Proprietary', 2026, '1049k Context · Available via API', '30 second duration clips are priced at $0.04 per clip. Lyria 3 is Google''s family of music generation models, available through the Gemini API.', 'Foundation model (text+image->text+audio) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/lyria-3-clip-preview",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/lyria-3-clip-preview', '[{"text":"Lyria 3 Clip Preview on OpenRouter","url":"https://openrouter.ai/google/lyria-3-clip-preview"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Reka Edge', 'Reka AI', 'Model', 'Multimodal', 'Proprietary', 2026, '16k Context · Available via API', 'Reka Edge is an extremely efficient 7B multimodal vision-language model that accepts image/video+text inputs and generates text outputs.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 16k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "rekaai/reka-edge",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 16k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/rekaai/reka-edge', '[{"text":"Reka Edge on OpenRouter","url":"https://openrouter.ai/rekaai/reka-edge"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiniMax M2.7', 'MiniMax', 'Model', 'NLP', 'Proprietary', 2026, '197k Context · Available via API', 'MiniMax-M2.7 is a next-generation large language model designed for autonomous, real-world productivity and continuous improvement.', 'Foundation model (text->text) hosted on OpenRouter with 197k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "minimax/minimax-m2.7",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 197k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/minimax/minimax-m2.7', '[{"text":"MiniMax M2.7 on OpenRouter","url":"https://openrouter.ai/minimax/minimax-m2.7"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.4 Nano', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.4 nano is the most lightweight and cost-efficient variant of the GPT-5.4 family, optimized for speed-critical and high-volume tasks.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.4-nano",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.4-nano', '[{"text":"GPT-5.4 Nano on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.4-nano"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.4 Mini', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.4 mini brings the core capabilities of GPT-5.4 to a faster, more efficient model optimized for high-throughput workloads.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.4-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.4-mini', '[{"text":"GPT-5.4 Mini on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.4-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nemotron 3 Super', 'NVIDIA', 'Model', 'NLP', 'Proprietary', 2026, '262k Context · Available via API', 'NVIDIA Nemotron 3 Super is a 120B-parameter open hybrid MoE model, activating just 12B parameters for maximum compute efficiency and accuracy in complex multi-agent applications.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "nvidia/nemotron-3-super-120b-a12b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/nvidia/nemotron-3-super-120b-a12b', '[{"text":"Nemotron 3 Super on OpenRouter","url":"https://openrouter.ai/nvidia/nemotron-3-super-120b-a12b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Seed-2.0-Lite', 'ByteDance', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Seed-2.0-Lite is a versatile, cost‑efficient enterprise workhorse that delivers strong multimodal and agent capabilities while offering noticeably lower latency, making it a practical default choice for most production workloads across.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "bytedance-seed/seed-2.0-lite",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/bytedance-seed/seed-2.0-lite', '[{"text":"Seed-2.0-Lite on OpenRouter","url":"https://openrouter.ai/bytedance-seed/seed-2.0-lite"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.4 Pro', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1050k Context · Available via API', 'GPT-5.4 Pro is OpenAI''s most advanced model, building on GPT-5.4''s unified architecture with enhanced reasoning capabilities for complex, high-stakes tasks.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1050k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.4-pro",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1050k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.4-pro', '[{"text":"GPT-5.4 Pro on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.4-pro"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.4', 'OpenAI', 'Model', 'AI Coding', 'Proprietary', 2026, '1050k Context · Available via API', 'GPT-5.4 is OpenAI’s latest frontier model, unifying the Codex and GPT lines into a single system.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1050k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.4",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1050k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.4', '[{"text":"GPT-5.4 on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.4"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Seed-2.0-Mini', 'ByteDance', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Seed-2.0-mini targets latency-sensitive, high-concurrency, and cost-sensitive scenarios, emphasizing fast response and flexible inference deployment.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "bytedance-seed/seed-2.0-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/bytedance-seed/seed-2.0-mini', '[{"text":"Seed-2.0-Mini on OpenRouter","url":"https://openrouter.ai/bytedance-seed/seed-2.0-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.5-35B-A3B', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'The Qwen3.5 Series 35B-A3B is a native vision-language model designed with a hybrid architecture that integrates linear attention mechanisms and a sparse mixture-of-experts model, achieving higher inference efficiency.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.5-35b-a3b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.5-35b-a3b', '[{"text":"Qwen3.5-35B-A3B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.5-35b-a3b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.5-27B', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'The Qwen3.5 27B native vision-language Dense model incorporates a linear attention mechanism, delivering fast response times while balancing inference speed and performance.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.5-27b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.5-27b', '[{"text":"Qwen3.5-27B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.5-27b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3.5-Flash', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'The Qwen3.5 native vision-language Flash models are built on a hybrid architecture that integrates a linear attention mechanism with a sparse mixture-of-experts model, achieving higher inference efficiency.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3.5-flash-02-23",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3.5-flash-02-23', '[{"text":"Qwen3.5-Flash on OpenRouter","url":"https://openrouter.ai/qwen/qwen3.5-flash-02-23"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Aion-2.0', 'AionLabs', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'Aion-2.0 is a variant of DeepSeek V3.2 optimized for immersive roleplaying and storytelling.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "aion-labs/aion-2.0",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/aion-labs/aion-2.0', '[{"text":"Aion-2.0 on OpenRouter","url":"https://openrouter.ai/aion-labs/aion-2.0"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Sonnet 4.6', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Sonnet 4.6 is Anthropic''s most capable Sonnet-class model yet, with frontier performance across coding, agents, and professional work.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-sonnet-4.6",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-sonnet-4.6', '[{"text":"Claude Sonnet 4.6 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-sonnet-4.6"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MiniMax M2.5', 'MiniMax', 'Model', 'NLP', 'Proprietary', 2026, '66k Context · Available via API', 'MiniMax-M2.5 is a SOTA large language model designed for real-world productivity.', 'Foundation model (text->text) hosted on OpenRouter with 66k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "minimax/minimax-m2.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 66k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/minimax/minimax-m2.5', '[{"text":"MiniMax M2.5 on OpenRouter","url":"https://openrouter.ai/minimax/minimax-m2.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 5', 'Zhipu AI (THUDM)', 'Model', 'NLP', 'Proprietary', 2026, '205k Context · Available via API', 'GLM-5 is Z.ai’s flagship open-source foundation model engineered for complex systems design and long-horizon agent workflows.', 'Foundation model (text->text) hosted on OpenRouter with 205k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 205k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-5', '[{"text":"GLM 5 on OpenRouter","url":"https://openrouter.ai/z-ai/glm-5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Opus 4.6', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Opus 4.6 is Anthropic’s strongest model for coding and long-running professional tasks.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-opus-4.6",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-opus-4.6', '[{"text":"Claude Opus 4.6 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-opus-4.6"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Kimi K2.5', 'Moonshot AI', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Kimi K2.5 is Moonshot AI''s native multimodal model, delivering state-of-the-art visual coding capability and a self-directed agent swarm paradigm.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "moonshotai/kimi-k2.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/moonshotai/kimi-k2.5', '[{"text":"Kimi K2.5 on OpenRouter","url":"https://openrouter.ai/moonshotai/kimi-k2.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Palmyra X5', 'Writer', 'Model', 'NLP', 'Proprietary', 2026, '1040k Context · Available via API', 'Palmyra X5 is Writer''s most advanced model, purpose-built for building and scaling AI agents across the enterprise.', 'Foundation model (text->text) hosted on OpenRouter with 1040k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "writer/palmyra-x5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1040k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/writer/palmyra-x5', '[{"text":"Palmyra X5 on OpenRouter","url":"https://openrouter.ai/writer/palmyra-x5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT Audio', 'OpenAI', 'Model', 'Audio', 'Proprietary', 2026, '128k Context · Available via API', 'The gpt-audio model is OpenAI''s first generally available audio model. The new snapshot features an upgraded decoder for more natural sounding voices and maintains better voice consistency.', 'Foundation model (text+audio->text+audio) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-audio",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-audio', '[{"text":"GPT Audio on OpenRouter","url":"https://openrouter.ai/openai/gpt-audio"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT Audio Mini', 'OpenAI', 'Model', 'Audio', 'Proprietary', 2026, '128k Context · Available via API', 'A cost-efficient version of GPT Audio. The new snapshot features an upgraded decoder for more natural sounding voices and maintains better voice consistency.', 'Foundation model (text+audio->text+audio) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-audio-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-audio-mini', '[{"text":"GPT Audio Mini on OpenRouter","url":"https://openrouter.ai/openai/gpt-audio-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 4.7 Flash', 'Zhipu AI (THUDM)', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'As a 30B-class SOTA model, GLM-4.7-Flash offers a new option that balances performance and efficiency.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-4.7-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-4.7-flash', '[{"text":"GLM 4.7 Flash on OpenRouter","url":"https://openrouter.ai/z-ai/glm-4.7-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.2-Codex', 'OpenAI', 'Model', 'AI Coding', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.2-Codex is an upgraded version of GPT-5.1-Codex optimized for software engineering and coding workflows.', 'Foundation model (text+image->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.2-codex",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.2-codex', '[{"text":"GPT-5.2-Codex on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.2-codex"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 4.7', 'Zhipu AI (THUDM)', 'Model', 'AI Coding', 'Proprietary', 2026, '203k Context · Available via API', 'GLM-4.7 is Z.ai’s latest flagship model, featuring upgrades in two key areas: enhanced programming capabilities and more stable multi-step reasoning/execution.', 'Foundation model (text->text) hosted on OpenRouter with 203k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-4.7",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 203k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-4.7', '[{"text":"GLM 4.7 on OpenRouter","url":"https://openrouter.ai/z-ai/glm-4.7"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 3 Flash Preview', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Gemini 3 Flash Preview is a high speed, high value thinking model designed for agentic workflows, multi turn chat, and coding assistance.', 'Foundation model (text+image+file+audio+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-3-flash-preview",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-3-flash-preview', '[{"text":"Gemini 3 Flash Preview on OpenRouter","url":"https://openrouter.ai/google/gemini-3-flash-preview"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.2 Chat', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '128k Context · Available via API', 'GPT-5.2 Chat (AKA Instant) is the fast, lightweight member of the 5.2 family, optimized for low-latency chat while retaining strong general intelligence.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.2-chat",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.2-chat', '[{"text":"GPT-5.2 Chat on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.2-chat"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.2 Pro', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.2 Pro is OpenAI’s most advanced model, offering major improvements in agentic coding and long context performance over GPT-5 Pro.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.2-pro",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.2-pro', '[{"text":"GPT-5.2 Pro on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.2-pro"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.2', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.2 is the latest frontier-grade model in the GPT-5 series, offering stronger agentic and long context perfomance compared to GPT-5.1.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.2",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.2', '[{"text":"GPT-5.2 on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Relace Search', 'Relace', 'Model', 'NLP', 'Proprietary', 2026, '256k Context · Available via API', 'The relace-search model uses 4-12 view_file and grep tools in parallel to explore a codebase and return relevant files to the user request.', 'Foundation model (text->text) hosted on OpenRouter with 256k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "relace/relace-search",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 256k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/relace/relace-search', '[{"text":"Relace Search on OpenRouter","url":"https://openrouter.ai/relace/relace-search"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 4.6V', 'Zhipu AI (THUDM)', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'GLM-4.6V is a large multimodal model designed for high-fidelity visual understanding and long-context reasoning across images, documents, and mixed media.', 'Foundation model (text+image+video->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-4.6v",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-4.6v', '[{"text":"GLM 4.6V on OpenRouter","url":"https://openrouter.ai/z-ai/glm-4.6v"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.1-Codex-Max', 'OpenAI', 'Model', 'AI Coding', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.1-Codex-Max is OpenAI’s latest agentic coding model, designed for long-running, high-context software development tasks.', 'Foundation model (text+image->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.1-codex-max",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.1-codex-max', '[{"text":"GPT-5.1-Codex-Max on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.1-codex-max"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ministral 3 14B 2512', 'Mistral AI', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'The largest model in the Ministral 3 family, Ministral 3 14B offers frontier capabilities and performance comparable to its larger Mistral Small 3.2 24B counterpart.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/ministral-14b-2512",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/ministral-14b-2512', '[{"text":"Ministral 3 14B 2512 on OpenRouter","url":"https://openrouter.ai/mistralai/ministral-14b-2512"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ministral 3 8B 2512', 'Mistral AI', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'A balanced model in the Ministral 3 family, Ministral 3 8B is a powerful, efficient tiny language model with vision capabilities.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/ministral-8b-2512",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/ministral-8b-2512', '[{"text":"Ministral 3 8B 2512 on OpenRouter","url":"https://openrouter.ai/mistralai/ministral-8b-2512"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ministral 3 3B 2512', 'Mistral AI', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'The smallest model in the Ministral 3 family, Ministral 3 3B is a powerful, efficient tiny language model with vision capabilities.', 'Foundation model (text+image->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/ministral-3b-2512",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/ministral-3b-2512', '[{"text":"Ministral 3 3B 2512 on OpenRouter","url":"https://openrouter.ai/mistralai/ministral-3b-2512"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral Large 3 2512', 'Mistral AI', 'Model', 'Multimodal', 'Open Weights', 2026, '262k Context · Available via API', 'Mistral Large 3 2512 is Mistral’s most capable model to date, featuring a sparse mixture-of-experts architecture with 41B active parameters (675B total), and released under the Apache 2.0 license.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/mistral-large-2512",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/mistral-large-2512', '[{"text":"Mistral Large 3 2512 on OpenRouter","url":"https://openrouter.ai/mistralai/mistral-large-2512"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V3.2', 'DeepSeek AI', 'Model', 'Research', 'Proprietary', 2026, '164k Context · Available via API', 'DeepSeek-V3.2 is a large language model designed to harmonize high computational efficiency with strong reasoning and agentic tool-use performance.', 'Foundation model (text->text) hosted on OpenRouter with 164k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-v3.2",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 164k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-v3.2', '[{"text":"DeepSeek V3.2 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v3.2"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Opus 4.5', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '200k Context · Available via API', 'Claude Opus 4.5 is Anthropic’s frontier reasoning model optimized for complex software engineering, agentic workflows, and long-horizon computer use.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 200k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-opus-4.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 200k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-opus-4.5', '[{"text":"Claude Opus 4.5 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-opus-4.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.1', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.1 is the latest frontier-grade model in the GPT-5 series, offering stronger general-purpose reasoning, improved instruction adherence, and a more natural conversational style compared to GPT-5.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.1', '[{"text":"GPT-5.1 on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.1-Codex', 'OpenAI', 'Model', 'AI Coding', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.1-Codex is a specialized version of GPT-5.1 optimized for software engineering and coding workflows.', 'Foundation model (text+image->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.1-codex",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.1-codex', '[{"text":"GPT-5.1-Codex on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.1-codex"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5.1-Codex-Mini', 'OpenAI', 'Model', 'AI Coding', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5.1-Codex-Mini is a smaller and faster version of GPT-5.1-Codex.', 'Foundation model (text+image->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5.1-codex-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5.1-codex-mini', '[{"text":"GPT-5.1-Codex-Mini on OpenRouter","url":"https://openrouter.ai/openai/gpt-5.1-codex-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sonar Pro Search', 'Perplexity', 'Model', 'Multimodal', 'Proprietary', 2026, '200k Context · Available via API', 'Exclusively available on the OpenRouter API, Sonar Pro''s new Pro Search mode is Perplexity''s most advanced agentic search system. It is designed for deeper reasoning and analysis.', 'Foundation model (text+image->text) hosted on OpenRouter with 200k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "perplexity/sonar-pro-search",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 200k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/perplexity/sonar-pro-search', '[{"text":"Sonar Pro Search on OpenRouter","url":"https://openrouter.ai/perplexity/sonar-pro-search"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Voxtral Small 24B 2507', 'Mistral AI', 'Model', 'Audio', 'Proprietary', 2026, '33k Context · Available via API', 'Voxtral Small is an enhancement of Mistral Small 3, incorporating state-of-the-art audio input capabilities while retaining best-in-class text performance. It excels at speech transcription, translation and audio understanding.', 'Foundation model (text+file+audio->text) hosted on OpenRouter with 33k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/voxtral-small-24b-2507",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 33k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/voxtral-small-24b-2507', '[{"text":"Voxtral Small 24B 2507 on OpenRouter","url":"https://openrouter.ai/mistralai/voxtral-small-24b-2507"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('gpt-oss-safeguard-20b', 'OpenAI', 'Model', 'Research', 'Open Weights', 2026, '131k Context · Available via API', 'gpt-oss-safeguard-20b is a safety reasoning model from OpenAI built upon gpt-oss-20b.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-oss-safeguard-20b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-oss-safeguard-20b', '[{"text":"gpt-oss-safeguard-20b on OpenRouter","url":"https://openrouter.ai/openai/gpt-oss-safeguard-20b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Haiku 4.5', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '200k Context · Available via API', 'Claude Haiku 4.5 is Anthropic’s fastest and most efficient model, delivering near-frontier intelligence at a fraction of the cost and latency of larger Claude models.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 200k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-haiku-4.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 200k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-haiku-4.5', '[{"text":"Claude Haiku 4.5 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-haiku-4.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 VL 8B Instruct', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Qwen3-VL-8B-Instruct is a multimodal vision-language model from the Qwen3-VL series, built for high-fidelity understanding and reasoning across text, images, and video.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-vl-8b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-vl-8b-instruct', '[{"text":"Qwen3 VL 8B Instruct on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-vl-8b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nano Banana', 'Google DeepMind', 'Model', 'Image Generation', 'Proprietary', 2026, '33k Context · Available via API', 'Gemini 2.5 Flash Image, a.k.a. "Nano Banana," is now generally available. It is a state of the art image generation model with contextual understanding.', 'Foundation model (text+image->text+image) hosted on OpenRouter with 33k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-2.5-flash-image",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 33k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-2.5-flash-image', '[{"text":"Nano Banana on OpenRouter","url":"https://openrouter.ai/google/gemini-2.5-flash-image"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 VL 30B A3B Instruct', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Proprietary', 2026, '262k Context · Available via API', 'Qwen3-VL-30B-A3B-Instruct is a multimodal model that unifies strong text generation with visual understanding for images and videos. Its Instruct variant optimizes instruction-following for general multimodal tasks.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-vl-30b-a3b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-vl-30b-a3b-instruct', '[{"text":"Qwen3 VL 30B A3B Instruct on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-vl-30b-a3b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 4.6', 'Zhipu AI (THUDM)', 'Model', 'NLP', 'Proprietary', 2026, '203k Context · Available via API', 'Compared with GLM-4.5, this generation brings several key improvements: Longer context window: The context window has been expanded from 128K to 200K tokens, enabling the model to handle more complex.', 'Foundation model (text->text) hosted on OpenRouter with 203k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-4.6",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 203k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-4.6', '[{"text":"GLM 4.6 on OpenRouter","url":"https://openrouter.ai/z-ai/glm-4.6"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Sonnet 4.5', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '1000k Context · Available via API', 'Claude Sonnet 4.5 is Anthropic’s most advanced Sonnet model to date, optimized for real-world agents and coding workflows.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-sonnet-4.5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-sonnet-4.5', '[{"text":"Claude Sonnet 4.5 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-sonnet-4.5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V3.2 Exp', 'DeepSeek AI', 'Model', 'NLP', 'Proprietary', 2026, '164k Context · Available via API', 'DeepSeek-V3.2-Exp is an experimental large language model released by DeepSeek as an intermediate step between V3.1 and future architectures.', 'Foundation model (text->text) hosted on OpenRouter with 164k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-v3.2-exp",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 164k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-v3.2-exp', '[{"text":"DeepSeek V3.2 Exp on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v3.2-exp"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Relace Apply 3', 'Relace', 'Model', 'AI Coding', 'Proprietary', 2026, '256k Context · Available via API', 'Relace Apply 3 is a specialized code-patching LLM that merges AI-suggested edits straight into your source files.', 'Foundation model (text->text) hosted on OpenRouter with 256k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "relace/relace-apply-3",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 256k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/relace/relace-apply-3', '[{"text":"Relace Apply 3 on OpenRouter","url":"https://openrouter.ai/relace/relace-apply-3"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 VL 235B A22B Instruct', 'Alibaba (Qwen)', 'Model', 'Multimodal', 'Open Weights', 2026, '262k Context · Available via API', 'Qwen3-VL-235B-A22B Instruct is an open-weight multimodal model that unifies strong text generation with visual understanding across images and video.', 'Foundation model (text+image->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-vl-235b-a22b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-vl-235b-a22b-instruct', '[{"text":"Qwen3 VL 235B A22B Instruct on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-vl-235b-a22b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V3.1 Terminus', 'DeepSeek AI', 'Model', 'NLP', 'Proprietary', 2026, '164k Context · Available via API', 'DeepSeek-V3.1 Terminus is an update to [DeepSeek V3.1](/deepseek/deepseek-chat-v3.1) that maintains the model''s original capabilities while addressing issues reported by users, including language consistency and agent capabilities, further optimizing the model''s.', 'Foundation model (text->text) hosted on OpenRouter with 164k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-v3.1-terminus",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 164k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-v3.1-terminus', '[{"text":"DeepSeek V3.1 Terminus on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-v3.1-terminus"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 Coder Flash', 'Alibaba (Qwen)', 'Model', 'AI Coding', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen3 Coder Flash is Alibaba''s fast and cost efficient version of their proprietary Qwen3 Coder Plus.', 'Foundation model (text->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-coder-flash",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-coder-flash', '[{"text":"Qwen3 Coder Flash on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-coder-flash"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hermes 4 405B', 'Nous Research', 'Model', 'Research', 'Proprietary', 2026, '131k Context · Available via API', 'Hermes 4 is a large-scale reasoning model built on Meta-Llama-3.1-405B and released by Nous Research.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "nousresearch/hermes-4-405b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/nousresearch/hermes-4-405b', '[{"text":"Hermes 4 405B on OpenRouter","url":"https://openrouter.ai/nousresearch/hermes-4-405b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V3.1', 'DeepSeek AI', 'Model', 'Research', 'Proprietary', 2026, '164k Context · Available via API', 'DeepSeek-V3.1 is a large hybrid reasoning model (671B parameters, 37B active) that supports both thinking and non-thinking modes via prompt templates.', 'Foundation model (text->text) hosted on OpenRouter with 164k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-chat-v3.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 164k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-chat-v3.1', '[{"text":"DeepSeek V3.1 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-chat-v3.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5', 'OpenAI', 'Model', 'AI Coding', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5 is OpenAI’s most advanced model, offering major improvements in reasoning, code quality, and user experience.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5', '[{"text":"GPT-5 on OpenRouter","url":"https://openrouter.ai/openai/gpt-5"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5 Mini', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '400k Context · Available via API', 'GPT-5 Mini is a compact version of GPT-5, designed to handle lighter-weight reasoning tasks.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5-mini', '[{"text":"GPT-5 Mini on OpenRouter","url":"https://openrouter.ai/openai/gpt-5-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-5 Nano', 'OpenAI', 'Model', 'Multimodal', 'Open Weights', 2026, '400k Context · Available via API', 'GPT-5-Nano is the smallest and fastest variant in the GPT-5 system, optimized for developer tools, rapid interactions, and ultra-low latency environments.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 400k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-5-nano",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 400k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-5-nano', '[{"text":"GPT-5 Nano on OpenRouter","url":"https://openrouter.ai/openai/gpt-5-nano"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Claude Opus 4.1', 'Anthropic', 'Model', 'Multimodal', 'Proprietary', 2026, '200k Context · Available via API', 'Claude Opus 4.1 is an updated version of Anthropic’s flagship model, offering improved performance in coding, reasoning, and agentic tasks.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 200k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "anthropic/claude-opus-4.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 200k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/anthropic/claude-opus-4.1', '[{"text":"Claude Opus 4.1 on OpenRouter","url":"https://openrouter.ai/anthropic/claude-opus-4.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Codestral 2508', 'Mistral AI', 'Model', 'AI Coding', 'Proprietary', 2026, '256k Context · Available via API', 'Mistral''s cutting-edge language model for coding released end of July 2025. Codestral specializes in low-latency, high-frequency tasks such as fill-in-the-middle (FIM), code correction and test generation. Blog Post.', 'Foundation model (text+file->text) hosted on OpenRouter with 256k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/codestral-2508",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 256k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/codestral-2508', '[{"text":"Codestral 2508 on OpenRouter","url":"https://openrouter.ai/mistralai/codestral-2508"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 Coder 30B A3B Instruct', 'Alibaba (Qwen)', 'Model', 'AI Coding', 'Proprietary', 2026, '262k Context · Available via API', 'Qwen3-Coder-30B-A3B-Instruct is a 30.5B parameter Mixture-of-Experts (MoE) model with 128 experts (8 active per forward pass), designed for advanced code generation, repository-scale understanding, and agentic tool use.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-coder-30b-a3b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-coder-30b-a3b-instruct', '[{"text":"Qwen3 Coder 30B A3B Instruct on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-coder-30b-a3b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 30B A3B Instruct 2507', 'Alibaba (Qwen)', 'Model', 'NLP', 'Proprietary', 2026, '262k Context · Available via API', 'Qwen3-30B-A3B-Instruct-2507 is a 30.5B-parameter mixture-of-experts language model from Qwen, with 3.3B active parameters per inference.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-30b-a3b-instruct-2507",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-30b-a3b-instruct-2507', '[{"text":"Qwen3 30B A3B Instruct 2507 on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-30b-a3b-instruct-2507"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GLM 4.5 Air', 'Zhipu AI (THUDM)', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'GLM-4.5-Air is the lightweight variant of our latest flagship model family, also purpose-built for agent-centric applications.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "z-ai/glm-4.5-air",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/z-ai/glm-4.5-air', '[{"text":"GLM 4.5 Air on OpenRouter","url":"https://openrouter.ai/z-ai/glm-4.5-air"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 Coder 480B A35B', 'Alibaba (Qwen)', 'Model', 'AI Coding', 'Proprietary', 2026, '262k Context · Available via API', 'Qwen3-Coder-480B-A35B-Instruct is a Mixture-of-Experts (MoE) code generation model developed by the Qwen team.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-coder",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-coder', '[{"text":"Qwen3 Coder 480B A35B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-coder"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('UI-TARS 7B', 'ByteDance', 'Model', 'Multimodal', 'Proprietary', 2026, '128k Context · Available via API', 'UI-TARS-1.5 is a multimodal vision-language agent optimized for GUI-based environments, including desktop interfaces, web browsers, mobile systems, and games.', 'Foundation model (text+image->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "bytedance/ui-tars-1.5-7b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/bytedance/ui-tars-1.5-7b', '[{"text":"UI-TARS 7B on OpenRouter","url":"https://openrouter.ai/bytedance/ui-tars-1.5-7b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 2.5 Flash Lite', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Gemini 2.5 Flash-Lite is a lightweight reasoning model in the Gemini 2.5 family, optimized for ultra-low latency and cost efficiency.', 'Foundation model (text+image+file+audio+video->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-2.5-flash-lite",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-2.5-flash-lite', '[{"text":"Gemini 2.5 Flash Lite on OpenRouter","url":"https://openrouter.ai/google/gemini-2.5-flash-lite"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 235B A22B Instruct 2507', 'Alibaba (Qwen)', 'Model', 'NLP', 'Proprietary', 2026, '262k Context · Available via API', 'Qwen3-235B-A22B-Instruct-2507 is a multilingual, instruction-tuned mixture-of-experts language model based on the Qwen3-235B architecture, with 22B active parameters per forward pass.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-235b-a22b-2507",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-235b-a22b-2507', '[{"text":"Qwen3 235B A22B Instruct 2507 on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-235b-a22b-2507"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek R1T2 Chimera', 'TNG Tech', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'DeepSeek-TNG-R1T2-Chimera is the second-generation Chimera model from TNG Tech. It is a 671 B-parameter mixture-of-experts text-generation model assembled from DeepSeek-AI’s R1-0528, R1, and V3-0324 checkpoints with an Assembly-of-Experts merge.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "tngtech/deepseek-r1t2-chimera",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/tngtech/deepseek-r1t2-chimera', '[{"text":"DeepSeek R1T2 Chimera on OpenRouter","url":"https://openrouter.ai/tngtech/deepseek-r1t2-chimera"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Morph V3 Large', 'Morph', 'Model', 'AI Coding', 'Proprietary', 2026, '262k Context · Available via API', 'Morph''s high-accuracy apply model for complex code edits. ~4,500 tokens/sec with 98% accuracy for precise code transformations.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "morph/morph-v3-large",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/morph/morph-v3-large', '[{"text":"Morph V3 Large on OpenRouter","url":"https://openrouter.ai/morph/morph-v3-large"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Morph V3 Fast', 'Morph', 'Model', 'AI Coding', 'Proprietary', 2026, '262k Context · Available via API', 'Morph''s fastest apply model for code edits. ~10,500 tokens/sec with 96% accuracy for rapid code transformations.', 'Foundation model (text->text) hosted on OpenRouter with 262k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "morph/morph-v3-fast",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 262k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/morph/morph-v3-fast', '[{"text":"Morph V3 Fast on OpenRouter","url":"https://openrouter.ai/morph/morph-v3-fast"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral Small 3.2 24B', 'Mistral AI', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'Mistral-Small-3.2-24B-Instruct-2506 is an updated 24B parameter model from Mistral optimized for instruction following, repetition reduction, and improved function calling.', 'Foundation model (text+image->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/mistral-small-3.2-24b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/mistral-small-3.2-24b-instruct', '[{"text":"Mistral Small 3.2 24B on OpenRouter","url":"https://openrouter.ai/mistralai/mistral-small-3.2-24b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemini 2.5 Pro Preview 06-05', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '1049k Context · Available via API', 'Gemini 2.5 Pro is Google’s state-of-the-art AI model designed for advanced reasoning, coding, mathematics, and scientific tasks.', 'Foundation model (text+image+file+audio->text) hosted on OpenRouter with 1049k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemini-2.5-pro-preview",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1049k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemini-2.5-pro-preview', '[{"text":"Gemini 2.5 Pro Preview 06-05 on OpenRouter","url":"https://openrouter.ai/google/gemini-2.5-pro-preview"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('R1 0528', 'DeepSeek AI', 'Model', 'Research', 'Proprietary', 2026, '164k Context · Available via API', 'May 28th update to the [original DeepSeek R1](/deepseek/deepseek-r1) Performance on par with [OpenAI o1](/openai/o1), but open-sourced and with fully open reasoning tokens.', 'Foundation model (text->text) hosted on OpenRouter with 164k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-r1-0528",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 164k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-r1-0528', '[{"text":"R1 0528 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-r1-0528"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Llama Guard 4 12B', 'Meta AI', 'Model', 'Multimodal', 'Proprietary', 2026, '164k Context · Available via API', 'Llama Guard 4 is a Llama 4 Scout-derived multimodal pretrained model, fine-tuned for content safety classification.', 'Foundation model (text+image->text) hosted on OpenRouter with 164k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta-llama/llama-guard-4-12b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 164k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/meta-llama/llama-guard-4-12b', '[{"text":"Llama Guard 4 12B on OpenRouter","url":"https://openrouter.ai/meta-llama/llama-guard-4-12b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 30B A3B', 'Alibaba (Qwen)', 'Model', 'Research', 'Proprietary', 2026, '41k Context · Available via API', 'Qwen3, the latest generation in the Qwen large language model series, features both dense and mixture-of-experts (MoE) architectures to excel in reasoning, multilingual support, and advanced agent tasks.', 'Foundation model (text->text) hosted on OpenRouter with 41k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-30b-a3b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 41k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-30b-a3b', '[{"text":"Qwen3 30B A3B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-30b-a3b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 14B', 'Alibaba (Qwen)', 'Model', 'Research', 'Proprietary', 2026, '41k Context · Available via API', 'Qwen3-14B is a dense 14.8B parameter causal language model from the Qwen3 series, designed for both complex reasoning and efficient dialogue.', 'Foundation model (text->text) hosted on OpenRouter with 41k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-14b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 41k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-14b', '[{"text":"Qwen3 14B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-14b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen3 32B', 'Alibaba (Qwen)', 'Model', 'Research', 'Proprietary', 2026, '131k Context · Available via API', 'Qwen3-32B is a dense 32.8B parameter causal language model from the Qwen3 series, optimized for both complex reasoning and efficient dialogue.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen3-32b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen3-32b', '[{"text":"Qwen3 32B on OpenRouter","url":"https://openrouter.ai/qwen/qwen3-32b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-4.1', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1048k Context · Available via API', 'GPT-4.1 is a flagship large language model optimized for advanced instruction following, real-world software engineering, and long-context reasoning.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1048k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-4.1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1048k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-4.1', '[{"text":"GPT-4.1 on OpenRouter","url":"https://openrouter.ai/openai/gpt-4.1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-4.1 Mini', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1048k Context · Available via API', 'GPT-4.1 Mini is a mid-sized model delivering performance competitive with GPT-4o at substantially lower latency and cost.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1048k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-4.1-mini",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1048k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-4.1-mini', '[{"text":"GPT-4.1 Mini on OpenRouter","url":"https://openrouter.ai/openai/gpt-4.1-mini"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-4.1 Nano', 'OpenAI', 'Model', 'Multimodal', 'Proprietary', 2026, '1048k Context · Available via API', 'For tasks that demand low latency, GPT‑4.1 nano is the fastest and cheapest model in the GPT-4.1 series.', 'Foundation model (text+image+file->text) hosted on OpenRouter with 1048k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "openai/gpt-4.1-nano",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1048k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/openai/gpt-4.1-nano', '[{"text":"GPT-4.1 Nano on OpenRouter","url":"https://openrouter.ai/openai/gpt-4.1-nano"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepSeek V3 0324', 'DeepSeek AI', 'Model', 'NLP', 'Proprietary', 2026, '164k Context · Available via API', 'DeepSeek V3, a 685B-parameter, mixture-of-experts model, is the latest iteration of the flagship chat model family from the DeepSeek team.', 'Foundation model (text->text) hosted on OpenRouter with 164k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "deepseek/deepseek-chat-v3-0324",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 164k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/deepseek/deepseek-chat-v3-0324', '[{"text":"DeepSeek V3 0324 on OpenRouter","url":"https://openrouter.ai/deepseek/deepseek-chat-v3-0324"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral Small 3.1 24B', 'Mistral AI', 'Model', 'Multimodal', 'Proprietary', 2026, '128k Context · Available via API', 'Mistral Small 3.1 24B Instruct is an upgraded variant of Mistral Small 3 (2501), featuring 24 billion parameters with advanced multimodal capabilities.', 'Foundation model (text+image->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/mistral-small-3.1-24b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/mistral-small-3.1-24b-instruct', '[{"text":"Mistral Small 3.1 24B on OpenRouter","url":"https://openrouter.ai/mistralai/mistral-small-3.1-24b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemma 3 4B', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'Gemma 3 introduces multimodality, supporting vision-language input and text outputs.', 'Foundation model (text+image->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemma-3-4b-it",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemma-3-4b-it', '[{"text":"Gemma 3 4B on OpenRouter","url":"https://openrouter.ai/google/gemma-3-4b-it"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemma 3 12B', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'Gemma 3 introduces multimodality, supporting vision-language input and text outputs.', 'Foundation model (text+image->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemma-3-12b-it",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemma-3-12b-it', '[{"text":"Gemma 3 12B on OpenRouter","url":"https://openrouter.ai/google/gemma-3-12b-it"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gemma 3 27B', 'Google DeepMind', 'Model', 'Multimodal', 'Proprietary', 2026, '131k Context · Available via API', 'Gemma 3 introduces multimodality, supporting vision-language input and text outputs.', 'Foundation model (text+image->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "google/gemma-3-27b-it",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/google/gemma-3-27b-it', '[{"text":"Gemma 3 27B on OpenRouter","url":"https://openrouter.ai/google/gemma-3-27b-it"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sonar Reasoning Pro', 'Perplexity', 'Model', 'Multimodal', 'Proprietary', 2026, '128k Context · Available via API', 'Note: Sonar Pro pricing includes Perplexity search pricing. See details here Sonar Reasoning Pro is a premier reasoning model powered by DeepSeek R1 with Chain of Thought (CoT).', 'Foundation model (text+image->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "perplexity/sonar-reasoning-pro",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/perplexity/sonar-reasoning-pro', '[{"text":"Sonar Reasoning Pro on OpenRouter","url":"https://openrouter.ai/perplexity/sonar-reasoning-pro"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sonar Pro', 'Perplexity', 'Model', 'Multimodal', 'Proprietary', 2026, '200k Context · Available via API', 'Note: Sonar Pro pricing includes Perplexity search pricing.', 'Foundation model (text+image->text) hosted on OpenRouter with 200k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "perplexity/sonar-pro",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 200k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/perplexity/sonar-pro', '[{"text":"Sonar Pro on OpenRouter","url":"https://openrouter.ai/perplexity/sonar-pro"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sonar Deep Research', 'Perplexity', 'Model', 'Research', 'Proprietary', 2026, '128k Context · Available via API', 'Sonar Deep Research is a research-focused model designed for multi-step retrieval, synthesis, and reasoning across complex topics.', 'Foundation model (text->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "perplexity/sonar-deep-research",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/perplexity/sonar-deep-research', '[{"text":"Sonar Deep Research on OpenRouter","url":"https://openrouter.ai/perplexity/sonar-deep-research"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Aion-RP 1.0 (8B)', 'AionLabs', 'Model', 'NLP', 'Proprietary', 2026, '33k Context · Available via API', 'Aion-RP-Llama-3.1-8B ranks the highest in the character evaluation portion of the RPBench-Auto benchmark, a roleplaying-specific variant of Arena-Hard-Auto, where LLMs evaluate each other’s responses.', 'Foundation model (text->text) hosted on OpenRouter with 33k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "aion-labs/aion-rp-llama-3.1-8b",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 33k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/aion-labs/aion-rp-llama-3.1-8b', '[{"text":"Aion-RP 1.0 (8B) on OpenRouter","url":"https://openrouter.ai/aion-labs/aion-rp-llama-3.1-8b"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen-Plus', 'Alibaba (Qwen)', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Qwen-Plus, based on the Qwen2.5 foundation model, is a 131K context model with a balanced performance, speed, and cost combination.', 'Foundation model (text->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "qwen/qwen-plus",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/qwen/qwen-plus', '[{"text":"Qwen-Plus on OpenRouter","url":"https://openrouter.ai/qwen/qwen-plus"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral Small 3', 'Mistral AI', 'Model', 'NLP', 'Open Weights', 2026, '33k Context · Available via API', 'Mistral Small 3 is a 24B-parameter language model optimized for low-latency performance across common AI tasks.', 'Foundation model (text->text) hosted on OpenRouter with 33k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/mistral-small-24b-instruct-2501",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 33k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/mistral-small-24b-instruct-2501', '[{"text":"Mistral Small 3 on OpenRouter","url":"https://openrouter.ai/mistralai/mistral-small-24b-instruct-2501"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sonar', 'Perplexity', 'Model', 'Multimodal', 'Proprietary', 2026, '127k Context · Available via API', 'Sonar is lightweight, affordable, fast, and simple to use — now featuring citations and the ability to customize sources.', 'Foundation model (text+image->text) hosted on OpenRouter with 127k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "perplexity/sonar",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 127k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/perplexity/sonar', '[{"text":"Sonar on OpenRouter","url":"https://openrouter.ai/perplexity/sonar"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Microsoft: Phi 4', 'Microsoft', 'Model', 'Research', 'Open Weights', 2026, '16k Context · Available via API', '[Microsoft Research](/microsoft) Phi-4 is designed to perform well in complex reasoning tasks and can operate efficiently in situations with limited memory or where quick responses are needed.', 'Foundation model (text->text) hosted on OpenRouter with 16k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "microsoft/phi-4",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 16k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/microsoft/phi-4', '[{"text":"Microsoft: Phi 4 on OpenRouter","url":"https://openrouter.ai/microsoft/phi-4"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Command R7B (12-2024)', 'Cohere', 'Model', 'NLP', 'Proprietary', 2026, '128k Context · Available via API', 'Command R7B (12-2024) is a small, fast update of the Command R+ model, delivered in December 2024.', 'Foundation model (text->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "cohere/command-r7b-12-2024",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/cohere/command-r7b-12-2024', '[{"text":"Command R7B (12-2024) on OpenRouter","url":"https://openrouter.ai/cohere/command-r7b-12-2024"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nova Lite 1.0', 'Amazon Web Services', 'Model', 'Multimodal', 'Proprietary', 2026, '300k Context · Available via API', 'Amazon Nova Lite 1.0 is a very low-cost multimodal model from Amazon that focused on fast processing of image, video, and text inputs to generate text output.', 'Foundation model (text+image->text) hosted on OpenRouter with 300k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "amazon/nova-lite-v1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 300k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/amazon/nova-lite-v1', '[{"text":"Nova Lite 1.0 on OpenRouter","url":"https://openrouter.ai/amazon/nova-lite-v1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nova Pro 1.0', 'Amazon Web Services', 'Model', 'Multimodal', 'Proprietary', 2026, '300k Context · Available via API', 'Amazon Nova Pro 1.0 is a capable multimodal model from Amazon focused on providing a combination of accuracy, speed, and cost for a wide range of tasks.', 'Foundation model (text+image->text) hosted on OpenRouter with 300k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "amazon/nova-pro-v1",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 300k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/amazon/nova-pro-v1', '[{"text":"Nova Pro 1.0 on OpenRouter","url":"https://openrouter.ai/amazon/nova-pro-v1"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Command R (08-2024)', 'Cohere', 'Model', 'NLP', 'Proprietary', 2026, '128k Context · Available via API', 'command-r-plus-08-2024 is an update of the [Command R+](/models/cohere/command-r-plus) with roughly 50% higher throughput and 25% lower latencies as compared to the previous Command R+ version, while keeping the hardware footprint.', 'Foundation model (text->text) hosted on OpenRouter with 128k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "cohere/command-r-08-2024",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 128k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/cohere/command-r-08-2024', '[{"text":"Command R (08-2024) on OpenRouter","url":"https://openrouter.ai/cohere/command-r-08-2024"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Llama 3.1 70B Instruct', 'Meta AI', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'Meta''s latest class of model (Llama 3.1) launched with a variety of sizes & flavors. This 70B instruct-tuned version is optimized for high quality dialogue usecases.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta-llama/llama-3.1-70b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/meta-llama/llama-3.1-70b-instruct', '[{"text":"Llama 3.1 70B Instruct on OpenRouter","url":"https://openrouter.ai/meta-llama/llama-3.1-70b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Llama 3.1 8B Instruct', 'Meta AI', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'Meta''s latest class of model (Llama 3.1) launched with a variety of sizes & flavors. This 8B instruct-tuned version is fast and efficient.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "meta-llama/llama-3.1-8b-instruct",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/meta-llama/llama-3.1-8b-instruct', '[{"text":"Llama 3.1 8B Instruct on OpenRouter","url":"https://openrouter.ai/meta-llama/llama-3.1-8b-instruct"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Mistral Nemo', 'Mistral AI', 'Model', 'NLP', 'Proprietary', 2026, '131k Context · Available via API', 'A 12B parameter model with a 128k token context length built by Mistral in collaboration with NVIDIA.', 'Foundation model (text->text) hosted on OpenRouter with 131k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "mistralai/mistral-nemo",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 131k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/mistralai/mistral-nemo', '[{"text":"Mistral Nemo on OpenRouter","url":"https://openrouter.ai/mistralai/mistral-nemo"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Switchyard', 'NVIDIA', 'Model', 'NLP', 'Proprietary', 2026, '1000k Context · Available via API', 'Switchyard is an open-source model routing system that switches between multiple models to optimize the cost of requests.', 'Foundation model (text->text) hosted on OpenRouter with 1000k Context support.', 'import OpenAI from "openai";
const openai = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY
});
const response = await openai.chat.completions.create({
  model: "nvidia/switchyard",
  messages: [{ role: "user", content: "Hello!" }]
});', 'Context Window: 1000k Context, Available via OpenRouter API', 'Requires OpenRouter API key and token usage credits.', 'https://openrouter.ai/nvidia/switchyard', '[{"text":"Switchyard on OpenRouter","url":"https://openrouter.ai/nvidia/switchyard"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Direct3D-v3', 'Comfy-Org', 'Model', 'Computer Vision', 'MIT', 2026, 'Open Weights', 'High-resolution image-to-3D generative mesh reconstruction model packaged for ComfyUI workflows under the MIT license.', 'Comfy-Org image to 3d architecture with open weights.', 'from transformers import AutoModel, AutoTokenizer

model = AutoModel.from_pretrained("Comfy-Org/Direct3D-v3", device_map="auto")', 'Hugging Face Likes: 364, Downloads: 68,789', 'Requires GPU VRAM or quantization for local inference.', 'https://huggingface.co/Comfy-Org/Direct3D-v3', '[{"text":"Comfy-Org/Direct3D-v3 on Hugging Face","url":"https://huggingface.co/Comfy-Org/Direct3D-v3"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nemotron-Labs-Cascade-3-30B-A3B', 'NVIDIA', 'Model', 'Research', 'Open Weights', 2026, 'Open Weights', '30B total (3B active) Mixture-of-Experts reasoning model from NVIDIA Nemotron Labs trained with cascade reinforcement learning.', 'NVIDIA text generation architecture with open weights.', 'from transformers import AutoModel, AutoTokenizer

model = AutoModel.from_pretrained("nvidia/Nemotron-Labs-Cascade-3-30B-A3B", device_map="auto")', 'Hugging Face Likes: 190, Downloads: 1,392', 'Requires GPU VRAM or quantization for local inference.', 'https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B', '[{"text":"nvidia/Nemotron-Labs-Cascade-3-30B-A3B on Hugging Face","url":"https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NVIDIA-Nemotron-3.5-Decision-8B', 'NVIDIA', 'Model', 'NLP', 'OpenMDW-1.1', 2026, 'Open Weights', '8B decision and tool-routing foundation model in NVIDIA Nemotron 3.5 engineered for low-latency agentic orchestration.', 'NVIDIA feature extraction architecture with open weights.', 'from transformers import AutoModel, AutoTokenizer

model = AutoModel.from_pretrained("nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16", device_map="auto")', 'Hugging Face Likes: 215, Downloads: 5,885', 'Requires GPU VRAM or quantization for local inference.', 'https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16', '[{"text":"nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16 on Hugging Face","url":"https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('EmbeddingGemma Biomed', 'Google DeepMind', 'Model', 'Research', 'Open Weights', 2026, 'Open Weights', 'Biomedical domain embedding model built on Google EmbeddingGemma for clinical literature retrieval and semantic search.', 'Google DeepMind feature extraction architecture with open weights.', 'from transformers import AutoModel, AutoTokenizer

model = AutoModel.from_pretrained("google/embeddinggemma-biomed", device_map="auto")', 'Hugging Face Likes: 158, Downloads: 1,133', 'Requires GPU VRAM or quantization for local inference.', 'https://huggingface.co/google/embeddinggemma-biomed', '[{"text":"google/embeddinggemma-biomed on Hugging Face","url":"https://huggingface.co/google/embeddinggemma-biomed"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Relic-Y2K-20B-Chat', 'GeneralReasoning', 'Model', 'NLP', 'Apache-2.0', 2026, 'Open Weights', '20B conversational and point-in-time historical reasoning model trained exclusively on pre-2000 knowledge distributions.', 'GeneralReasoning text generation architecture with open weights.', 'from transformers import AutoModel, AutoTokenizer

model = AutoModel.from_pretrained("GeneralReasoning/Relic-Y2K-20B-Chat", device_map="auto")', 'Hugging Face Likes: 203, Downloads: 1,153', 'Requires GPU VRAM or quantization for local inference.', 'https://huggingface.co/GeneralReasoning/Relic-Y2K-20B-Chat', '[{"text":"GeneralReasoning/Relic-Y2K-20B-Chat on Hugging Face","url":"https://huggingface.co/GeneralReasoning/Relic-Y2K-20B-Chat"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Anthropic Economic Index', 'Anthropic', 'Dataset', 'Research', 'MIT', 2026, '10M<n<100M', 'Open empirical dataset by Anthropic measuring real-world AI adoption, task delegation, and economic impact across occupations.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("Anthropic/EconomicIndex")', 'Hugging Face Likes: 716, Downloads: 27,654', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/Anthropic/EconomicIndex', '[{"text":"Anthropic/EconomicIndex on Hugging Face Datasets","url":"https://huggingface.co/datasets/Anthropic/EconomicIndex"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hermes Function Calling v1', 'Nous Research', 'Dataset', 'AI Coding', 'Apache-2.0', 2026, '10K<n<100K', 'Structured multi-turn function calling and JSON schema tool-use dataset curated by Nous Research for training agentic LLMs.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("NousResearch/hermes-function-calling-v1")', 'Hugging Face Likes: 773, Downloads: 31,609', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/NousResearch/hermes-function-calling-v1', '[{"text":"NousResearch/hermes-function-calling-v1 on Hugging Face Datasets","url":"https://huggingface.co/datasets/NousResearch/hermes-function-calling-v1"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('IndicVoices', 'AI4Bharat', 'Dataset', 'Audio', 'CC-BY-4.0', 2026, '1M<n<10M', 'Large-scale multilingual Indian speech dataset covering natural conversational audio and transcriptions across 22 Indian languages.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("ai4bharat/IndicVoices")', 'Hugging Face Likes: 347, Downloads: 35,637', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/ai4bharat/IndicVoices', '[{"text":"ai4bharat/IndicVoices on Hugging Face Datasets","url":"https://huggingface.co/datasets/ai4bharat/IndicVoices"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CT-RATE', 'CT-RATE', 'Dataset', 'Computer Vision', 'CC-BY-NC-SA-4.0', 2026, '10K<n<100K', 'Large-scale 3D chest computed tomography medical imaging dataset pairing volumetric CT scans with radiology text reports.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("ibrahimhamamci/CT-RATE")', 'Hugging Face Likes: 751, Downloads: 165,228', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/ibrahimhamamci/CT-RATE', '[{"text":"ibrahimhamamci/CT-RATE on Hugging Face Datasets","url":"https://huggingface.co/datasets/ibrahimhamamci/CT-RATE"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NVIDIA Form-HOI', 'NVIDIA', 'Dataset', 'Computer Vision', 'CC-BY-4.0', 2026, '1K<n<10K', '3D human-object interaction dataset published by NVIDIA for spatial understanding and embodied manipulation research.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("nvidia/form-hoi")', 'Hugging Face Likes: 157, Downloads: 26,711', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/nvidia/form-hoi', '[{"text":"nvidia/form-hoi on Hugging Face Datasets","url":"https://huggingface.co/datasets/nvidia/form-hoi"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenPhysics-Bench', 'OpenPhysics-Bench', 'Dataset', 'Research', 'Open Data', 2026, 'n<1K', 'Physics reasoning benchmark evaluating multimodal and symbolic problem-solving across mechanics, electromagnetism, and thermodynamics.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("OpenPhysics-Bench/openphysics-bench")', 'Hugging Face Likes: 111, Downloads: 14,748', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/OpenPhysics-Bench/openphysics-bench', '[{"text":"OpenPhysics-Bench/openphysics-bench on Hugging Face Datasets","url":"https://huggingface.co/datasets/OpenPhysics-Bench/openphysics-bench"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('SYNTH-OCR', 'PleIAs', 'Dataset', 'Computer Vision', 'Apache-2.0', 2026, '100K<n<1M', 'Synthetic multilingual optical character recognition and complex document layout dataset generated by PleIAs.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("PleIAs/SYNTH-OCR")', 'Hugging Face Likes: 86, Downloads: 1,544', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/PleIAs/SYNTH-OCR', '[{"text":"PleIAs/SYNTH-OCR on Hugging Face Datasets","url":"https://huggingface.co/datasets/PleIAs/SYNTH-OCR"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('WikiText-103', 'Salesforce', 'Dataset', 'NLP', 'CC-BY-SA-3.0', 2026, '1M<n<10M', 'Classic language modeling benchmark curated from verified Good and Featured Wikipedia articles for perplexity evaluation.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("Salesforce/wikitext")', 'Hugging Face Likes: 833, Downloads: 4,273,997', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/Salesforce/wikitext', '[{"text":"Salesforce/wikitext on Hugging Face Datasets","url":"https://huggingface.co/datasets/Salesforce/wikitext"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MALiBU3D', 'LouisGeist', 'Dataset', 'Computer Vision', 'etalab-2.0', 2026, '100K<n<1M', 'Curated 3D object and scene geometry dataset for generative 3D modeling and reconstruction evaluation.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("LouisGeist/MALiBU3D")', 'Hugging Face Likes: 131, Downloads: 6,620', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/LouisGeist/MALiBU3D', '[{"text":"LouisGeist/MALiBU3D on Hugging Face Datasets","url":"https://huggingface.co/datasets/LouisGeist/MALiBU3D"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('AntBench', 'Hugging Face', 'Dataset', 'Research', 'Apache-2.0', 2026, 'n<1K', 'Multi-agent and swarm evaluation dataset published by Hugging Face Swarms for benchmarking collaborative reasoning.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("HuggingFaceSwarms/antbench")', 'Hugging Face Likes: 69, Downloads: 1,916', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/HuggingFaceSwarms/antbench', '[{"text":"HuggingFaceSwarms/antbench on Hugging Face Datasets","url":"https://huggingface.co/datasets/HuggingFaceSwarms/antbench"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Home Voice Commands', 'domdomegg', 'Dataset', 'Audio', 'CC-BY-4.0', 2026, '10K<n<100K', 'Clean smart-home spoken command audio corpus for lightweight speech intent recognition and wake-word tuning.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("domdomegg/home-voice-commands")', 'Hugging Face Likes: 156, Downloads: 506', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/domdomegg/home-voice-commands', '[{"text":"domdomegg/home-voice-commands on Hugging Face Datasets","url":"https://huggingface.co/datasets/domdomegg/home-voice-commands"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CyberPlayground Bench', 'CyberPlayground', 'Dataset', 'AI Coding', 'Open Data', 2026, 'n<1K', 'Security assessment and vulnerability analysis benchmark evaluating autonomous cyber-defense and auditing agents.', 'Parquet / Arrow structured dataset hosted on Hugging Face Hub.', 'from datasets import load_dataset

dataset = load_dataset("cyberplayground-bench/cyberplayground")', 'Hugging Face Likes: 35, Downloads: 969', 'Subject to dataset licensing terms and domain evaluation scope.', 'https://huggingface.co/datasets/cyberplayground-bench/cyberplayground', '[{"text":"cyberplayground-bench/cyberplayground on Hugging Face Datasets","url":"https://huggingface.co/datasets/cyberplayground-bench/cyberplayground"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Transformers', 'Hugging Face', 'Framework', 'NLP', 'Apache-2.0', 2018, 'Python Library', 'Industry-standard model-definition framework providing unified APIs and pretrained weights for text, vision, audio, and multimodal foundation models across PyTorch and JAX.', 'Modular Python framework offering AutoModel/AutoTokenizer abstractions, pipeline runners, and quantized device mapping.', 'pip install transformers
python -c "from transformers import pipeline; print(pipeline(''sentiment-analysis'')(''AiVerse is awesome''))"', '150k+ GitHub Stars, standard backend for Hugging Face Hub', 'Large foundation models require local GPU VRAM or remote inference offloading.', 'https://huggingface.co/docs/transformers', '[{"text":"Transformers Official Site","url":"https://huggingface.co/docs/transformers"},{"text":"huggingface/transformers on GitHub","url":"https://github.com/huggingface/transformers"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Accelerate', 'Hugging Face', 'Framework', 'MLOps', 'Apache-2.0', 2021, 'Python Library', 'PyTorch distributed training and inference launcher enabling seamless execution across single GPUs, multi-GPU nodes, TPUs, and mixed-precision setups with minimal boilerplate.', 'Distributed PyTorch wrapper supporting FSDP, DeepSpeed, Megatron-LM, and Big Model Inference.', 'pip install accelerate
accelerate config && accelerate launch train.py', '9k+ GitHub Stars, native integration across Hugging Face Trainer & Diffusers', 'Designed specifically around PyTorch training and inference loops.', 'https://huggingface.co/docs/accelerate', '[{"text":"Accelerate Official Site","url":"https://huggingface.co/docs/accelerate"},{"text":"huggingface/accelerate on GitHub","url":"https://github.com/huggingface/accelerate"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PEFT', 'Hugging Face', 'Framework', 'MLOps', 'Apache-2.0', 2022, 'Python Library', 'Parameter-Efficient Fine-Tuning library by Hugging Face enabling LoRA, QLoRA, Prefix Tuning, and AdaLoRA adaptation of large models on consumer GPUs.', 'Adapter injection layer wrapping PyTorch and Transformers modules with lightweight trainable matrices.', 'pip install peft
from peft import LoraConfig, get_peft_model', 'GitHub Stars: 22,034, Forks: 2,749', 'Adapter weights depend on access to the underlying base model checkpoint.', 'https://huggingface.co/docs/peft', '[{"text":"PEFT Official Site","url":"https://huggingface.co/docs/peft"},{"text":"huggingface/peft on GitHub","url":"https://github.com/huggingface/peft"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenAI Agents SDK', 'OpenAI', 'Framework', 'AI Coding', 'MIT', 2025, 'Python SDK', 'Lightweight, production-focused multi-agent Python framework from OpenAI featuring handoffs, guardrails, sessions, and built-in tracing.', 'Composable agent loop with typed function tools, agent handoffs, input/output guardrails, and tracing spans.', 'pip install openai-agents', 'GitHub Stars: 31,379, Forks: 5,276', 'Requires Python runtime and compatible LLM API provider.', 'https://openai.github.io/openai-agents-python/', '[{"text":"OpenAI Agents SDK Official Site","url":"https://openai.github.io/openai-agents-python/"},{"text":"openai/openai-agents-python on GitHub","url":"https://github.com/openai/openai-agents-python"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Haystack', 'deepset', 'Framework', 'NLP', 'Apache-2.0', 2019, 'Python Framework', 'Open-source AI orchestration framework by deepset for building context-engineered, production-ready RAG pipelines, search systems, and tool-using agents.', 'Directed graph pipeline runtime connecting retrievers, embedders, rankers, and LLM generators.', 'pip install haystack-ai', 'GitHub Stars: 27,273, Forks: 3,622', 'Complex pipeline graphs require component serialization and index setup.', 'https://haystack.deepset.ai', '[{"text":"Haystack Official Site","url":"https://haystack.deepset.ai"},{"text":"deepset-ai/haystack on GitHub","url":"https://github.com/deepset-ai/haystack"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LightRAG', 'HKUDS', 'Framework', 'Research', 'MIT', 2024, 'Python Framework', 'Fast graph-enhanced Retrieval-Augmented Generation framework combining dual-level entity-relation graphs with vector retrieval for incremental knowledge updates.', 'Graph-augmented RAG engine indexing entity relationships and document chunks with incremental merge.', 'pip install lightrag-hku', 'GitHub Stars: 41,231, Forks: 5,931 (EMNLP 2025)', 'Graph extraction during ingestion incurs extra LLM token calls.', 'https://github.com/HKUDS/LightRAG', '[{"text":"LightRAG Official Site","url":"https://github.com/HKUDS/LightRAG"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Crawl4AI', 'Crawl4AI', 'Framework', 'Productivity', 'Apache-2.0', 2024, 'Python Crawler', 'Open-source LLM-friendly asynchronous web crawler and markdown extraction framework engineered for AI agents and RAG ingestion pipelines.', 'Playwright-backed async browser crawler with CSS/LLM schema extraction and clean markdown output.', 'pip install crawl4ai && crawl4ai-setup', 'GitHub Stars: 89,183, Forks: 9,337', 'Headless browser rendering requires Chromium runtime dependencies.', 'https://github.com/unclecode/crawl4ai', '[{"text":"Crawl4AI Official Site","url":"https://github.com/unclecode/crawl4ai"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Gradio', 'Hugging Face', 'Framework', 'Multimodal', 'Apache-2.0', 2019, 'Python Web UI SDK', 'Rapid Python UI framework for building interactive machine learning demos, chat interfaces, audio/image showcases, and Hugging Face Spaces.', 'Python backend paired with Svelte-based web components, WebRTC streaming, and automatic REST API generation.', 'pip install gradio', '38k+ GitHub Stars, powers tens of thousands of Hugging Face Spaces', 'Stateful multi-tenant enterprise apps require custom queue and auth configuration.', 'https://www.gradio.app', '[{"text":"Gradio Official Site","url":"https://www.gradio.app"},{"text":"gradio-app/gradio on GitHub","url":"https://github.com/gradio-app/gradio"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Streamlit', 'Snowflake', 'Framework', 'Productivity', 'Apache-2.0', 2019, 'Python Data App SDK', 'Open-source Python framework for turning data scripts, LLM prototypes, and evaluation dashboards into shareable web applications in minutes.', 'Reactive script-rerun execution engine with built-in chat elements, charting, and session state.', 'pip install streamlit && streamlit run app.py', '40k+ GitHub Stars, widely adopted across ML & data teams', 'Full-script rerun model requires caching annotations for heavy ML state.', 'https://streamlit.io', '[{"text":"Streamlit Official Site","url":"https://streamlit.io"},{"text":"streamlit/streamlit on GitHub","url":"https://github.com/streamlit/streamlit"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Chainlit', 'Chainlit', 'Framework', 'NLP', 'Apache-2.0', 2023, 'Python Chat UI SDK', 'Open-source Python framework for building conversational AI applications with step-by-step tool call visualization, file uploads, and OAuth support.', 'Async Python event-hook runtime with React chat frontend and LangChain/LlamaIndex/OpenAI integrations.', 'pip install chainlit && chainlit run app.py', '10k+ GitHub Stars', 'Primarily focused on conversational and agentic UI flows.', 'https://chainlit.io', '[{"text":"Chainlit Official Site","url":"https://chainlit.io"},{"text":"Chainlit/chainlit on GitHub","url":"https://github.com/Chainlit/chainlit"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MLflow', 'MLflow', 'Framework', 'MLOps', 'Apache-2.0', 2018, 'MLOps Suite', 'Open-source AI engineering platform for experiment tracking, LLM tracing, prompt evaluation, model registry, and production deployment.', 'Tracking server, artifact store, OpenTelemetry-compatible GenAI tracing, and model packaging layer.', 'pip install mlflow && mlflow ui', 'GitHub Stars: 29,296, Forks: 6,761', 'Production multi-user setups require external relational DB and object storage.', 'https://mlflow.org', '[{"text":"MLflow Official Site","url":"https://mlflow.org"},{"text":"mlflow/mlflow on GitHub","url":"https://github.com/mlflow/mlflow"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Apache Airflow', 'Apache Software Foundation', 'Framework', 'MLOps', 'Apache-2.0', 2015, 'Python Orchestrator', 'Battle-tested platform to programmatically author, schedule, and monitor complex data and machine learning training DAG workflows.', 'Python DAG scheduler, metadata database, and distributed Celery/Kubernetes task executors.', 'pip install apache-airflow', 'GitHub Stars: 47,987, Forks: 18,649', 'Designed for batch scheduled pipelines rather than ultra-low-latency streaming.', 'https://airflow.apache.org/', '[{"text":"Apache Airflow Official Site","url":"https://airflow.apache.org/"},{"text":"apache/airflow on GitHub","url":"https://github.com/apache/airflow"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Dagster', 'Dagster', 'Framework', 'MLOps', 'Apache-2.0', 2018, 'Python Orchestrator', 'Asset-oriented data and ML pipeline orchestrator providing strong typing, local testing, data lineage, and observable asset materialization.', 'Software-defined asset graph with pluggable I/O managers, sensors, and Kubernetes/Docker run launchers.', 'pip install dagster dagster-webserver && dagster dev', 'GitHub Stars: 16,562, Forks: 2,501', 'Requires adopting asset-graph abstractions for existing legacy scripts.', 'https://dagster.io', '[{"text":"Dagster Official Site","url":"https://dagster.io"},{"text":"dagster-io/dagster on GitHub","url":"https://github.com/dagster-io/dagster"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Argo Workflows', 'Argo Project', 'Framework', 'MLOps', 'Apache-2.0', 2017, 'Kubernetes Engine', 'Container-native workflow engine for orchestrating parallel ML training, batch inference, and CI/CD pipelines natively on Kubernetes.', 'Kubernetes Custom Resource Definition (CRD) controller executing each workflow step as an isolated pod.', 'kubectl apply -n argo -f https://github.com/argoproj/argo-workflows/releases/latest/download/install.yaml', 'GitHub Stars: 17,166, Forks: 3,780', 'Requires a Kubernetes cluster for execution.', 'https://argo-workflows.readthedocs.io/', '[{"text":"Argo Workflows Official Site","url":"https://argo-workflows.readthedocs.io/"},{"text":"argoproj/argo-workflows on GitHub","url":"https://github.com/argoproj/argo-workflows"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DVC', 'DVC', 'Framework', 'MLOps', 'Apache-2.0', 2017, 'CLI & Python Tool', 'Data Version Control system enabling Git-like versioning of large ML datasets, model weights, and reproducible experiment pipelines.', 'Content-addressable storage metadata tracked in Git alongside remote S3/GCS/Azure object caches.', 'pip install dvc && dvc init', 'GitHub Stars: 16,058, Forks: 1,364', 'Requires configuring external cloud or NAS remote storage for large binary artifacts.', 'https://dvc.org', '[{"text":"DVC Official Site","url":"https://dvc.org"},{"text":"treeverse/dvc on GitHub","url":"https://github.com/treeverse/dvc"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Ray', 'Ray', 'Framework', 'MLOps', 'Apache-2.0', 2016, 'Distributed Runtime', 'Unified distributed AI compute engine powering scalable reinforcement learning, distributed training, hyperparameter tuning, and Ray Serve model inference.', 'Distributed actor/task scheduler with shared-memory object store and autoscaling cluster libraries.', 'pip install "ray[default]"', 'GitHub Stars: 44,562, Forks: 8,417', 'Multi-node cluster orchestration introduces operational overhead for small single-GPU workloads.', 'https://ray.io', '[{"text":"Ray Official Site","url":"https://ray.io"},{"text":"ray-project/ray on GitHub","url":"https://github.com/ray-project/ray"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('BentoML', 'BentoML', 'Framework', 'MLOps', 'Apache-2.0', 2019, 'Serving Framework', 'Unified model serving and inference packaging framework simplifying multi-model APIs, adaptive batching, and Kubernetes/cloud container builds.', 'Python service definitions compiled into standardized OCI-ready Bento containers with async workers.', 'pip install bentoml && bentoml serve service:svc', '8k+ GitHub Stars', 'Production cluster autoscaling relies on Kubernetes or BentoCloud deployment.', 'https://bentoml.com', '[{"text":"BentoML Official Site","url":"https://bentoml.com"},{"text":"bentoml/BentoML on GitHub","url":"https://github.com/bentoml/BentoML"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenViking', 'ByteDance', 'Framework', 'MLOps', 'AGPL-3.0', 2026, 'Context Database', 'Self-evolving context database for AI agents unifying long-term agent memory, hierarchical RAG knowledge, and reusable skill stores.', 'Filesystem-inspired hierarchical context engine organizing episodic memory, knowledge, and agent skills.', 'git clone https://github.com/volcengine/OpenViking', 'GitHub Stars: 43,857, Forks: 3,729', 'AGPL-3.0 license requires compliance for hosted network modifications.', 'https://openviking.ai', '[{"text":"OpenViking Official Site","url":"https://openviking.ai"},{"text":"volcengine/OpenViking on GitHub","url":"https://github.com/volcengine/OpenViking"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Cognee', 'Cognee', 'Framework', 'MLOps', 'Apache-2.0', 2023, 'Python Memory SDK', 'Open-source agent memory SDK transforming unstructured documents and conversations into persistent knowledge graphs and vector embeddings.', 'ECL (Extract, Cognify, Load) pipeline unifying graph databases and vector stores for agent memory.', 'pip install cognee', 'GitHub Stars: 34,088, Forks: 3,628', 'Graph construction depends on configured LLM extraction endpoints.', 'https://www.cognee.ai', '[{"text":"Cognee Official Site","url":"https://www.cognee.ai"},{"text":"topoteretes/cognee on GitHub","url":"https://github.com/topoteretes/cognee"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Memvid', 'Memvid', 'Framework', 'MLOps', 'Apache-2.0', 2025, 'Single-File Memory', 'Serverless single-file memory layer for AI agents replacing heavy vector database infrastructure with portable, fast semantic indexing.', 'Portable single-file compressed knowledge container with local semantic search and instant append.', 'pip install memvid', 'GitHub Stars: 17,461, Forks: 1,460', 'Optimized for single-file portable agent workloads rather than distributed multi-tenant clusters.', 'https://www.memvid.com', '[{"text":"Memvid Official Site","url":"https://www.memvid.com"},{"text":"memvid/memvid on GitHub","url":"https://github.com/memvid/memvid"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PageIndex', 'VectifyAI', 'Framework', 'Research', 'MIT', 2025, 'Python SDK', 'Vectorless, reasoning-based RAG indexing framework building hierarchical document trees for precise long-document navigation without chunk loss.', 'Tree-structured table-of-contents index navigated via LLM reasoning rather than flat cosine similarity.', 'git clone https://github.com/VectifyAI/PageIndex', 'GitHub Stars: 41,395, Forks: 3,555', 'Tree traversal incurs sequential LLM reasoning calls per query.', 'https://pageindex.ai', '[{"text":"PageIndex Official Site","url":"https://pageindex.ai"},{"text":"VectifyAI/PageIndex on GitHub","url":"https://github.com/VectifyAI/PageIndex"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('VoltAgent', 'VoltAgent', 'Framework', 'AI Coding', 'MIT', 2025, 'TypeScript SDK', 'Open-source TypeScript AI agent engineering framework with visual observability, memory management, tool orchestration, and MCP support.', 'TypeScript modular agent runtime with built-in telemetry UI and multi-provider adapters.', 'npm create voltagent-app@latest', 'GitHub Stars: 11,188, Forks: 1,255', 'Targets Node.js / TypeScript environments.', 'https://voltagent.dev', '[{"text":"VoltAgent Official Site","url":"https://voltagent.dev"},{"text":"VoltAgent/voltagent on GitHub","url":"https://github.com/VoltAgent/voltagent"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PraisonAI', 'PraisonAI', 'Framework', 'Productivity', 'MIT', 2024, 'Python Framework', 'Open-source Python framework for building and deploying multi-agent teams with native Telegram, Discord, Slack, and CLI integration.', 'Low-code multi-agent orchestrator supporting 100+ LLMs, MCP tools, and memory persistence.', 'pip install praisonaiagents', 'GitHub Stars: 10,557, Forks: 1,741', 'Requires external LLM API keys or local Ollama server.', 'https://praison.ai', '[{"text":"PraisonAI Official Site","url":"https://praison.ai"},{"text":"MervinPraison/PraisonAI on GitHub","url":"https://github.com/MervinPraison/PraisonAI"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('AdalFlow', 'SylphAI', 'Framework', 'NLP', 'MIT', 2024, 'Python Library', 'PyTorch-inspired Python library to build and auto-optimize LLM task pipelines, prompts, and few-shot demonstrations via textual gradients.', 'Composable Component/Parameter DAG with LLM-AutoDiff prompt optimization.', 'pip install adalflow', 'GitHub Stars: 4,241, Forks: 397', 'Automated prompt optimization requires labeled evaluation split and optimizer LLM budget.', 'http://adalflow.sylph.ai/', '[{"text":"AdalFlow Official Site","url":"http://adalflow.sylph.ai/"},{"text":"SylphAI-Inc/AdalFlow on GitHub","url":"https://github.com/SylphAI-Inc/AdalFlow"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('BeeAI Framework', 'IBM', 'Framework', 'AI Coding', 'Apache-2.0', 2024, 'Python & TypeScript', 'Production-ready open-source framework by IBM Research for building reliable multi-agent workflows in both Python and TypeScript.', 'Dual-language typed workflow runtime with structured constraints, memory, and MCP tooling.', 'pip install beeai-framework', 'GitHub Stars: 3,468, Forks: 580', 'Enterprise observability requires pairing with OpenTelemetry collectors.', 'http://framework.beeai.dev', '[{"text":"BeeAI Framework Official Site","url":"http://framework.beeai.dev"},{"text":"i-am-bee/beeai-framework on GitHub","url":"https://github.com/i-am-bee/beeai-framework"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PaddleOCR', 'Baidu', 'Framework', 'Computer Vision', 'Apache-2.0', 2020, 'Python OCR Toolkit', 'Ultra-lightweight multilingual OCR and document-parsing toolkit turning PDFs, tables, formulas, and scene images into structured JSON/Markdown.', 'PP-OCR detection/recognition pipelines combined with PP-Structure layout and table parsing.', 'pip install paddleocr', 'GitHub Stars: 94,688, Forks: 11,834', 'Requires PaddlePaddle runtime environment.', 'https://www.paddleocr.com', '[{"text":"PaddleOCR Official Site","url":"https://www.paddleocr.com"},{"text":"PaddlePaddle/PaddleOCR on GitHub","url":"https://github.com/PaddlePaddle/PaddleOCR"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CUA', 'CUA', 'Framework', 'AI Coding', 'MIT', 2025, 'Sandboxes & Drivers', 'Open-source computer-use infrastructure providing high-speed macOS/Linux/Windows virtual sandboxes, UI drivers, and training benchmarks for desktop agents.', 'Lume/QEMU virtualization drivers paired with MCP-compatible mouse/keyboard/screen agent SDK.', 'pip install cua-computer cua-agent', 'GitHub Stars: 36,411, Forks: 2,754', 'Full OS sandbox execution requires hardware virtualization support.', 'https://cua.ai', '[{"text":"CUA Official Site","url":"https://cua.ai"},{"text":"trycua/cua on GitHub","url":"https://github.com/trycua/cua"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('vLLM Omni', 'UC Berkeley (BAIR)', 'Framework', 'Multimodal', 'Apache-2.0', 2025, 'Inference Engine', 'Extension of vLLM engineered for high-throughput serving of omni-modality models generating text, audio, image, and video outputs.', 'PagedAttention and disaggregated multi-stage pipeline runtime extending vLLM to non-autoregressive decoders.', 'pip install vllm-omni', 'GitHub Stars: 8,400, Forks: 2,414', 'Requires Linux CUDA GPUs for production serving.', 'https://docs.vllm.ai/projects/vllm-omni', '[{"text":"vLLM Omni Official Site","url":"https://docs.vllm.ai/projects/vllm-omni"},{"text":"vllm-project/vllm-omni on GitHub","url":"https://github.com/vllm-project/vllm-omni"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('NVIDIA Dynamo', 'NVIDIA', 'Framework', 'MLOps', 'Apache-2.0', 2025, 'Distributed Inference', 'Datacenter-scale distributed inference serving framework by NVIDIA featuring disaggregated prefill/decode, KV-cache routing, and GPU elasticity.', 'Rust/Python planner, smart KV router, and NIXL GPU-to-GPU memory transfer runtime.', 'pip install ai-dynamo', 'GitHub Stars: 8,741, Forks: 2,044', 'Designed for multi-GPU NVIDIA datacenter deployments.', 'https://docs.nvidia.com/dynamo/latest', '[{"text":"NVIDIA Dynamo Official Site","url":"https://docs.nvidia.com/dynamo/latest"},{"text":"ai-dynamo/dynamo on GitHub","url":"https://github.com/ai-dynamo/dynamo"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Scrapling', 'Scrapling', 'Framework', 'Productivity', 'BSD-3-Clause', 2024, 'Python Library', 'Adaptive web scraping and parsing framework with stealth fetchers, selector resilience, and MCP integration for AI data collection workflows.', 'Adaptive DOM parser with fingerprint-evading HTTP/browser fetchers and parallel crawl workers.', 'pip install scrapling', 'GitHub Stars: 109,935, Forks: 11,609', 'Browser-backed dynamic scraping requires Playwright installation.', 'https://scrapling.readthedocs.io/en/latest/', '[{"text":"Scrapling Official Site","url":"https://scrapling.readthedocs.io/en/latest/"},{"text":"D4Vinci/Scrapling on GitHub","url":"https://github.com/D4Vinci/Scrapling"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('stable-diffusion.cpp', 'leejet', 'Framework', 'Image Generation', 'MIT', 2023, 'C/C++ Runtime', 'Zero-dependency pure C/C++ inference engine built on GGML for running Stable Diffusion, FLUX, Wan, and Qwen-Image models locally across CPU and GPU.', 'Lightweight GGML tensor runtime supporting GGUF diffusion checkpoints, LoRA, ControlNet, and Flash Attention.', 'git clone https://github.com/leejet/stable-diffusion.cpp', 'GitHub Stars: 8,384, Forks: 1,065', 'CLI-focused runtime without built-in visual node editor.', 'https://github.com/leejet/stable-diffusion.cpp', '[{"text":"stable-diffusion.cpp Official Site","url":"https://github.com/leejet/stable-diffusion.cpp"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('GPT-SoVITS', 'Bilibili', 'Framework', 'Audio', 'MIT', 2024, 'Voice Cloning Engine', 'Few-shot voice cloning and zero-shot multilingual TTS framework capable of training high-fidelity speech synthesis from a single minute of reference audio.', 'Autoregressive semantic token GPT paired with SoVITS acoustic vocoder and WebUI trainer.', 'git clone https://github.com/bilibili/GPT-SoVITS', 'GitHub Stars: 64,678, Forks: 6,867', 'Fine-tuning custom voice models requires CUDA GPU VRAM.', 'https://github.com/bilibili/GPT-SoVITS', '[{"text":"GPT-SoVITS Official Site","url":"https://github.com/bilibili/GPT-SoVITS"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Coqui TTS', 'Coqui AI', 'Framework', 'Audio', 'MPL-2.0', 2020, 'Python TTS Toolkit', 'Battle-tested open-source deep learning toolkit for Text-to-Speech synthesis, XTTS voice cloning, and neural vocoder training.', 'Modular PyTorch speech library supporting XTTS, VITS, Tortoise, Bark, and HiFiGAN vocoders.', 'pip install TTS', 'GitHub Stars: 46,347, Forks: 6,172', 'Original upstream organization archived; community forks maintain active compatibility.', 'http://coqui.ai', '[{"text":"Coqui TTS Official Site","url":"http://coqui.ai"},{"text":"coqui-ai/TTS on GitHub","url":"https://github.com/coqui-ai/TTS"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LivePortrait', 'Kuaishou', 'Framework', 'Video Generation', 'MIT', 2024, 'Video Animation Toolkit', 'Efficient portrait animation framework by Kuaishou Research bringing still portraits, pets, and stylized avatars to life with fine-grained expression control.', 'Implicit-keypoint motion stitching and retargeting neural renderer.', 'git clone https://github.com/KlingAIResearch/LivePortrait', 'GitHub Stars: 19,808, Forks: 2,078', 'Requires GPU acceleration for real-time frame synthesis.', 'https://liveportrait.github.io', '[{"text":"LivePortrait Official Site","url":"https://liveportrait.github.io"},{"text":"KlingAIResearch/LivePortrait on GitHub","url":"https://github.com/KlingAIResearch/LivePortrait"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('txtai', 'NeuML', 'Framework', 'NLP', 'Apache-2.0', 2020, 'All-in-One Python SDK', 'All-in-one embeddings database and AI orchestration framework for semantic search, autonomous workflows, graph RAG, and multimodal indexing.', 'Unified SQL + FAISS/HNSW vector index with Hugging Face Transformers and LiteLLM pipelines.', 'pip install txtai', 'GitHub Stars: 13,856, Forks: 1,161', 'Graph and sparse-dense hybrid indexing increase memory footprint on large corpora.', 'https://neuml.github.io/txtai', '[{"text":"txtai Official Site","url":"https://neuml.github.io/txtai"},{"text":"neuml/txtai on GitHub","url":"https://github.com/neuml/txtai"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Agent-Reach', 'Agent-Reach', 'Framework', 'Productivity', 'MIT', 2026, 'Agent Tool Suite', 'Open-source connectivity layer giving AI agents live read and search access across Twitter/X, Reddit, YouTube, GitHub, and web sources via MCP.', 'Modular multi-platform search and scraping adapters exposed via CLI and Model Context Protocol.', 'git clone https://github.com/Panniantong/Agent-Reach', 'GitHub Stars: 122,141', 'External social platforms may impose rate limits or require user session cookies.', 'https://github.com/Panniantong/Agent-Reach', '[{"text":"Agent-Reach Official Site","url":"https://github.com/Panniantong/Agent-Reach"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenCLI', 'jackwener', 'Framework', 'Productivity', 'Apache-2.0', 2026, 'CLI & Browser Bridge', 'Framework turning websites and authenticated Chrome sessions into structured CLI commands and MCP tools for AI coding and browser agents.', 'Chrome DevTools / extension bridge exposing deterministic site adapters as CLI commands.', 'git clone https://github.com/jackwener/OpenCLI', 'GitHub Stars: 33,623', 'Requires local Chrome browser session for authenticated website automation.', 'https://github.com/jackwener/OpenCLI', '[{"text":"OpenCLI Official Site","url":"https://github.com/jackwener/OpenCLI"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Graphify', 'Graphify Labs', 'Framework', 'AI Coding', 'Apache-2.0', 2026, 'Code Graph Engine', 'Knowledge graph builder turning codebases, SQL schemas, documentation, and PDFs into queryable structural graphs for coding agents.', 'AST + schema + document parser generating compact graph indices and MCP query skills.', 'git clone https://github.com/Graphify-Labs/graphify', 'GitHub Stars: 162,681', 'Large monorepo indexing requires initial AST scan pass.', 'https://github.com/Graphify-Labs/graphify', '[{"text":"Graphify Official Site","url":"https://github.com/Graphify-Labs/graphify"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('RAGFlow', 'InfiniFlow', 'Platform', 'MLOps', 'Apache-2.0', 2023, 'Self-Hosted Platform', 'Open-source RAG engine and agent-native knowledge platform featuring deep document layout understanding, table parsing, and grounded citations.', 'Dockerized Python/React stack combining DeepDoc OCR, hybrid vector+BM25 search, and agentic canvases.', 'git clone https://github.com/infiniflow/ragflow && docker compose up -d', 'GitHub Stars: 95,698, Forks: 11,648', 'Full Docker deployment requires significant RAM for Elasticsearch/Infinity and DeepDoc workers.', 'https://ragflow.io', '[{"text":"RAGFlow Official Site","url":"https://ragflow.io"},{"text":"infiniflow/ragflow on GitHub","url":"https://github.com/infiniflow/ragflow"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Flowise', 'FlowiseAI', 'Platform', 'Productivity', 'Apache-2.0', 2023, 'Visual Builder', 'Drag-and-drop visual platform to build customized LLM orchestration flows, RAG chatbots, and multi-agent systems with API endpoints.', 'Node.js/TypeScript visual canvas wrapping LangChain, vector stores, and custom function nodes.', 'npm install -g flowise && npx flowise start', 'GitHub Stars: 55,625, Forks: 25,078', 'Complex custom agent logic may require embedding JavaScript/Python function nodes.', 'https://flowiseai.com', '[{"text":"Flowise Official Site","url":"https://flowiseai.com"},{"text":"FlowiseAI/Flowise on GitHub","url":"https://github.com/FlowiseAI/Flowise"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('AnythingLLM', 'Mintplex Labs', 'Platform', 'Productivity', 'MIT', 2023, 'Desktop & Server App', 'All-in-one private AI workspace turning documents into context for local or cloud LLMs with built-in vector DB, MCP agents, and desktop apps.', 'Full-stack Node/React workspace with built-in LanceDB vector store and multi-provider LLM router.', 'docker pull mintplexlabs/anythingllm', 'GitHub Stars: 69,410, Forks: 7,893', 'Local model execution depends on pairing with Ollama, LM Studio, or local GGUF weights.', 'https://anythingllm.com', '[{"text":"AnythingLLM Official Site","url":"https://anythingllm.com"},{"text":"Mintplex-Labs/anything-llm on GitHub","url":"https://github.com/Mintplex-Labs/anything-llm"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LibreChat', 'LibreChat', 'Platform', 'NLP', 'MIT', 2023, 'Self-Hosted Web App', 'Open-source, self-hosted ChatGPT-style AI platform uniting OpenAI, Anthropic, Google Gemini, DeepSeek, Ollama, code interpreter, and MCP tools.', 'Node.js/React/MongoDB multi-user web platform with OAuth2, token presets, and artifact rendering.', 'git clone https://github.com/danny-avila/LibreChat && docker compose up -d', 'GitHub Stars: 48,383, Forks: 9,982', 'Multi-user deployment requires MongoDB and Meilisearch containers.', 'https://librechat.ai/', '[{"text":"LibreChat Official Site","url":"https://librechat.ai/"},{"text":"danny-avila/LibreChat on GitHub","url":"https://github.com/danny-avila/LibreChat"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Cherry Studio', 'CherryHQ', 'Platform', 'Productivity', 'AGPL-3.0', 2024, 'Desktop Client', 'Cross-platform desktop AI workspace unifying 300+ assistants, local knowledge bases, MCP servers, and multi-provider LLM chat.', 'Electron/TypeScript desktop application supporting OpenAI, Anthropic, Gemini, Ollama, and local RAG.', 'Download desktop installer from https://cherryai.com', 'GitHub Stars: 54,566, Forks: 5,417', 'Local RAG and inference rely on configured local embedding/LLM endpoints.', 'https://cherryai.com', '[{"text":"Cherry Studio Official Site","url":"https://cherryai.com"},{"text":"CherryHQ/cherry-studio on GitHub","url":"https://github.com/CherryHQ/cherry-studio"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('LobeChat', 'LobeHub', 'Platform', 'Productivity', 'Source Available', 2023, 'Web & Desktop Workspace', 'Modern extensible AI chat and multi-agent workspace supporting plugin ecosystems, knowledge bases, TTS/vision, and self-hosted deployment.', 'Next.js modular agent platform supporting multi-provider model routing and MCP/function plugins.', 'docker run -d -p 3210:3210 lobehub/lobe-chat', '60k+ GitHub Stars', 'Server-database sync mode requires PostgreSQL with pgvector.', 'https://lobehub.com', '[{"text":"LobeChat Official Site","url":"https://lobehub.com"},{"text":"lobehub/lobe-chat on GitHub","url":"https://github.com/lobehub/lobe-chat"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Label Studio', 'HumanSignal', 'Platform', 'MLOps', 'Apache-2.0', 2019, 'Data Labeling Platform', 'Open-source multi-modal data labeling, RLHF preference annotation, and active-learning platform for text, image, audio, and video datasets.', 'Django/React annotation platform with ML-backend pre-labeling hooks and configurable XML templates.', 'pip install label-studio && label-studio start', 'GitHub Stars: 28,896, Forks: 3,832', 'Enterprise SSO and role-based access controls are gated to commercial editions.', 'https://labelstud.io', '[{"text":"Label Studio Official Site","url":"https://labelstud.io"},{"text":"HumanSignal/label-studio on GitHub","url":"https://github.com/HumanSignal/label-studio"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Milvus', 'Milvus', 'Platform', 'MLOps', 'Apache-2.0', 2019, 'Vector Database', 'High-performance, cloud-native distributed vector database engineered for billion-scale ANN similarity search and hybrid dense+sparse RAG.', 'Disaggregated storage-compute C++/Go engine supporting HNSW, IVF, DiskANN, and GPU acceleration.', 'pip install pymilvus', 'GitHub Stars: 46,911, Forks: 4,379', 'Full distributed cluster mode requires etcd and MinIO/S3 object storage.', 'https://milvus.io', '[{"text":"Milvus Official Site","url":"https://milvus.io"},{"text":"milvus-io/milvus on GitHub","url":"https://github.com/milvus-io/milvus"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Weaviate', 'Weaviate', 'Platform', 'MLOps', 'BSD-3-Clause', 2016, 'Vector Database', 'Open-source AI-native vector database combining HNSW vector search, BM25 keyword scoring, multi-tenancy, and built-in generative modules.', 'Go-based distributed vector store with GraphQL/gRPC APIs and pluggable vectorizer integrations.', 'pip install weaviate-client', 'GitHub Stars: 17,002, Forks: 1,459', 'High-cardinality HNSW indices consume proportional RAM unless quantization is enabled.', 'https://weaviate.io', '[{"text":"Weaviate Official Site","url":"https://weaviate.io"},{"text":"weaviate/weaviate on GitHub","url":"https://github.com/weaviate/weaviate"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Chroma', 'Chroma', 'Platform', 'MLOps', 'Apache-2.0', 2022, 'Vector Database', 'Developer-friendly open-source embedding database for building RAG and semantic search applications in Python and JavaScript.', 'Embedded SQLite/Parquet and distributed client-server vector search engine with metadata filtering.', 'pip install chromadb', '24k+ GitHub Stars', 'Single-node local mode scales best to millions rather than billions of vectors.', 'https://www.trychroma.com', '[{"text":"Chroma Official Site","url":"https://www.trychroma.com"},{"text":"chroma-core/chroma on GitHub","url":"https://github.com/chroma-core/chroma"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Meilisearch', 'Meilisearch', 'Platform', 'Productivity', 'MIT', 2018, 'Search Engine', 'Lightning-fast Rust-based hybrid search engine delivering sub-50ms typo-tolerant full-text and AI vector semantic search.', 'LMDB-backed Rust search server with built-in embedders and instant indexing APIs.', 'docker run -p 7700:7700 getmeili/meilisearch:latest', 'GitHub Stars: 60,261, Forks: 2,828', 'In-memory/LMDB index design requires adequate host disk and RAM sizing.', 'https://www.meilisearch.com', '[{"text":"Meilisearch Official Site","url":"https://www.meilisearch.com"},{"text":"meilisearch/meilisearch on GitHub","url":"https://github.com/meilisearch/meilisearch"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Kubeflow', 'Kubeflow', 'Platform', 'MLOps', 'Apache-2.0', 2017, 'Kubernetes ML Platform', 'Cloud-native machine learning platform on Kubernetes providing Pipelines, KServe model serving, Katib hyperparameter tuning, and Notebooks.', 'Modular Kubernetes operators for distributed PyTorch/TF training, pipelines, and KServe inference.', 'Deploy via Kubeflow Manifests on Kubernetes cluster', 'GitHub Stars: 16,008, Forks: 2,717', 'Substantial Kubernetes cluster setup and operational expertise required.', 'https://www.kubeflow.org/', '[{"text":"Kubeflow Official Site","url":"https://www.kubeflow.org/"},{"text":"kubeflow/kubeflow on GitHub","url":"https://github.com/kubeflow/kubeflow"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('WeKnora', 'Tencent', 'Platform', 'NLP', 'MIT', 2025, 'Knowledge Platform', 'Open-source LLM knowledge platform by Tencent turning complex documents into queryable hybrid-RAG databases and reasoning agents.', 'Go/Python microservices with multimodal document parsing, hybrid retrieval, and MCP endpoints.', 'git clone https://github.com/Tencent/WeKnora && docker compose up -d', 'GitHub Stars: 39,707, Forks: 5,691', 'Full multi-container deployment requires Docker host resources.', 'https://weknora.weixin.qq.com', '[{"text":"WeKnora Official Site","url":"https://weknora.weixin.qq.com"},{"text":"Tencent/WeKnora on GitHub","url":"https://github.com/Tencent/WeKnora"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Quivr', 'Quivr', 'Platform', 'Productivity', 'Apache-2.0', 2023, 'RAG Engine', 'Open-source RAG and second-brain knowledge platform turning continuous document streams into searchable AI assistants.', 'FastAPI/Next.js RAG workspace with modular vector stores and workflow pipelines.', 'pip install quivr-core', 'GitHub Stars: 39,705, Forks: 3,724', 'Cloud connectors and hosted features require external API keys.', 'https://www.thevibecompany.co/en/portfolio/quivr', '[{"text":"Quivr Official Site","url":"https://www.thevibecompany.co/en/portfolio/quivr"},{"text":"The-Vibe-Company/quivr on GitHub","url":"https://github.com/The-Vibe-Company/quivr"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Taipy', 'Avaiga', 'Platform', 'MLOps', 'Apache-2.0', 2022, 'Python App Platform', 'Open-source Python platform turning data pipelines and AI algorithms into production-grade interactive web applications and scenario managers.', 'Pure-Python GUI builder coupled with DAG pipeline orchestrator and scenario comparison engine.', 'pip install taipy', 'GitHub Stars: 19,459, Forks: 1,996', 'Advanced enterprise telemetry and auth components are commercial add-ons.', 'https://www.taipy.io', '[{"text":"Taipy Official Site","url":"https://www.taipy.io"},{"text":"Avaiga/taipy on GitHub","url":"https://github.com/Avaiga/taipy"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('EasyDiffusion', 'EasyDiffusion', 'Platform', 'Image Generation', 'Open Source', 2022, 'Local Web Studio', 'One-click local Stable Diffusion installation and web interface featuring live task queues, LoRA/ControlNet controls, and image-to-image editing.', 'Self-contained local Python/WebUI launcher wrapping PyTorch diffusion pipelines.', 'Download one-click installer from https://easydiffusion.github.io/', 'GitHub Stars: 10,487, Forks: 860', 'Requires local GPU VRAM (NVIDIA/AMD/Apple Silicon) for fast image synthesis.', 'https://easydiffusion.github.io/', '[{"text":"EasyDiffusion Official Site","url":"https://easydiffusion.github.io/"},{"text":"easydiffusion/easydiffusion on GitHub","url":"https://github.com/easydiffusion/easydiffusion"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenMontage', 'OpenMontage', 'Platform', 'Video Generation', 'AGPL-3.0', 2026, 'Agentic Video Studio', 'Open-source agentic video production platform enabling AI agents to script, generate, assemble, and edit full multi-track videos.', 'Timeline-driven video composition engine controlled by AI agents and generative media tools.', 'git clone https://github.com/OpenMontageInc/OpenMontage', 'GitHub Stars: 89,679, Forks: 12,290', 'Video generation steps rely on external media model APIs or local GPUs.', 'https://openmontage.video/', '[{"text":"OpenMontage Official Site","url":"https://openmontage.video/"},{"text":"OpenMontageInc/OpenMontage on GitHub","url":"https://github.com/OpenMontageInc/OpenMontage"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Toonflow', 'HBAI', 'Platform', 'Video Generation', 'MIT', 2026, 'Visual Story Studio', 'Open-source AI video and comic creation studio uniting scriptwriting, storyboarding, character consistency, image synthesis, and video generation on an infinite canvas.', 'Node-canvas creative studio integrating local/cloud image and video generators with agent workflows.', 'git clone https://github.com/HBAI-Ltd/Toonflow-app', 'GitHub Stars: 24,847, Forks: 4,553', 'Requires configured local or cloud image/video generation endpoints.', 'https://toonflow.net', '[{"text":"Toonflow Official Site","url":"https://toonflow.net"},{"text":"HBAI-Ltd/Toonflow-app on GitHub","url":"https://github.com/HBAI-Ltd/Toonflow-app"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('OpenCreator', 'KrillinAI', 'Platform', 'Video Generation', 'Apache-2.0', 2024, 'Video Localization Suite', 'Open-source AI video translation, voice dubbing, and subtitle localization workspace supporting 120+ languages (formerly KrillinAI).', 'End-to-end ASR, LLM translation, voice cloning, and lip/timing alignment desktop & server workflow.', 'git clone https://github.com/krillinai/OpenCreator', 'GitHub Stars: 15,135, Forks: 1,737', 'High-volume batch dubbing requires GPU or external speech/LLM APIs.', 'https://www.open-creator.ai', '[{"text":"OpenCreator Official Site","url":"https://www.open-creator.ai"},{"text":"krillinai/OpenCreator on GitHub","url":"https://github.com/krillinai/OpenCreator"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Duix-Avatar', 'Duix', 'Platform', 'Video Generation', 'Open Source', 2024, 'Local Avatar Toolkit', 'Open-source digital human avatar toolkit for offline lip-synced video generation and voice-driven virtual presenters.', 'Local neural audio-to-lip-sync and face rendering pipeline packaged for consumer GPUs.', 'git clone https://github.com/duixcom/Duix-Avatar', 'GitHub Stars: 16,846', 'Requires Windows/Linux NVIDIA GPU for real-time rendering.', 'https://github.com/duixcom/Duix-Avatar', '[{"text":"Duix-Avatar Official Site","url":"https://github.com/duixcom/Duix-Avatar"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('SiYuan', 'B3log', 'Platform', 'Productivity', 'AGPL-3.0', 2020, 'Local Knowledge App', 'Privacy-first, self-hosted personal knowledge workspace combining block-based note-taking, bidirectional graphs, and AI agent integration.', 'Local-first Markdown/JSON block database with cross-platform desktop/mobile clients and AI plugins.', 'Download from https://b3log.org/siyuan or run Docker server', 'GitHub Stars: 47,748, Forks: 3,169', 'End-to-end cloud sync features require S3 or SiYuan sync account.', 'https://b3log.org/siyuan', '[{"text":"SiYuan Official Site","url":"https://b3log.org/siyuan"},{"text":"siyuan-note/siyuan on GitHub","url":"https://github.com/siyuan-note/siyuan"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('DeepTutor', 'HKUDS', 'AI', 'Education', 'Apache-2.0', 2025, 'Interactive Tutor', 'Open-source personalized AI tutoring system built for lifelong learning, interactive concept breakdowns, adaptive problem sets, and knowledge-grounded study.', 'Multi-agent RAG tutoring platform combining Socratic dialogue, adaptive diagnostics, and visual study aids.', 'git clone https://github.com/HKUDS/DeepTutor', 'GitHub Stars: 68,246', 'Requires configured LLM and embedding API keys.', 'https://deeptutor.info', '[{"text":"DeepTutor Official Site","url":"https://deeptutor.info"},{"text":"HKUDS/DeepTutor on GitHub","url":"https://github.com/HKUDS/DeepTutor"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hello-Agents', 'Datawhale', 'AI', 'Education', 'Source Available', 2025, 'Interactive Curriculum', 'Open-source AI agent engineering curriculum and hands-on learning toolkit teaching ReAct, tool use, memory, and multi-agent systems from first principles.', 'Progressive chapter-by-chapter Python agent implementations and interactive learning guides.', 'git clone https://github.com/datawhalechina/hello-agents', 'GitHub Stars: 90,226', 'Educational codebase primarily authored in Chinese with code examples.', 'https://github.com/datawhalechina/hello-agents', '[{"text":"Hello-Agents Official Site","url":"https://github.com/datawhalechina/hello-agents"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Prompt Engineering Guide', 'DAIR.AI', 'AI', 'Education', 'MIT', 2022, 'Educational Hub', 'Comprehensive open-source learning guide by DAIR.AI covering prompt engineering, context engineering, RAG, chain-of-thought, and AI agents.', 'Structured open educational curriculum with interactive notebooks, research summaries, and lessons.', 'Browse guides at https://www.promptingguide.ai', 'GitHub Stars: 80,920', 'Educational resource rather than a standalone inference runtime.', 'https://www.promptingguide.ai', '[{"text":"Prompt Engineering Guide Official Site","url":"https://www.promptingguide.ai"},{"text":"dair-ai/Prompt-Engineering-Guide on GitHub","url":"https://github.com/dair-ai/Prompt-Engineering-Guide"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Learn Claude Code', 'shareAI-lab', 'AI', 'Education', 'MIT', 2025, 'Educational Harness', 'Hands-on open-source agent harness tutorial building a minimal Claude Code-style terminal coding agent from scratch in progressive lessons.', 'Minimalist bash-centric coding agent educational implementation.', 'git clone https://github.com/shareAI-lab/learn-claude-code', 'GitHub Stars: 81,825', 'Designed for learning agent harness internals rather than enterprise production deployment.', 'https://github.com/shareAI-lab/learn-claude-code', '[{"text":"Learn Claude Code Official Site","url":"https://github.com/shareAI-lab/learn-claude-code"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('MLOps Zoomcamp', 'DataTalksClub', 'AI', 'Education', 'Open Source', 2022, 'Free Courseware', 'Free practical MLOps course by DataTalksClub covering experiment tracking, ML orchestration, model deployment, monitoring, and best practices.', 'Modular video, notebook, and homework curriculum using MLflow, Mage/Prefect, Docker, and cloud services.', 'git clone https://github.com/DataTalksClub/mlops-zoomcamp', 'GitHub Stars: 15,675', 'Self-paced course requiring local Docker and Python environment.', 'https://github.com/DataTalksClub/mlops-zoomcamp', '[{"text":"MLOps Zoomcamp Official Site","url":"https://github.com/DataTalksClub/mlops-zoomcamp"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hermes Agent', 'Nous Research', 'AI', 'Productivity', 'MIT', 2025, 'Autonomous Agent', 'Self-improving personal AI agent developed by Nous Research that learns user workflows, builds skills, and persists long-term memory across tasks.', 'Persistent memory and skill-synthesis agent runtime supporting open-weights and API models.', 'git clone https://github.com/NousResearch/hermes-agent', 'GitHub Stars: 274,470', 'Requires LLM backend configuration and sandboxed tool permissions.', 'https://github.com/NousResearch/hermes-agent', '[{"text":"Hermes Agent Official Site","url":"https://github.com/NousResearch/hermes-agent"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Qwen Code', 'Alibaba (Qwen)', 'AI', 'AI Coding', 'Apache-2.0', 2025, 'Terminal & IDE Agent', 'Open-source AI coding agent by Alibaba Qwen supporting terminal, IDE, desktop, and browser workflows with MCP, subagents, and multimodal input.', 'Node.js/TypeScript agent CLI and IDE runtime optimized for Qwen3/Qwen4 Coder models and custom endpoints.', 'npm install -g @qwen-code/qwen-code && qwen', 'GitHub Stars: 31,478', 'Best results require Qwen Coder or frontier tool-capable LLM endpoints.', 'https://github.com/QwenLM/qwen-code', '[{"text":"Qwen Code Official Site","url":"https://github.com/QwenLM/qwen-code"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Oh-My-Pi', 'Stencil Labs', 'AI', 'AI Coding', 'MIT', 2026, 'IDE Coding Agent', 'Fast open-source coding agent built by Stencil Labs with tight IDE wiring, subagent orchestration, and multi-model tool execution.', 'Terminal and IDE-integrated coding harness with low-overhead edit primitives.', 'git clone https://github.com/can1357/oh-my-pi', 'GitHub Stars: 41,455', 'Requires API credentials for configured coding models.', 'https://github.com/can1357/oh-my-pi', '[{"text":"Oh-My-Pi Official Site","url":"https://github.com/can1357/oh-my-pi"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Codewhale', 'Codewhale', 'AI', 'AI Coding', 'MIT', 2026, 'Rust Coding Agent', 'Open-source Rust coding agent spanning terminal, web, and desktop with multi-agent fleets, model-agnostic routing, MCP, and plugin support.', 'Compiled Rust agent runtime coordinating concurrent code-editing subagents and MCP tools.', 'git clone https://github.com/codewhale-hq/Codewhale', 'GitHub Stars: 41,282', 'Requires local git/toolchain environment and LLM provider keys.', 'https://github.com/codewhale-hq/Codewhale', '[{"text":"Codewhale Official Site","url":"https://github.com/codewhale-hq/Codewhale"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CC-Switch', 'farion1231', 'AI', 'AI Coding', 'MIT', 2025, 'Desktop Utility', 'Cross-platform desktop manager for switching providers, API profiles, and MCP configurations across Claude Code, Codex, OpenCode, and coding harnesses.', 'Tauri/React desktop utility managing local CLI agent profiles and provider routing.', 'Download desktop release from https://github.com/farion1231/cc-switch', 'GitHub Stars: 162,560', 'Companion utility; requires installed coding CLI agents.', 'https://github.com/farion1231/cc-switch', '[{"text":"CC-Switch Official Site","url":"https://github.com/farion1231/cc-switch"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Paperclip', 'Paperclip AI', 'AI', 'Productivity', 'MIT', 2026, 'Agent Ops App', 'Open-source AI agent workforce manager enabling teams to orchestrate, monitor, and coordinate autonomous agents across operational tasks.', 'Full-stack agent orchestration dashboard with budget controls, org charts, and task queues.', 'git clone https://github.com/paperclipai/paperclip', 'GitHub Stars: 123,057', 'Requires connecting underlying agent runtimes such as Claude Code, Codex, or OpenCode.', 'https://github.com/paperclipai/paperclip', '[{"text":"Paperclip Official Site","url":"https://github.com/paperclipai/paperclip"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('AutoGPT', 'Significant Gravitas', 'AI', 'Productivity', 'Open Source', 2023, 'Autonomous Platform', 'Pioneering open-source autonomous AI agent platform enabling users to build, deploy, and schedule continuous multi-step agent workflows.', 'Block-based agent workflow builder with continuous triggers, web integrations, and self-hosted runner.', 'git clone https://github.com/Significant-Gravitas/AutoGPT', 'GitHub Stars: 188,616, Forks: 45,774', 'Continuous autonomous workflows require careful rate-limit and token-cost guardrails.', 'https://agpt.co', '[{"text":"AutoGPT Official Site","url":"https://agpt.co"},{"text":"Significant-Gravitas/AutoGPT on GitHub","url":"https://github.com/Significant-Gravitas/AutoGPT"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Nanobot', 'HKUDS', 'AI', 'Productivity', 'MIT', 2026, 'Lightweight Personal Agent', 'Ultra-lightweight open-source personal AI assistant by HKUDS designed for clean local deployment, scheduled tasks, and chat integrations.', 'Minimalist Python personal agent core with extensible skills, memory, and messaging bridges.', 'pip install nanobot-ai && nanobot onboard', 'GitHub Stars: 50,871', 'Minimalist core relies on external LLM API or local Ollama endpoint.', 'https://github.com/HKUDS/nanobot', '[{"text":"Nanobot Official Site","url":"https://github.com/HKUDS/nanobot"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('CowAgent', 'CowAgent', 'AI', 'Productivity', 'Open Source', 2023, 'Personal Assistant', 'Open-source personal AI assistant and agent harness that plans tasks, invokes skills, self-evolves memory, and bridges chat messaging apps.', 'Python multi-channel assistant harness supporting WeChat, Slack, DingTalk, and web workspaces.', 'git clone https://github.com/zhayujie/CowAgent', 'GitHub Stars: 48,416', 'Channel plugins require platform-specific bot tokens or bridge configuration.', 'https://github.com/zhayujie/CowAgent', '[{"text":"CowAgent Official Site","url":"https://github.com/zhayujie/CowAgent"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('QwenPaw', 'Alibaba (Qwen)', 'AI', 'Productivity', 'Apache-2.0', 2026, 'Personal Assistant', 'Personal AI assistant from AgentScope designed for effortless local or cloud installation across multi-channel chat and desktop workflows.', 'AgentScope-backed modular personal assistant with local tool execution and skill memory.', 'git clone https://github.com/agentscope-ai/QwenPaw', 'GitHub Stars: 38,549', 'Requires configured model API or local inference server.', 'https://github.com/agentscope-ai/QwenPaw', '[{"text":"QwenPaw Official Site","url":"https://github.com/agentscope-ai/QwenPaw"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('AionUi', 'iOfficeAI', 'AI', 'Productivity', 'Apache-2.0', 2025, 'Desktop Workspace', 'Open-source 24/7 cowork desktop interface uniting Claude Code, Codex, OpenCode, Hermes, and 20+ CLI agents with scheduled workflows.', 'Electron/React cowork shell wrapping local CLI coding and productivity agents.', 'git clone https://github.com/iOfficeAI/AionUi', 'GitHub Stars: 34,934', 'Requires underlying CLI agents installed locally.', 'https://github.com/iOfficeAI/AionUi', '[{"text":"AionUi Official Site","url":"https://github.com/iOfficeAI/AionUi"}]'::jsonb, false, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('PPT Master', 'hugohe3', 'AI', 'Productivity', 'MIT', 2026, 'Slide Generation Agent', 'AI presentation generator converting documents or prompts directly into native editable PowerPoint decks with vector shapes and transitions.', 'LLM layout planner generating native OpenXML PPTX slide decks rather than flat images.', 'git clone https://github.com/hugohe3/ppt-master', 'GitHub Stars: 85,634', 'Complex visual templates depend on configured LLM reasoning quality.', 'https://github.com/hugohe3/ppt-master', '[{"text":"PPT Master Official Site","url":"https://github.com/hugohe3/ppt-master"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('VoiceStudio', 'VoiceStudio', 'AI', 'Audio', 'AGPL-3.0', 2026, 'Local Audio Studio', 'Open-source, fully local voice cloning, voice design, speech synthesis, and video dubbing desktop studio designed as a local ElevenLabs alternative.', 'Local desktop workbench bundling multi-speaker neural TTS, cloning, and audio alignment pipelines.', 'git clone https://github.com/debpalash/VoiceStudio', 'GitHub Stars: 130,210', 'High-speed local speech synthesis requires dedicated GPU VRAM.', 'https://github.com/debpalash/VoiceStudio', '[{"text":"VoiceStudio Official Site","url":"https://github.com/debpalash/VoiceStudio"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Hyperframes', 'HeyGen', 'AI', 'Video Generation', 'Apache-2.0', 2026, 'Agentic Video Editor', 'Open-source AI video editor by HeyGen allowing users and coding agents like Claude Code to compose, edit, and remake videos programmatically.', 'Code-driven programmable timeline editor designed for human and AI agent co-editing.', 'git clone https://github.com/heygen-com/hyperframes', 'GitHub Stars: 110,459, Forks: 10,310', 'Video rendering requires local FFmpeg/browser media pipeline.', 'https://hyperframes.studio', '[{"text":"Hyperframes Official Site","url":"https://hyperframes.studio"},{"text":"heygen-com/hyperframes on GitHub","url":"https://github.com/heygen-com/hyperframes"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Wan 2.2', 'Alibaba (Qwen)', 'Model', 'Video Generation', 'Apache-2.0', 2025, 'MoE Video Model', 'Next-generation open-weights Mixture-of-Experts video foundation model from Alibaba Wan supporting cinematic text-to-video and image-to-video synthesis.', 'MoE Diffusion Transformer with high-compression 3D causal VAE for high-motion 720p/1080p video.', 'git clone https://github.com/Wan-Video/Wan2.2', 'GitHub Stars: 20,304', 'High-resolution video synthesis requires multi-GPU or high-VRAM GPUs.', 'https://github.com/Wan-Video/Wan2.2', '[{"text":"Wan 2.2 Official Site","url":"https://github.com/Wan-Video/Wan2.2"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('Sana', 'NVIDIA', 'Model', 'Image Generation', 'Apache-2.0', 2024, '0.6B–4.8B Linear DiT', 'Ultra-fast high-resolution text-to-image foundation model family by NVIDIA Research generating 4K images rapidly via linear attention Diffusion Transformers.', 'Linear Diffusion Transformer (DiT) paired with 32x deep-compression autoencoder and Gemma text encoder.', 'git clone https://github.com/NVlabs/Sana', 'GitHub Stars: 10,047', '4K synthesis mode increases GPU memory requirements.', 'https://github.com/NVlabs/Sana', '[{"text":"Sana Official Site","url":"https://github.com/NVlabs/Sana"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('ChatTTS', '2noise', 'Model', 'Audio', 'AGPL-3.0', 2024, 'Dialogue TTS Model', 'Generative conversational speech model optimized for natural English and Chinese dialogue with fine-grained control over laughter, pauses, and prosody.', 'Autoregressive acoustic token transformer trained on 100k+ hours of multi-speaker dialogue.', 'pip install ChatTTS', 'GitHub Stars: 40,071, Forks: 4,240', 'Intended strictly for research and educational dialogue synthesis.', 'https://2noise.com', '[{"text":"ChatTTS Official Site","url":"https://2noise.com"},{"text":"2noise/ChatTTS on GitHub","url":"https://github.com/2noise/ChatTTS"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

INSERT INTO entries (name, org, type, task, license, year, size, summary, architecture, usage, benchmarks, limitations, url, citations, popular, approved)
VALUES ('VoxCPM2', 'OpenBMB', 'Model', 'Audio', 'Apache-2.0', 2025, 'Tokenizer-Free TTS', 'Tokenizer-free multilingual text-to-speech foundation model by OpenBMB delivering creative voice design and expressive speech synthesis.', 'Continuous latent speech diffusion-autoregressive architecture eliminating discrete audio codec bottlenecks.', 'git clone https://github.com/OpenBMB/VoxCPM', 'GitHub Stars: 44,310, Forks: 5,057', 'Real-time streaming synthesis benefits from CUDA GPU acceleration.', 'https://voxcpm.com', '[{"text":"VoxCPM2 Official Site","url":"https://voxcpm.com"},{"text":"OpenBMB/VoxCPM on GitHub","url":"https://github.com/OpenBMB/VoxCPM"}]'::jsonb, true, true)
ON CONFLICT (name) DO UPDATE SET
  org = EXCLUDED.org,
  type = EXCLUDED.type,
  task = EXCLUDED.task,
  license = EXCLUDED.license,
  year = EXCLUDED.year,
  size = EXCLUDED.size,
  summary = EXCLUDED.summary,
  architecture = EXCLUDED.architecture,
  usage = EXCLUDED.usage,
  benchmarks = EXCLUDED.benchmarks,
  limitations = EXCLUDED.limitations,
  url = EXCLUDED.url,
  citations = EXCLUDED.citations,
  popular = EXCLUDED.popular,
  approved = true;

