# TinyAZ · 用 598 个汉字认英文

手写一个 F，再给它加一横。TinyAZ 会跟着笔迹重新打分，看看它什么时候改口说 E。

[在线手写](https://xvhuan.github.io/TinyAZ/) · [下载离线手写板](https://raw.githubusercontent.com/xvhuan/TinyAZ/main/TinyAZ-Pen.html)

[识别源码](Hanzi1500.py) · [598 个汉字（UTF-8）](re28.txt) · [实验与模型对比](RESEARCH.md)

把 `TinyAZ-Pen.html` 保存到本地，用浏览器打开即可手写。不需要联网、安装依赖或下载数据集。

页面会按浏览器偏好顺序选择中文或英文，无匹配时使用英文。右上角可以切换语言，浏览器会记住你的选择。写完一笔，地球上的粒子会组成预测字母。

## 汉字是怎么变成权重的？

每个字母分到 23 个汉字，共 26 × 23 = 598 个。程序用 `ord` 取出汉字的码位，经正弦运算展开成两组权重。它不理解汉字的含义，用的是训练时选出的数值。

输入是一张 28 × 28 灰度图。程序提取 4 × 4 个位置、每个位置 7 个方向的特征，分别给 A–Z 打分，选分数最高的字母。大小写归为同一类。

默认模型 [Hanzi1500.py](Hanzi1500.py) 的 **1,497 字节**包括 301 字节代码和 1,196 字节汉字。文件使用 GBK 编码、LF 换行；不要另存为 UTF-8。体积不包含 Python、NumPy、输入图片、手写板预处理或训练程序。

## 快速试跑

Python 3.10+，在项目根目录执行 `python -m pip install -r requirements.txt`。模型需要调用方提供变量 `X`，下面的例子用 NumPy 画一个 E：

```python
from pathlib import Path
import numpy as np

image = np.zeros((28, 28), dtype=np.uint8)
image[4:24, 6:9] = 255
image[4:7, 6:22] = 255
image[12:15, 6:19] = 255
image[21:24, 6:22] = 255

source = Path("Hanzi1500.py").read_bytes()
scope = {"X": image}
exec(compile(source, "Hanzi1500.py", "exec"), scope)
print(chr(65 + int(scope["p"])))
```

## 复现 90.75%

从 [NIST EMNIST](https://www.nist.gov/itl/products-and-services/emnist-dataset) 获取压缩版 IDX 数据。把原始 `gzip.zip` 放在项目根目录，无需解压。也可以把其中的 `emnist-letters-*.gz` 文件放到 `dataset/`，把命令中的 `gzip.zip` 换成 `dataset`。

```sh
python check.py gzip.zip Hanzi1500.py
```

EMNIST Letters 测试集：**18,877 / 20,800**，首选准确率 **90.75%**。这是测试集成绩，不是任意人在手写板上的准确率。查看 [混淆矩阵](Hanzi1500.py.csv) 可以看到模型容易混淆的字母，例如 I 和 L。

## 修改与重建

- `python train.py gzip.zip 1500` 重新训练，生成 `retrained1500.py`。不同浮点环境可能得到不同的汉字组合。
- `python release.py` 从存档汉字重建五个 GBK 模型，会覆盖对应模型文件。
- `python build.py` 用现有模型、混淆矩阵和 [页面模板](page.tpl) 重建离线手写板。
- 修改 [页面组件](web/view.tsx)、样式、交互或粒子效果后，执行 `pnpm install --frozen-lockfile`、`pnpm check`、`pnpm build`。构建会更新模板和离线 HTML。发布到 Pages 时，将 HTML 同步到 `docs/index.html`。

## 数据与许可

代码使用 [MIT 许可证](LICENSE)。项目灵感来自 [Miles Cranmer 的手写数字识别实验](https://x.com/MilesCranmer/status/2137236204248764563)。地球轮廓采用 [Natural Earth 陆地数据](https://www.naturalearthdata.com/downloads/110m-physical-vectors/110m-land/)。

数据集未随仓库分发。数据引用：Cohen 等，[EMNIST: Extending MNIST to handwritten letters](https://doi.org/10.1109/IJCNN.2017.7966217)，IJCNN 2017。
