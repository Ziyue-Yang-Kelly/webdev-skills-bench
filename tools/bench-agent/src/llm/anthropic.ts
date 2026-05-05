// Copyright (c) 2023-2024 Continue Dev, Inc.
// Copyright (c) 2025 Bytedance Ltd.
// SPDX-License-Identifier: Apache-2.0
//
// This file has been modified by Bytedance Ltd on AnthropicLLM
//
// Original file was released under Apache-2.0, with the full license text
// available at https://github.com/continuedev/continue?tab=Apache-2.0-1-ov-file.
//
// This modified file is released under the same license.

import { ChatMessage, CompletionOptions } from '@web-bench/evaluator-types'
import { streamSse } from '../utils/stream'
import { BaseLLM } from './base'
import { ScheduleTask } from '../type'
const extendThinkingModel = ['claude-3-7-sonnet-latest']

export class AnthropicLLM extends BaseLLM {
  provider = 'anthropic'

  option = {
    model: 'claude-3-5-sonnet-20240620',

    contextLength: 1_000_000,

    extendThinking: false,

    temperature: 1,

    maxTokens: 64000,

    apiBase: 'https://api.anthropic.com/v1/',
  }

  async chat(
    messages: ChatMessage[],
    options: CompletionOptions
  ): Promise<{
    request: string
    response: string
    inputTokens?: number
    outputTokens?: number
    latencyMs?: number
  }> {
    const option = {
      ...options,
      stream: false,
      maxTokens: this.option.maxTokens,
    }
    const system = messages.find((msg) => msg.role === 'system')
    const body = JSON.stringify({
      ...this.convertArgs(option),
      messages: messages.filter((r) => r.role !== 'system'),
      system: system?.content,
      thinking:
        this.info.extendThinking && extendThinkingModel.includes(option.model)
          ? {
              type: 'enabled',
              budget_tokens: Math.round((options.maxTokens || this.option.maxTokens) * 0.8),
            }
          : undefined,
    })

    const request = {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Accept: 'application/json',
        'anthropic-version': '2023-06-01',
        'x-api-key': this.info.apiKey,
        //   ...(shouldCacheSystemMessage || this.cacheBehavior?.cacheConversation
        // 	? { "anthropic-beta": "prompt-caching-2024-07-31" }
        // 	: {}),
      },
      body,
    }

    const startedAt = Date.now()
    const response = await this.fetch(new URL('messages', this.option.apiBase), request)

    if (option.stream === false) {
      const value = await response.json()
      const latencyMs = Date.now() - startedAt

      // Anthropic Messages API non-streaming response schema:
      //   { content: [{type:"text", text:"..."}], usage: { input_tokens, output_tokens,
      //     cache_creation_input_tokens?, cache_read_input_tokens? }, ... }
      // We aggregate cache-read/creation tokens into input_tokens so the reported
      // `inputTokens` reflects the full billable input regardless of caching.
      const u = value?.usage || {}
      const inputTokens =
        (u.input_tokens ?? 0) +
        (u.cache_creation_input_tokens ?? 0) +
        (u.cache_read_input_tokens ?? 0)
      const outputTokens = u.output_tokens ?? 0

      return {
        request: body,
        response: value?.content?.pop()?.text || '',
        inputTokens: inputTokens || undefined,
        outputTokens: outputTokens || undefined,
        latencyMs,
      }
    }

    // Streaming branch: Anthropic sends `message_start` (with usage.input_tokens and
    // usage.output_tokens~1) and `message_delta` events (with a cumulative
    // usage.output_tokens). We capture input_tokens from message_start and track
    // the latest output_tokens from the stream.
    let res = ''
    let inputTokens: number | undefined
    let outputTokens: number | undefined

    for await (const value of streamSse(response)) {
      if (value.type == 'message_start') {
        const u = value?.message?.usage
        if (u) {
          inputTokens =
            (u.input_tokens ?? 0) +
            (u.cache_creation_input_tokens ?? 0) +
            (u.cache_read_input_tokens ?? 0) || undefined
          outputTokens = u.output_tokens ?? outputTokens
        }
        continue
      }
      if (value.type == 'message_delta' && value?.usage?.output_tokens != null) {
        outputTokens = value.usage.output_tokens
      }
      if (value.delta?.text) {
        res += value.delta.text
      }
    }
    const latencyMs = Date.now() - startedAt

    return {
      request: body,
      response: res,
      inputTokens,
      outputTokens,
      latencyMs,
    }
  }

  public convertArgs(options: CompletionOptions): CompletionOptions {
    const finalOptions = {
      top_k: options.topK,
      top_p: options.topP,
      temperature: options.temperature || this.option.temperature,
      max_tokens: options.maxTokens ?? 100 * 1024,
      model: options.model === 'claude-2' ? 'claude-2.1' : options.model,
      stop_sequences: options.stop?.filter((x) => x.trim() !== ''),
      stream: options.stream ?? true,
    }

    return finalOptions
  }

  // Note: do not override BaseLLM.countToken — the base class uses a tiktoken-based
  // estimator. We only use countToken for the rate-limiter's pre-request budget;
  // the reported token counts in the evaluator report come from `chat()`'s
  // `inputTokens / outputTokens` fields (which reflect the Anthropic API's
  // response.usage, i.e., the actual billable tokens).

  public checkLimit = ({ runningTask }: { runningTask: ScheduleTask[] }): boolean => {
    const RPM = 2_000 * 0.8
    const ITPM = 160_000 * 0.8
    const OTPM = 32000 * 0.8
    const now = +Date.now()
    const recentTasks = runningTask.filter((t) => now - t.requestTime <= 1000 * 60)
    if (recentTasks.length > RPM) { return false }
    const inputTokens = recentTasks.reduce((pre, cur) => pre + cur.inputTokens, 0)
    const outputTokens = recentTasks.reduce((pre, cur) => pre + cur.outputTokens, 0)
    return inputTokens < ITPM && outputTokens < OTPM
  }
}
