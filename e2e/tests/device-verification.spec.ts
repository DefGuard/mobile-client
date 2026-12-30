import { $ } from "@wdio/globals";
import {
	type CoreApi,
	type EnrollmentFixture,
	loggedInCoreApi,
} from "../helpers/coreApi.js";
import {
	enrollAndStartVerification,
	expectCodeMatchesCore,
} from "../helpers/deviceVerification.js";
import {
	expectMenuItemMissing,
	waitForInstanceScreen,
} from "../helpers/instance.js";
import { containsLabel } from "../helpers/selectors.js";

describe("device verification", () => {
	let core: CoreApi;
	let fixture: EnrollmentFixture;

	beforeEach(async () => {
		core = await loggedInCoreApi();
	});

	afterEach(async () => {
		if (fixture?.ephemeral) {
			await core.deleteUser(fixture.username);
		}
	});

	it("verifies the device after the codes match", async () => {
		fixture = await core.createEnrollmentFixture();
		const { deviceId, sessionId } = await enrollAndStartVerification(
			core,
			fixture,
		);
		await expectCodeMatchesCore(core, deviceId, sessionId);

		await core.verifyDevice(deviceId);

		await waitForInstanceScreen();
		await $(containsLabel("Verified")).waitForDisplayed();
		await expectMenuItemMissing("instance_actions_verify");
	});
});
