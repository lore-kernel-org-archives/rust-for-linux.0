Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850729;
	b=QdIMFKCwEpZEBU8ZLIePz1iHLFL/MaBSnz3xxFABIXRJ8YxBr9TbeBsd2tAono4iJLEE
	 Q82tdfVbwYqXXwhAW+rry1rX/tgOQ9X0X02rnxJmVoHYQEopw4PYCAxyvCQ5573B1y9Se
	 GX+oRs7RQ8/BdrgRA3R2cwzPtXCUdZvUd8R4Sbuyo+UjPNEMTdLQUo8RWpNqdfbSNH9Sb
	 Ml2ton0I76A7w9O+QcNsJp9Mb72JgjZp+UsD424y+95ZzNToBYIwnoPwjEzuCdyCc0D9q
	 B/hN9bilAoZOSsGg7sy6TE54dq6L/xCVKZHGtgV4c/uyGSJ0QRZ2H6v0syJRWjfrvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850729;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=lZcpp4sesRm4nkIOaydT8ZVRSbytXMzTbn6mqV+ghjY=;
	b=N1wICIZO+LnBOaB6qCLKJA/CZ3mf7zNZTCfgwEfKmfyss47VvANoTBgH+2uJXWam3Snv
	 OPLCjzywiK+4Ezp2ZODLa0DHUAyS8p32Cjuh0OmGUwSTOzv3vz9+2xYnZCjdiPU9ezYHl
	 Zc9AOHouTQjdUZodkkJSo3UqQRO5rJ3liTg9iQFI61qElNtEdAZtP0KE4lKBxV9fW3M9/
	 Ub5HWfc/H0cmnjJhYTRXgv41MwI9ztfWRWWSDbaYMWajy5jvnZfxwaZexU2rqki+MOAxV
	 i7WtKhCzxu0OcomXy2e6M7z2T7yP+JXvP2FYqlwUSmGyPnKK+0WsgctoELAeJt1PwGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Het+ONfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844CA606A31A;
	Wed,  9 Dec 2026 21:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Het+ONfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F1E1F0092B;
	Wed,  9 Dec 2026 21:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850729;
	bh=lZcpp4sesRm4nkIOaydT8ZVRSbytXMzTbn6mqV+ghjY=;
	h=From:Date:Subject:To:Cc;
	b=Het+ONfCRdX/g3mM9BaTt9ncUqlk3y3WyKhy4LDoTYHvunWTsmLUJed9kJpL+0R1Z
	 IVlZGWX3/+d+pBK8DqUEBz2U/GVU7sRu/I/RDhgxOF9LDpkmTgvQrrlMDVYp9G8GHy
	 vMrQIgLMhJuGOXHXgcajHKvdTqv4d9xKsFbkVLOSbQsXWhHb/buluh2UCL3uxltIt7
	 pm6w0HISUm4N1j864Hd4mulZU+4psWBrjYXXQvhefcbsPRa+FAcwNC3qmYjhLaHLMc
	 +wSZZ1+qaQY1nDxMmUBUQCNjye5cyNE0ecZdzyQfnovjvIUmq4YoAOgl2Tys0j7EM+
	 IPauJsN8TRCtA==
From: Daniel Almeida <daniel.almeida@kernel.org>
Date: Wed, 09 Dec 2026 18:12:01 -0300
Subject: [PATCH] rust: regulator: remove devm_enable() and
 devm_enable_optional()
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-regulator-remove-devm-v1-1-2d9187c4ec2b@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMBCE4VeRPTcQgxT0VaSHrJnaFTVlo0EQ3
 71pe5vvMP9JCSpI1FUnKbIkiWtBfatoePl1hJFQTM66e+1saxTjPvstallLzDABeTHcsA3cskf
 DVL5vxVOOX7d//J12njBs3xhd1wfu04LCeQAAAA==
X-Change-ID: 20261209-regulator-remove-devm-b4b0db9bae4b
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Daniel Almeida <daniel.almeida@kernel.org>
X-Mailer: b4 0.15.2

devm_enable() and devm_enable_optional() have had no users in the tree
since they were added in commit 2e0fd4583d0e ("rust: regulator: add
devm_enable and devm_enable_optional").

A driver that keeps a regulator enabled for as long as it is bound can
store a Regulator<Enabled> in its private data instead. Since devres can
lead to subtle ordering issues with the lifetime design used for device
resources in Rust, devm_* helpers that add little benefit are better
avoided [1].

Remove both functions, their C helpers and the doc example that uses
them.

Link: https://lore.kernel.org/all/DNB8AEF8FZAL.2BM2TS3G55AMO@kernel.org/ [1]
Signed-off-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 rust/helpers/regulator.c | 13 -----------
 rust/kernel/regulator.rs | 61 +-----------------------------------------------
 2 files changed, 1 insertion(+), 73 deletions(-)

diff --git a/rust/helpers/regulator.c b/rust/helpers/regulator.c
index b1ac904fe33f..cdfc0e4d8b02 100644
--- a/rust/helpers/regulator.c
+++ b/rust/helpers/regulator.c
@@ -42,17 +42,4 @@ __rust_helper int rust_helper_regulator_is_enabled(struct regulator *regulator)
 	return regulator_is_enabled(regulator);
 }
 
