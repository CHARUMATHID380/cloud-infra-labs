# AI Agent with n8n (Gemini + Memory)

A conversational AI agent built visually in [n8n](https://n8n.io), using
Google Gemini as the LLM and a simple in-memory buffer so the agent
retains context across a conversation.

## What an AI agent is

An AI agent is an autonomous system that uses an LLM plus tools/memory to
pursue a goal on a user's behalf — anywhere from answering questions to
multi-step task automation. n8n lets you assemble one visually as a
workflow of connected nodes instead of writing an orchestration loop
by hand.

## Workflow structure

```
[Chat Trigger] → [AI Agent] → [Google Gemini Chat Model]
                             → [Simple Memory]
```

1. **Chat Trigger** (`On chat message`) — entry point; can be made
   publicly accessible so anyone with the link can talk to the agent.
2. **AI Agent** node — the orchestrator; routes the incoming message to
   the chat model and memory.
3. **Google Gemini Chat Model** — the LLM backing the agent. Requires an
   API key from [Google AI Studio](https://aistudio.google.com/).
4. **Simple Memory** — a basic buffer so the agent remembers prior turns
   in the same conversation.

`workflow.json` in this folder is an importable n8n workflow matching
this structure — import it via n8n's **Import from File** option, then
attach your own Gemini credential.

## Setup steps

1. Create an n8n workspace and start a new workflow.
2. Add a **Chat Trigger** node; set it to public if you want a shareable
   link.
3. Add an **AI Agent** node connected to the trigger.
4. Connect a **Google Gemini Chat Model** node as the agent's model,
   and paste in your Google AI Studio API key as the credential.
5. Connect a **Simple Memory** node as the agent's memory.
6. Send a test message in the chat panel to activate both connections.
7. Publish the workflow and use the generated chat URL to talk to the
   agent from anywhere.

## Notes

- Treat the Gemini API key like any other secret — store it as an n8n
  credential, never hardcode it into the workflow JSON before sharing it.
- Simple Memory is in-process and resets with the workflow; swap in a
  persistent memory node (e.g. backed by Redis/Postgres) for anything
  beyond a demo.
