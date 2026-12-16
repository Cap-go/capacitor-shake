# Capacitor Shake Plugin: Detect Shake Gestures on iOS and Android

<a id="capgocapacitor-shake"></a>

Detect when users shake their phone in your Capacitor app, to open feedback, undo an action or reveal a debug menu.

`@capgo/capacitor-shake` is a Capacitor plugin for iOS and Android, usable in Ionic and plain Capacitor apps. It fires a `shake` event from the system shake motion on iOS and from accelerometer-based detection on Android.

<a href="https://capgo.app/?ref=plugin_shake"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-shake" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_shake">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_shake) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-shake` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-shake to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_shake) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_shake)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-shake/main/assets/github-social-preview.png" alt="@capgo/capacitor-shake for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Shake event**: `addListener('shake', ...)` calls your code on each shake.
- **iOS**: uses the system shake motion event.
- **Android**: accelerometer-based detection with a tuned threshold.
- **Clean up**: remove the listener when you no longer need it.
- **Platforms**: iOS and Android. Not available on web.

## Documentation

Read the full [Capacitor Shake plugin documentation](https://capgo.app/docs/plugins/shake/) on the Capgo docs, or start with the [Capacitor Shake getting started guide](https://capgo.app/docs/plugins/shake/getting-started/).

<a id="compatibility"></a>

## Capacitor version compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

Upgrading an existing app from v8? Read [Migrating from v8 to v9](#migrating-from-v8-to-v9) before you run the install command, because v9 needs Capacitor 9 installed in the same step.

<a id="install"></a>

## Install the Capacitor Shake plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-shake` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-shake
npx cap sync
```

## Migrating from v8 to v9

v9 of `@capgo/capacitor-shake` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-shake@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/capacitor-accelerometer`](https://github.com/Cap-go/capacitor-accelerometer) ([docs](https://capgo.app/docs/plugins/accelerometer/)) — Need more than Detecting physical device shake gestures derived from the accelerometer? `@capgo/capacitor-accelerometer` includes this plus Raw continuous X/Y/Z acceleration readings for custom gesture math, tilt controls, physics, or motion logging.
<!-- capgo-related-plugins:end -->

<a id="api"></a>

## Capacitor Shake plugin API

<docgen-index>

* [`addListener('shake', ...)`](#addlistenershake-)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Shake Plugin interface for detecting shake gestures on mobile devices.
This plugin allows you to listen for shake events and get plugin version information.

### addListener('shake', ...)

```typescript
addListener(eventName: 'shake', listenerFunc: () => void) => Promise<PluginListenerHandle>
```

Listen for shake event on the device.

Registers a listener that will be called whenever a shake gesture is detected.
The shake detection uses the device's accelerometer to identify shake patterns.

| Param              | Type                       | Description                                         |
| ------------------ | -------------------------- | --------------------------------------------------- |
| **`eventName`**    | <code>'shake'</code>       | The shake change event name. Must be 'shake'.       |
| **`listenerFunc`** | <code>() =&gt; void</code> | Callback function invoked when the phone is shaken. |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

Returns the current version of the native plugin implementation.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |

</docgen-api>
