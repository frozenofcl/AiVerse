import { useState, useRef } from "react";
import {
  ArrowRight,
  ArrowLeft,
  MousePointerClick,
  ChevronRight,
  Check,
  GraduationCap,
  RotateCcw,
  ExternalLink,
  BookOpen,
  MessagesSquare,
  Network,
  ScanText,
  Database,
  SlidersHorizontal,
  Brain,
  FlaskConical,
} from "lucide-react";
import { course, sources } from "./learnCourse";
import "./learn.css";
import Tutor from "../academy/Tutor";
import { sequence as lessonOrder, lessonLink, lessonTitle, phases, phaseOf } from "../academy/curriculum";

const training = [1, 2, 3];
function Trainer() {
  const [weight, setWeight] = useState(0);
  const [rate, setRate] = useState(0.05);
  const [step, setStep] = useState(0);
  const loss =
    training.reduce((sum, x) => sum + (weight * x - 2 * x) ** 2, 0) / 3;
  function train() {
    const gradient =
      training.reduce((sum, x) => sum + 2 * x * (weight * x - 2 * x), 0) / 3;
    setWeight(weight - rate * gradient);
    setStep(step + 1);
  }
  return (
    <>
      <div className="learn-stats">
        <span>
          Step <b>{step}</b>
        </span>
        <span>
          Weight <b>{weight.toFixed(3)}</b>
        </span>
        <span>
          Loss <b>{loss.toFixed(4)}</b>
        </span>
      </div>
      <svg
        viewBox="0 0 340 172"
        role="img"
        aria-label="The purple prediction line approaches the three green training points"
        className="mx-auto w-full max-w-md"
      >
        {[0, 2, 4, 6, 8, 10, 12].map((y) => (
          <g key={y}>
            <path
              d={`M25 ${148 - y * 11}H320`}
              stroke="currentColor"
              opacity=".14"
            />
            <text x="5" y={152 - y * 11}>
              {y}
            </text>
          </g>
        ))}
        <line
          x1="25"
          y1="148"
          x2="310"
          y2={148 - 33 * weight}
          stroke="#818cf8"
          strokeWidth="3"
        />
        {training.map((x) => (
          <g key={x}>
            <circle cx={25 + x * 95} cy={148 - 22 * x} r="5" fill="#10b981" />
            <text x={22 + x * 95} y="165">
              {x}
            </text>
          </g>
        ))}
      </svg>
      <p>
        Green dots show targets. The purple line predicts{" "}
        {Number((4 * weight).toFixed(3))} for input 4.
      </p>
      <label>
        Learning rate · {rate}
        <input
          type="range"
          min=".01"
          max=".21"
          step=".01"
          value={rate}
          onChange={(e) => setRate(+e.target.value)}
        />
      </label>
      <div className="learn-options">
        <button onClick={train}>Train one step</button>
        <button
          onClick={() => {
            setStep(0);
            setWeight(0);
          }}
        >
          <RotateCcw size={14} /> Reset
        </button>
      </div>
    </>
  );
}
const sequence = [
  [
    ["blue", 65],
    ["clear", 25],
    ["gray", 10],
  ],
  [
    ["today", 56],
    ["above", 27],
    [".", 17],
  ],
  [
    [".", 90],
    ["!", 8],
    ["?", 2],
  ],
] as const;
const tokens = ["The", " sky", " is", " blue", " today", "."];
function Demo({ index }: { index: number }) {
  const [n, set] = useState(0);
  function options(labels: string[]) {
    return (
      <div className="learn-options">
        {labels.map((label, i) => (
          <button key={label} aria-pressed={i === n} onClick={() => set(i)}>
            {label}
          </button>
        ))}
      </div>
    );
  }
  switch (index) {
    case 0: {
      const examples = [
        ["Write a haiku", "Language model", "A short poem"],
        ["Photo of a cat", "Image classifier", "Cat · 94%"],
        ["Spoken greeting", "Speech recognizer", "Hello"],
      ];
      return (
        <>
          {options(["Text", "Image", "Speech"])}
          <Flow labels={["Input", "Model", "Output"]} parts={examples[n]} />
        </>
      );
    }
    case 1:
      return (
        <>
          <div className="learn-options">
            {tokens.map((t, i) => (
              <button key={t} aria-pressed={n === i} onClick={() => set(i)}>
                {t.replace(" ", "·")}
              </button>
            ))}
          </div>
          <Flow
            labels={["Token", "Token ID", "Embedding"]}
            parts={[
              tokens[n].replace(" ", "·"),
              String(n + 1),
              [
                "[0.1, 0.2]",
                "[0.7, 0.8]",
                "[0.2, 0.1]",
                "[0.6, 0.9]",
                "[0.3, 0.4]",
                "[0.1, −0.2]",
              ][n],
            ]}
          />
          <p>
            · marks a leading space. The IDs and two-number embeddings are
            invented for this example.
          </p>
        </>
      );
    case 2:
      return (
        <>
          <label>
            First input · {n}
            <input
              type="range"
              min="0"
              max="6"
              value={n}
              onChange={(e) => set(+e.target.value)}
            />
          </label>
          <Flow
            labels={["Inputs × weights", "Sum", "Output"]}
            parts={[
              `${n} × 1 + 1 × (−2)`,
              `Total = ${n - 2}`,
              `ReLU = ${Math.max(0, n - 2)}`,
            ]}
          />
          <p>
            The bias is zero. ReLU keeps the output at zero until the sum is
            positive.
          </p>
        </>
      );
    case 3:
      return (
        <>
          {options(["River", "Money"])}
          <h3>
            After {n ? "depositing a " : "crossing the "}
            <mark>{n ? "check" : "river"}</mark>, I{" "}
            {n ? "left" : "walked along"} the <mark>bank</mark>.
          </h3>
          <p>
            {n
              ? "A check suggests a financial institution."
              : "A river suggests the land beside water."}
          </p>
        </>
      );
    case 4:
      return (
        <>
          <h3>{tokens.slice(0, n + 3).join("")}</h3>
          {n < 3 &&
            sequence[n].map(([word, value]) => (
              <div className="learn-bar" key={word}>
                <span>{word}</span>
                <i>
                  <b style={{ width: value + "%" }} />
                </i>
                {value}%
              </div>
            ))}
          <button onClick={() => set((n + 1) % 4)}>
            {n === 3 ? "Start again" : "Add most likely token"}{" "}
            <ArrowRight size={16} />
          </button>
          <p>
            Illustrative probabilities for a vocabulary with three choices per
            step.
          </p>
        </>
      );
    case 5:
      return (
        <>
          <div className="learn-split">
            {Array.from({ length: 100 }, (_, i) => (
              <i
                key={i}
                style={{
                  background:
                    i < 70 ? "#6366f1" : i < 85 ? "#0d9488" : "#e99423",
                  opacity: (i < 70 ? 0 : i < 85 ? 1 : 2) === n ? 1 : 0.18,
                }}
              />
            ))}
          </div>
          {options([...course[5].flow])}
          <p>
            {
              [
                "Fit parameters using these 70 examples.",
                "Choose settings using these 15 examples.",
                "Keep these 15 examples unseen until final evaluation.",
              ][n]
            }
          </p>
        </>
      );
    case 6:
      return <Trainer />;
    case 7:
      return (
        <>
          {options([...course[7].flow])}
          <h3>
            {
              [
                "The sun rises in the ___",
                "Explain sunrise to a child.",
                "Which answer is clearer for a child?",
              ][n]
            }
          </h3>
          <p>
            {
              [
                "The text supplies the target token “east”.",
                "A demonstration pairs the request with a simple explanation of Earth’s rotation.",
                "A reviewer prefers “Earth turns, bringing us into sunlight” over a reply full of unexplained jargon.",
              ][n]
            }
          </p>
        </>
      );
    case 8:
      return (
        <>
          {options(["Without notes", "Include notes"])}
          <h3>When does the robotics club meet?</h3>
          {n === 1 && <p>Club handbook · Robotics meets Wednesdays at 4 pm.</p>}
          <strong>
            {n
              ? "Wednesdays at 4 pm, according to the handbook."
              : "I don’t have the club schedule."}
          </strong>
          <p>
            Example instruction · Answer only from the notes. Say when
            information is missing.
          </p>
        </>
      );
    default:
      return (
        <>
          {options(["Always ordinary", "Use a classifier"])}
          <div className="learn-split">
            {Array.from({ length: 100 }, (_, i) => (
              <i
                key={i}
                style={{
                  background:
                    i < 10
                      ? n && i < 8
                        ? "#10b981"
                        : "#f97316"
                      : n && i < 14
                        ? "#f97316"
                        : "#9499b4",
                }}
              />
            ))}
          </div>
          <div className="learn-stats">
            <span>
              Accuracy <b>{n ? 94 : 90}%</b>
            </span>
            <span>
              Urgent recall <b>{n ? 80 : 0}%</b>
            </span>
          </div>
          <p>
            Top row · 10 urgent tickets. Green means found, gray means correctly
            marked ordinary, orange means a mistake.
          </p>
        </>
      );
  }
}
function Flow({
  parts,
  labels,
}: {
  parts: readonly string[];
  labels: string[];
}) {
  const icons = [MessagesSquare, Network, ScanText];
  return (
    <div className="learn-flow">
      {parts.map((part, i) => {
        const Icon = icons[i];
        return (
          <div key={i}>
            <Icon size={24} />
            <small>{labels[i]}</small>
            {part}
            {i < 2 && <ArrowRight className="learn-arrow" size={18} />}
          </div>
        );
      })}
    </div>
  );
}
const groups: Record<number, string> = {
  0: "Foundations",
  3: "Language models",
  5: "Training",
  8: "Real-world use",
};
const key = "aiverse.learn.v1";
const icons = [
  BookOpen,
  ScanText,
  Network,
  Brain,
  MessagesSquare,
  Database,
  SlidersHorizontal,
  GraduationCap,
  BookOpen,
  FlaskConical,
];
function readProgress(): number[] {
  try {
    const data = JSON.parse(localStorage.getItem(key) || "[]");
    return course
      .map((_, i) => i)
      .filter((i) => Array.isArray(data) && data.includes(i));
  } catch {
    return [];
  }
}
export default function Learn() {
  const query = new URLSearchParams(location.search).get("lesson");
  const mapped = query !== null && Boolean(course[Number(query)]);
  const [done, save] = useState(readProgress);
  const [index, select] = useState(() =>
    mapped ? Number(query) : Math.max(
      0,
      course.findIndex((_, i) => !done.includes(i)),
    ),
  );
  const [answer, choose] = useState<number | null>(null);
  const heading = useRef<HTMLHeadingElement>(null);
  const lesson = course[index];
  const position = lessonOrder.indexOf(index + 8);
  const finished = mapped ? lessonOrder.filter(id => {
    if (id >= 8) return done.includes(id - 8);
    try { return JSON.parse(localStorage.getItem("done") || "[]").includes(id); }
    catch { return false; }
  }) : done;
  const total = mapped ? lessonOrder.length : course.length;
  function curriculumLink(offset: number) {
    const id = lessonOrder[position + offset];
    if (id === undefined) return "/academy/#topics";
    const link = lessonLink(id);
    return link.startsWith("#") ? "/academy/" + link : link;
  }
  const [source, url] = sources[lesson.source];
  const last = index === course.length - 1;
  const unfinished = course.findIndex((_, i) => !done.includes(i));
  const nextIndex = last ? Math.max(0, unfinished) : index + 1;
  const nextLabel = !last
    ? "Next lesson"
    : unfinished === -1
      ? "Review course"
      : unfinished === index
        ? "Retry quiz"
        : "Review unfinished lessons";

  function go(i: number) {
    if (i === index) {
      choose(null);
      document.querySelector<HTMLButtonElement>(".learn-check button")?.focus();
      return;
    }
    select(i);
    if (mapped) history.replaceState(history.state, "", "/learn?lesson=" + i);
    choose(null);
    requestAnimationFrame(() => {
      heading.current?.focus({ preventScroll: true });
      window.scrollTo(0, 0);
    });
  }
  function check(i: number) {
    choose(i);
    if (i !== lesson.correct || done.includes(index)) return;
    const next = [...done, index];
    save(next);
    try {
      localStorage.setItem(key, JSON.stringify(next));
    } catch {
      /* Progress still works for this visit. */
    }
  }
  return (
    <div className="learn">
      <header>
        <div>
          <a className="learn-label" href={mapped ? "/academy/#phase/" + phaseOf(index + 8) : "/academy/"}>
            <GraduationCap size={18} /> {mapped ? "Back to curriculum" : "AiVerse Academy"}
          </a>
          <h1>Learn AI</h1>
        </div>
        <div className="learn-progress">
          {finished.length === total
            ? "Course complete"
            : finished.length + " of " + total + " lessons passed"}
          <progress
            aria-label="Lessons passed"
            value={finished.length}
            max={total}
          />
        </div>
      </header>
      <div className="learn-layout">
        <nav aria-label="AI lessons">
          {mapped ? phases.map(phase => <div key={phase.title}>
            <h3>{phase.title}</h3>
            {phase.ids.map(id => <button key={id} aria-current={id === index+8 ? "step" : undefined}
              onClick={()=>{if(id!==index+8) location.href=curriculumLink(lessonOrder.indexOf(id)-position)}}>
              {finished.includes(id) ? <Check size={17} className="passed"/> : <BookOpen size={17}/>}
              {id<8 ? lessonTitle(id) : course[id-8].name}
            </button>)}
          </div>) : course.map((item, i) => {
            const Icon = done.includes(i) ? Check : icons[i];
            return (
              <div key={item.name}>
                {groups[i] && <h3>{groups[i]}</h3>}
                <button
                  aria-current={i === index ? "step" : undefined}
                  onClick={() => i !== index && go(i)}
                >
                  <Icon
                    className={done.includes(i) ? "passed" : ""}
                    size={17}
                  />
                  {item.name}
                  {index === i && <ChevronRight size={15} />}
                </button>
              </div>
            );
          })}
        </nav>
        <article>
          <select
            aria-label="Choose a lesson"
            value={mapped ? position : index}
            onChange={(e) => {if(mapped) location.href=curriculumLink(+e.target.value-position); else go(+e.target.value)}}
          >
            {mapped ? lessonOrder.map((id,i)=><option key={id} value={i}>{i+1}. {lessonTitle(id)}{finished.includes(id) ? " ✓" : ""}</option>) : course.map((l, i) => (
              <option key={l.name} value={i}>
                {i + 1}. {l.name}
                {done.includes(i) ? " ✓" : ""}
              </option>
            ))}
          </select>
          <div className="learn-label">
            Lesson {mapped ? position + 1 : index + 1} of {mapped ? lessonOrder.length : course.length} <span>·</span> {lesson.name}
          </div>
          <h2 tabIndex={-1} ref={heading}>
            {lesson.title}
          </h2>
          <p>{lesson.intro}</p>
          <section className="learn-demo" aria-label="Interactive example">
            <div className="learn-task">
              <MousePointerClick size={19} />
              {lesson.task}
            </div>
            <Demo index={index} key={index} />
          </section>
          <section className="learn-notes">
            <h3>Key takeaways</h3>
            {lesson.points.map(([term, explanation]) => (
              <p key={term}>
                <strong>{term}</strong> {explanation}
              </p>
            ))}
          </section>
          <Tutor key={index} context={[lesson.title, lesson.intro, lesson.points.flat().join(" ")].join("\n")} />
          <section className="learn-check">
            <div className="learn-label">Check your understanding</div>
            <h3>{lesson.question}</h3>
            {lesson.answers.map((a, i) => (
              <button
                key={a}
                data-result={
                  answer === i
                    ? i === lesson.correct
                      ? "right"
                      : "wrong"
                    : undefined
                }
                aria-pressed={answer === i}
                onClick={() => check(i)}
              >
                <span>{String.fromCharCode(65 + i)}</span>
                {a}
              </button>
            ))}
            <div aria-live="polite">
              {answer !== null && (
                <p>
                  <b>
                    {answer === lesson.correct ? "Correct. " : "Try again. "}
                  </b>
                  {lesson.why}
                </p>
              )}
            </div>
          </section>
          <a href={url} target="_blank" rel="noreferrer">
            {source} <ExternalLink size={13} />
          </a>
          <footer>
            {mapped ? <>
              <a href={curriculumLink(-1)}><ArrowLeft size={16}/> Previous</a>
              <a className="learn-next" href={curriculumLink(1)}>{position === lessonOrder.length - 1 ? "Curriculum" : "Next lesson"} <ArrowRight size={16}/></a>
            </> : <>
            {index > 0 && (
              <button onClick={() => go(index - 1)}>
                <ArrowLeft size={16} /> Previous
              </button>
            )}
            <button className="learn-next" onClick={() => go(nextIndex)}>
              {nextLabel}
              <ArrowRight size={16} />
            </button>
            </>}
          </footer>
        </article>
      </div>
    </div>
  );
}
