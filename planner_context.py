import inspect
from freefall.brain.prompt import build_context
from freefall.types import Frame
kw=dict(task="open the Naruto page on Wikipedia",frame=Frame(b"\xff\xd8jpeg",1280,800,0.0),turn=2,max_turns=9,held="none",confirmed=["open https://en.wikipedia.org/wiki/Naruto (ok)"],feedback=[])
new=dict(everywhere_notes=["My default browser is Firefox"],front_elsewhere="Firefox")
kw.update({k:v for k,v in new.items() if k in inspect.signature(build_context).parameters})
print(build_context(**kw))
