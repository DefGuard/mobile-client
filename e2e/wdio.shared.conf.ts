import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import ResultsReporter, {
	clearResults,
	mergeResults,
} from "./helpers/resultsReporter.js";

const here = import.meta.dirname;

const envFile = path.resolve(here, ".env");
if (fs.existsSync(envFile)) {
	process.loadEnvFile(envFile);
}

process.env.APPIUM_HOME ??= path.join(os.homedir(), ".appium");

const APPIUM_PORT = 4723;
const TEST_TIMEOUT_MS = 180_000;
const WAIT_FOR_TIMEOUT_MS = 30_000;

export const projectRoot = here;

// Results for DefGuard/testing (see helpers/resultsReporter.ts), uploaded by CI. One
// results file per platform: the config file's name (wdio.android.conf.ts,
// wdio.ios.conf.ts) says which, so each platform's job is told apart when gathered.
const resultsDir = path.join(here, "results");

export const results = (platform: "android" | "ios") => ({
	reporters: [
		"spec",
		[
			ResultsReporter,
			{ resultsDir, testDir: path.join(here, "tests"), projectName: platform },
		],
	] as WebdriverIO.Config["reporters"],
	clear: () => clearResults(resultsDir),
	merge: (exitCode: number) =>
		mergeResults(
			resultsDir,
			path.join(here, `wdio.${platform}.conf.ts`),
			exitCode,
		),
});

export const sharedConfig: Partial<WebdriverIO.Config> = {
	hostname: "127.0.0.1",
	port: APPIUM_PORT,
	logLevel: "warn",
	specs: ["./tests/**/*.spec.ts"],
	maxInstances: 1,

	services: [
		[
			"appium",
			{
				logPath: path.resolve(here, "logs"),
				args: {
					port: APPIUM_PORT,
					address: "127.0.0.1",
					allowInsecure: "uiautomator2:adb_shell",
				},
			},
		],
	],

	specFileRetries: 1,
	reporters: ["spec"],
	mochaOpts: { timeout: TEST_TIMEOUT_MS },
	waitforTimeout: WAIT_FOR_TIMEOUT_MS,
	connectionRetryTimeout: 240_000,
};
