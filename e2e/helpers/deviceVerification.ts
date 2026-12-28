import { $, driver } from "@wdio/globals";
import type { CoreApi, EnrollmentFixture } from "./coreApi.js";
import { completeEnrollment } from "./enrollment.js";
import { tap, tapMenuItem, waitForInstanceScreen } from "./instance.js";
import { byId, containsLabel, labelOf } from "./selectors.js";

const code = () => byId("device_verification_code");
const closeOutcome = () => byId("device_verification_close");

const shownCode = async () =>
	((await labelOf(code())) ?? "").replace(/\s/g, "");

const openDeviceVerification = async () => {
	await tapMenuItem("instance_actions_verify");
	await $(code()).waitForDisplayed({
		timeoutMsg: "The device verification screen did not show a code",
	});
};

export const enrollAndStartVerification = async (
	core: CoreApi,
	fixture: EnrollmentFixture,
) => {
	await completeEnrollment(fixture);
	await waitForInstanceScreen();

	const deviceId = await core.onlyDeviceId(fixture.username);
	const { session_id: sessionId } =
		await core.startDeviceVerification(deviceId);
	await openDeviceVerification();
	return { deviceId, sessionId };
};

export const expectCodeMatchesCore = async (
	core: CoreApi,
	deviceId: number,
	sessionId: number,
) => {
	// the code may renew between both reads
	await driver.waitUntil(
		async () =>
			(await shownCode()) ===
			(await core.deviceVerificationCode(deviceId, sessionId)),
		{
			interval: 1_000,
			timeoutMsg: "The app and the core show different verification codes",
		},
	);
};

export const closeBlockedOutcome = async () => {
	await $(closeOutcome()).waitForDisplayed({
		timeoutMsg: "The verification screen did not report an outcome",
	});
	await $(containsLabel("Device blocked")).waitForDisplayed();
	await tap(closeOutcome());
	await $(closeOutcome()).waitForExist({ reverse: true });
};
