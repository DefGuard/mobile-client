import { $ } from "@wdio/globals";
import {
	type CoreApi,
	type EnrollmentFixture,
	loggedInCoreApi,
} from "../helpers/coreApi.js";
import {
	closeBlockedOutcome,
	enrollAndStartVerification,
} from "../helpers/deviceVerification.js";
import {
	expectLocationBlocked,
	expectMenuItemMissing,
	waitForInstanceScreen,
} from "../helpers/instance.js";
import { containsLabel } from "../helpers/selectors.js";

describe("device blocked during verification", () => {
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

	it("blocks the device and its locations", async () => {
		fixture = await core.createEnrollmentFixture();
		const { deviceId } = await enrollAndStartVerification(core, fixture);

		await core.blockDevice(deviceId);
		await closeBlockedOutcome();

		await waitForInstanceScreen();
		await $(containsLabel("Device blocked")).waitForDisplayed();
		await expectLocationBlocked();
		await expectMenuItemMissing("instance_actions_verify");
	});
});