-__rust_helper int rust_helper_devm_regulator_get_enable(struct device *dev,
-							const char *id)
-{
-	return devm_regulator_get_enable(dev, id);
-}
-
-__rust_helper int
-rust_helper_devm_regulator_get_enable_optional(struct device *dev,
-					       const char *id)
-{
-	return devm_regulator_get_enable_optional(dev, id);
-}
-
 #endif
diff --git a/rust/kernel/regulator.rs b/rust/kernel/regulator.rs
index 1eaae86a2e21..84b5a8cca538 100644
--- a/rust/kernel/regulator.rs
+++ b/rust/kernel/regulator.rs
@@ -18,7 +18,7 @@
 
 use crate::{
     bindings,
-    device::{Bound, Device},
+    device::Device,
     error::{from_err_ptr, to_result, Result},
     prelude::*,
 };
@@ -72,43 +72,6 @@ pub struct Error<State: RegulatorState> {
     /// The regulator that caused the error, so that the operation may be retried.
     pub regulator: Regulator<State>,
 }
-/// Obtains and enables a [`devres`]-managed regulator for a device.
-///
-/// This calls [`regulator_disable()`] and [`regulator_put()`] automatically on
-/// driver detach.
-///
-/// This API is identical to `devm_regulator_get_enable()`, and should be
-/// preferred over the [`Regulator<T: RegulatorState>`] API if the caller only
-/// cares about the regulator being enabled.
-///
-/// [`devres`]: https://docs.kernel.org/driver-api/driver-model/devres.html
-/// [`regulator_disable()`]: https://docs.kernel.org/driver-api/regulator.html#c.regulator_disable
-/// [`regulator_put()`]: https://docs.kernel.org/driver-api/regulator.html#c.regulator_put
-pub fn devm_enable(dev: &Device<Bound>, name: &CStr) -> Result {
-    // SAFETY: `dev` is a valid and bound device, while `name` is a valid C
-    // string.
-    to_result(unsafe { bindings::devm_regulator_get_enable(dev.as_raw(), name.as_char_ptr()) })
-}
-
-/// Same as [`devm_enable`], but calls `devm_regulator_get_enable_optional`
-/// instead.
-///
-/// This obtains and enables a [`devres`]-managed regulator for a device, but
-/// does not print a message nor provides a dummy if the regulator is not found.
-///
-/// This calls [`regulator_disable()`] and [`regulator_put()`] automatically on
-/// driver detach.
-///
-/// [`devres`]: https://docs.kernel.org/driver-api/driver-model/devres.html
-/// [`regulator_disable()`]: https://docs.kernel.org/driver-api/regulator.html#c.regulator_disable
-/// [`regulator_put()`]: https://docs.kernel.org/driver-api/regulator.html#c.regulator_put
-pub fn devm_enable_optional(dev: &Device<Bound>, name: &CStr) -> Result {
-    // SAFETY: `dev` is a valid and bound device, while `name` is a valid C
-    // string.
-    to_result(unsafe {
-        bindings::devm_regulator_get_enable_optional(dev.as_raw(), name.as_char_ptr())
-    })
-}
 
 /// A `struct regulator` abstraction.
 ///
@@ -184,28 +147,6 @@ pub fn devm_enable_optional(dev: &Device<Bound>, name: &CStr) -> Result {
 /// }
 /// ```
 ///
-/// If a driver only cares about the regulator being on for as long it is bound
-/// to a device, then it should use [`devm_enable`] or [`devm_enable_optional`].
-/// This should be the default use-case unless more fine-grained control over
-/// the regulator's state is required.
-///
-/// [`devm_enable`]: crate::regulator::devm_enable
-/// [`devm_optional`]: crate::regulator::devm_enable_optional
-///
-/// ```
-/// # use kernel::prelude::*;
-/// # use kernel::device::{Bound, Device};
-/// # use kernel::regulator;
-/// fn enable(dev: &Device<Bound>) -> Result {
-///     // Obtain a reference to a (fictitious) regulator and enable it. This
-///     // call only returns whether the operation succeeded.
-///     regulator::devm_enable(dev, c"vcc")?;
-///
-///     // The regulator will be disabled and put when `dev` is unbound.
-///     Ok(())
-/// }
-/// ```
-///
 /// ## Disabling a regulator
 ///
 /// ```

---
base-commit: ea2869a85a3c0ec1e9878580595bf69624821011
change-id: 20261209-regulator-remove-devm-b4b0db9bae4b

Best regards,
--  
Daniel Almeida <daniel.almeida@kernel.org>

