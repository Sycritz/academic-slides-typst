#let slides = (
  ("Learning from sequences", [*A visual study of sequence models* \ Academic presentation prototypes \ 2026]),
  ("Why sequence models?", [Observations arrive in order: measurements, words, and events. \ A useful model combines current evidence with relevant history. \ *Question:* how does the choice of memory affect prediction?]),
  ("Definitions and notation", [Let $x_t in RR^d$ denote an observation and $y_t in RR^k$ its target. \ A model with parameters $theta$ predicts $hat(y)_t = f_theta(x_(1:t))$. \ Training minimizes empirical loss $L(theta) = 1/N sum_(t=1)^N ell(hat(y)_t, y_t)$.]),
  ("From likelihood to loss", [For Gaussian residuals with fixed variance $sigma^2$, \ $p(y | x, theta) = product_t 1/(sqrt(2 pi) sigma) exp(- (y_t - hat(y)_t)^2 / (2 sigma^2))$ \ Taking negative logarithms and dropping constants gives \ $- log p(y | x, theta) = 1/(2 sigma^2) sum_t (y_t - hat(y)_t)^2 + C$.]),
  ("A useful identity", [*Theorem.* The mean minimizes squared error for a constant predictor. \ *Proof.* Write $sum_i (y_i - c)^2 = sum_i (y_i - overline(y))^2 + n(c - overline(y))^2$. \ The second term is nonnegative and vanishes exactly at $c = overline(y)$. $square$]),
  ("Feed-forward network", [#align(center)[#box(stroke: 1pt, inset: 10pt)[Input $x$] $arrow.r$ #box(stroke: 1pt, inset: 10pt)[Hidden $h$] $arrow.r$ #box(stroke: 1pt, inset: 10pt)[Output $hat(y)$]] \ $h = phi(W_1 x + b_1)$, $hat(y) = W_2 h + b_2$. \ The same mapping is applied independently to each input.]),
  ("LSTM memory", [#align(center)[#box(stroke: 1pt, inset: 8pt)[Previous state $h_(t-1), c_(t-1)$] $arrow.r$ #box(stroke: 1pt, inset: 8pt)[Gates + cell] $arrow.r$ #box(stroke: 1pt, inset: 8pt)[New state $h_t, c_t$]] \ $f_t = sigma(W_f [h_(t-1), x_t] + b_f)$, $i_t = sigma(W_i [h_(t-1), x_t] + b_i)$ \ $tilde(c)_t = tanh(W_c [h_(t-1), x_t] + b_c)$, $c_t = f_t dot c_(t-1) + i_t dot tilde(c)_t$ \ $o_t = sigma(W_o [h_(t-1), x_t] + b_o)$, $h_t = o_t dot tanh(c_t)$.]),
  ("Comparing architectures", [#table(columns: 3, inset: 8pt, [*Property*], [*Feed-forward*], [*LSTM*], [Input], [Fixed vector], [Sequence], [Memory], [None], [Recurrent state], [Parallelism], [Across examples], [Across sequences])]),
  ("Illustrative learning curves", [#image("../figures/curves.png", width: 75%) \ Synthetic curves illustrate possible optimization behavior, not measured performance.]),
  ("Illustrative predictions", [#image("../figures/panels.png", width: 85%) \ Synthetic data. Each panel shows a different prediction error pattern.]),
  ("Illustrative results", [#table(columns: 3, inset: 9pt, [*Model*], [*MAE*], [*RMSE*], [Constant], [0.42], [0.55], [Feed-forward], [0.31], [0.41], [LSTM], [0.24], [0.33]) \ Synthetic values for layout demonstration only.]),
  ("Python example", [```python
for x, y in loader:
    optimizer.zero_grad()
    prediction = model(x)
    loss = criterion(prediction, y)
    loss.backward()
    optimizer.step()
```]),
  ("Training algorithm", [*Input:* training set $D$, learning rate $eta$, initial parameters $theta$. \ *Repeat* for each minibatch $B subset.eq D$: \ 1. Compute $g = nabla_theta L_B(theta)$. \ 2. Update $theta arrow.l theta - eta g$. \ *Return* the fitted parameters $theta$.]),
  ("Methodology", [#align(center)[#box(stroke: 1pt, inset: 8pt)[Collect] $arrow.r$ #box(stroke: 1pt, inset: 8pt)[Split by time] $arrow.r$ #box(stroke: 1pt, inset: 8pt)[Train] $arrow.r$ #box(stroke: 1pt, inset: 8pt)[Evaluate]] \ Keep future observations out of training and tune using a separate validation interval.]),
  ("Literature", [Rumelhart, Hinton and Williams (1986) popularized backpropagation for learning representations. \ Hochreiter and Schmidhuber (1997) introduced long short-term memory for recurrent networks. \ Both provide foundations for modern sequence modeling.]),
  ("Conclusions", [– Model choice encodes assumptions about the available history. \ – Recurrent state offers a mechanism for sequence memory. \ – Evaluation must respect temporal ordering. \ – The numbers and plots in this deck are illustrative.]),
  ("References", [Rumelhart, D. E., Hinton, G. E., and Williams, R. J. (1986). Learning representations by back-propagating errors. _Nature_, 323, 533–536. \ Hochreiter, S., and Schmidhuber, J. (1997). Long short-term memory. _Neural Computation_, 9(8), 1735–1780.]),
  ("Appendix: gradients", [For $L = 1/N sum_t (hat(y)_t - y_t)^2$, \ $partial L / partial hat(y)_t = 2/N (hat(y)_t - y_t)$. \ For $hat(y)_t = w^top h_t + b$, the chain rule yields \ $nabla_w L = 2/N sum_t (hat(y)_t - y_t) h_t$. \ For recurrent models, $h_t$ also depends on earlier states. Backpropagation through time applies the chain rule across those dependencies.]),
)
