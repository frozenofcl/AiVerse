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
      "A machine learning model learns patterns from examples. Give it a new input, such as a photo, and it uses those patterns to make a prediction, such as which animal is in the photo.",
    task: "Choose an input type and follow it through the model.",
    points: [
      [
        "Training",
        "During training, the model adjusts numbers called parameters to improve its predictions.",
      ],
      [
        "Inference",
        "When you ask for a recipe, the model uses those learned parameters to predict the next piece of text.",
      ],
    ],
    flow: ["Your question", "Language model", "Generated reply"],
    question:
      "You ask ChatGPT for a recipe. How does the model generate the next piece of text?",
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
    task: "Pick a token to see its ID and embedding.",
    points: [
      [
        "Embedding",
        "The model uses each ID to look up a list of numbers. During training, it learns which lists help capture relationships between tokens.",
      ],
      [
        "Word order",
        "Position information helps distinguish “dogs chase cats” from “cats chase dogs.” The context window limits how many tokens the model can consider at once.",
      ],
    ],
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
    task: "Move the slider until the output becomes positive.",
    points: [
      [
        "Weighted sum",
        "Each extra unit of the first input adds 1. The second input stays at 1 and its weight is −2, so the total is always the first input minus 2.",
      ],
      [
        "Activation",
        "ReLU replaces negative totals with zero and leaves positive ones unchanged. Stacking layers with rules like this lets networks learn complex patterns.",
      ],
    ],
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
    task: "Switch contexts and see what “bank” means in each sentence.",
    points: [
      [
        "Attention scores",
        "Each position has a query that describes what it needs. Comparing that query with keys at available positions gives each position a score.",
      ],
      [
        "Combining clues",
        "The model turns scores into weights and uses them to combine information called values. Different attention heads can pick up different relationships.",
      ],
    ],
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
      "A language model scores possible next tokens. A function called softmax turns those scores into probabilities. The model chooses a token, adds it to the text and repeats until it reaches a stopping condition.",
    task: "Add one token at a time and watch the probabilities change.",
    points: [
      [
        "Greedy decoding",
        "The demo always chooses the most likely token. Each choice changes the context for the next prediction.",
      ],
      [
        "Sampling",
        "Choosing according to the probabilities gives less likely tokens a chance. Even a highly probable answer can be factually wrong.",
      ],
    ],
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
    task: "Select each group to see how 100 tickets could be divided.",
    points: [
      [
        "Prevent leakage",
        "Remove duplicates and keep related tickets in the same group. Otherwise, the model may see a near-copy of a test ticket during training.",
      ],
      [
        "Keep a final test",
        "Train on one group and use validation results to choose settings. Save the test group for the final evaluation. The proportions can vary.",
      ],
    ],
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
    task: "Train a few steps, then reset and try a higher learning rate.",
    points: [
      [
        "Loss",
        "Here, loss is the average squared difference between predictions and targets. A loss of zero means the line passes through all three points.",
      ],
      [
        "Gradient descent",
        "The gradient tells us how loss changes with the weight. The learning rate sets the size of the update. Large steps can overshoot the best weight.",
      ],
    ],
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
    task: "Compare three ways to teach a chatbot about sunrise.",
    points: [
      [
        "Supervised fine-tuning",
        "The model practices following instructions by learning from pairs of requests and helpful answers.",
      ],
      [
        "Preference training",
        "Reviewers can compare two replies to the same request. Their choices help train the model to favor more useful answers.",
      ],
    ],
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
    task: "Compare the answers with and without the club handbook.",
    points: [
      [
        "Retrieval",
        "Retrieval-augmented generation (RAG) searches documents for relevant passages and adds them to the prompt. This gives the model new information without retraining.",
      ],
      [
        "Verification",
        "Retrieval can miss a passage or return an outdated one. Check the answer against the original document.",
      ],
    ],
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
    task: "Compare both approaches and count the urgent tickets each finds.",
    points: [
      [
        "Accuracy and recall",
        "Accuracy counts correct decisions across all tickets. Urgent recall measures the share of urgent tickets found. Missing every urgent ticket can still give 90% accuracy here.",
      ],
      [
        "After release",
        "Track errors, response time and cost. Keep previous versions so you can roll back if a new model performs worse.",
      ],
    ],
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
