export const sources = {
  foundation: [
    "OpenAI · How ChatGPT models are developed",
    "https://help.openai.com/en/articles/7842364-how-chatgpt-and-our-foundation-models-are-developed",
  ],
  tokens: [
    "OpenAI · Understanding tokens",
    "https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens",
  ],
  attention: [
    "Vaswani et al. · Attention Is All You Need",
    "https://arxiv.org/abs/1706.03762",
  ],
  training: [
    "Google · Gradient descent",
    "https://developers.google.com/machine-learning/crash-course/linear-regression/gradient-descent",
  ],
};

export const course = [
  {
    name: "What is a model?",
    title: "How does a machine learn?",
    intro:
      "AI is the broad field of building systems that perform tasks such as recognizing speech or answering questions. In machine learning, a program learns patterns from examples. The result is a model.",
    detail:
      "Think of a model as a function with adjustable numbers called parameters. Training sets those numbers. Using them to produce a prediction is called inference. ChatGPT is an app that uses trained models, along with instructions and tools, to help you complete tasks.",
    flow: ["Your question", "Language model", "Generated reply"],
    question:
      "You ask ChatGPT for a recipe. What produces the next word fragment?",
    answers: [
      "An update to the training data",
      "Inference using learned parameters",
    ],
    correct: 1,
    why: "The model uses the current context and its existing parameters to predict the next token.",
    source: "foundation",
  },
  {
    name: "Tokens & embeddings",
    title: "How does text become numbers?",
    intro:
      "A tokenizer splits text into units called tokens. A token can be a word, part of a word, punctuation, or even a space combined with a word. Each token has a numeric ID.",
    detail:
      "The model looks up a learned list of numbers called an embedding for each ID. Those numbers capture relationships between tokens. The model also needs information about order to distinguish “dogs chase cats” from “cats chase dogs.” The context window limits how many tokens the model can process at once.",
    question: "Will a 100-word paragraph always use 100 tokens?",
    answers: [
      "No, the split depends on the text and tokenizer",
      "Yes, every word has one ID",
    ],
    correct: 0,
    why: "Different spellings, languages and punctuation can all change the number of tokens.",
    source: "tokens",
  },
  {
    name: "Neural networks",
    title: "What happens inside a layer?",
    intro:
      "A neural network combines many small calculations. A single unit multiplies each input by a weight, adds the results and a bias, then applies a rule called an activation function.",
    detail:
      "Try a unit with two inputs. The second input stays at 1. Its weight is −2, so it lowers the total. The ReLU activation replaces a negative total with zero. Stacking layers with nonlinear rules like this lets a network learn more complex patterns.",
    question: "What does ReLU return for a total of −3?",
    answers: ["−3", "0"],
    correct: 1,
    why: "ReLU keeps positive values and clips negative values to zero.",
    source: "attention",
  },
  {
    name: "Transformers & attention",
    title: "Which meaning of “bank” fits?",
    intro:
      "Transformers use attention to mix information from different token positions. In a text generator, each position can draw on earlier tokens and itself. Changing one clue can change what the model predicts.",
    detail:
      "A query represents what a position looks for. Keys help it score available positions. The scores become weights that mix information called values. Multiple attention heads can track different relationships. The highlighted clues below illustrate context, not measurements from ChatGPT.",
    question: "Why can the same token lead to different predictions?",
    answers: [
      "Earlier tokens change its representation",
      "Its vocabulary ID is randomly reassigned",
    ],
    correct: 0,
    why: "The token ID stays fixed within a tokenizer, while attention incorporates the surrounding context.",
    source: "attention",
  },
  {
    name: "Generating a reply",
    title: "How does ChatGPT write a sentence?",
    intro:
      "For text generation, a language model produces scores for possible next tokens. A function called softmax converts scores into probabilities. A decoding rule selects a token and adds it to the context.",
    detail:
      "Repeat that process until a stopping condition is reached. Choosing the highest probability every time is called greedy decoding. Sampling can choose a less likely continuation. A high probability means a continuation fits the pattern, which is no guarantee of truth.",
    question: "What changes after a token is chosen?",
    answers: [
      "The model retrains all its layers",
      "The next prediction includes the new token",
    ],
    correct: 1,
    why: "The growing sequence becomes the input for the next step.",
    source: "foundation",
  },
  {
    name: "Preparing data",
    title: "What makes a useful dataset?",
    intro:
      "Start with a job you can measure. To classify support tickets, collect examples you have permission to use, remove sensitive details, and label each ticket by the team that should handle it.",
    detail:
      "Remove duplicates and keep related tickets together before splitting. Fit the model on training examples. Use validation results to choose settings. Reserve the test set for a final check. For a language model, the next token in a document can itself provide the training target.",
    flow: ["70 train", "15 validate", "15 test"],
    question: "Where should a near-copy of a training ticket go?",
    answers: [
      "Remove it or keep it in the same split",
      "Put it in the test set",
    ],
    correct: 0,
    why: "Seeing almost the same example twice can inflate test performance. The 70/15/15 split is just one example.",
    source: "foundation",
  },
  {
    name: "Train a model",
    title: "Can you teach a model to double?",
    intro:
      "Here is a real one-parameter model that runs in your browser. Its prediction is weight × input. The three training pairs are (1, 2), (2, 4) and (3, 6). The model starts with a weight of zero.",
    detail:
      "Loss is the average squared gap between the predictions and targets. Gradient descent measures how loss changes with the weight, then moves downhill. The learning rate controls the step size. Try a large rate and watch the line overshoot. Neural networks use backpropagation to calculate gradients across many layers.",
    question: "What should the weight approach for this dataset?",
    answers: ["6", "2"],
    correct: 1,
    why: "A weight of 2 fits all three points and predicts 8 for the unseen input 4.",
    source: "training",
  },
  {
    name: "Training a chatbot",
    title: "How does a model learn to follow instructions?",
    intro:
      "Pretraining on large collections of text teaches a language model to predict tokens. A useful assistant also needs to learn what a good response to an instruction looks like.",
    detail:
      "In supervised fine-tuning, the model practices with examples of requests and useful answers. Preference training can then use comparisons between replies to encourage better behavior. These are common stages. The exact recipe varies across models.",
    flow: ["Predict text", "Follow examples", "Use preferences"],
    question: "Which activity can change the model’s weights?",
    answers: [
      "Fine-tuning on example conversations",
      "Adding an example to a single prompt",
    ],
    correct: 0,
    why: "Fine-tuning performs training updates. A prompt supplies temporary context for inference.",
    source: "foundation",
  },
  {
    name: "Prompts & retrieval",
    title: "How can a chatbot use your notes?",
    intro:
      "A useful prompt states the task, supplies relevant context and describes the desired answer. Try asking for one fact from a short document and specifying what to do if the fact is missing.",
    detail:
      "Retrieval-augmented generation (RAG) searches a collection for relevant passages and adds them to the prompt. This can bring in updated information without retraining. Retrieval can miss evidence, so compare the answer with the original passage.",
    question:
      "A handbook changed yesterday. How can a chatbot use the new wording immediately?",
    answers: [
      "Increase the length of its answer",
      "Retrieve the updated passage",
    ],
    correct: 1,
    why: "The passage supplies new evidence in the model’s context.",
    source: "tokens",
  },
  {
    name: "Testing & deployment",
    title: "How do you know it works?",
    intro:
      "A model can memorize training examples and struggle with new ones. This is called overfitting. Evaluate on unseen cases that reflect real use, including rare cases and groups that may be poorly represented.",
    detail:
      "Before releasing a chatbot, test factual accuracy, unsupported claims, privacy, response time and cost. Ask reviewers to check answers against sources. After release, monitor failures, track versions and keep a way to roll back. Try a final project by writing ten questions about your notes, recording expected answers and scoring the replies.",
    question:
      "A classifier gets 90% right by always saying “ordinary.” Is it useful for finding rare urgent tickets?",
    answers: [
      "No, it misses every urgent ticket",
      "Yes, 90% accuracy proves it works",
    ],
    correct: 0,
    why: "Recall measures how many actual urgent tickets were found. Here recall is zero even though accuracy is high.",
    source: "foundation",
  },
] as const;
