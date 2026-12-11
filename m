Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990969;
	b=BBkhXOGeBvB7qiT8jRSw+XECQVG9slh3RxyMLArlYfMDCNqyQ5UC5hm1H2Gcb2WFgZ3D
	 ynO2sC9sEJr6+2kVqXmPPxpdNrCQKAaUoP8/MnEwvYvrmoWakptUULZosNCiSabFo968t
	 XLQFeyxhc4gxWwPyISZ/m0FBprkxQ1HHiEn24Jth4gGVKX1qPGkW/DcNxwBcCsNDTvnIQ
	 FuGIjySyPOyeAqO0pD0uQisQMlYcz98kbkJgY5CV8ERUm2gnq4aLq2Rm3rCznWDg/Wa56
	 tqclFmQ5zDZYWk1GQINMHKRLCLwPmAdkBW0Bmbsj3qouw+crPa2ViSgEeN0P5DCbDCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990969;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z9oKQHT32FS0iekBzb0BbM1LI0aomOWoerYml8M2D74=;
	b=mIkkvSepT5Ond9T6u502BjDPkvmqNvq9lQjfN/fiOiyNVuESrjdTBWhViRR2QyySVrGU
	 BXYwDiKN+yh3PkxF/bQVJFEvjp5rwP6BeXgRAiLPEDen/TJAtbie8xrFjJ96p4BMhGTFI
	 TVyBDjhNLuuNZV2w8sEbJs/sCuobrUGjgo6u/D9bNIrdVGR696zElO6aanDNUA1ShXMv9
	 0fW0N4iffVRNiyperlKdvAq5rZ7KtffbqBtGpLpQ6p8wiMtiP5dwkIRcgwgkiUjZF+l2t
	 AB8YglYQ+bYD74Dw/4FRKQ77kaifTByByhnQu59u1ZKBg5fvtMilZVdNJFIvNqMfEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxLfErL+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F8B606A325;
	Fri, 11 Dec 2026 12:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxLfErL+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0431F0092B;
	Fri, 11 Dec 2026 12:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990968;
	bh=z9oKQHT32FS0iekBzb0BbM1LI0aomOWoerYml8M2D74=;
	h=From:Subject:Date:To:Cc;
	b=JxLfErL+rMFevrwPazh9hId0QgIydAYC3JTvSHAQLOHhfosIhs/7if+0wLLPAtCIB
	 vAa+GuZenGFLiySgBPnLPrx3AcGKte1SF5HQ83W9OSgbVzS2awu1tOSnxpG44KDvWF
	 LgXN+BFznw1WeSuHUtPEVtsDSpQ61Qh9Fb7GXuyXYJ5ABvhAFr7FT96nbKHCs6xB/O
	 a5DiPPvFmUXV+/b6D2lW3nx3xgnfU0M82AkZXfAF9WKzxfpQqBnTLf7eg2TdZYJ7hj
	 lQwuSNPCuOiYLMsShdmuqKTwV/ZqIVfUSv/7ikABaPpCRnBjfVJe4Sbejh/8Y0f6Gd
	 hkMpLKTxdZbHA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Subject: [PATCH v5 0/2] rust: impl_flags: add convenience functions
Date: Fri, 11 Dec 2026 13:09:09 +0100
Message-Id: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAOXnG2sC/4XNQW7CMBAF0Ksgr+tqZmyHwIp7VF3E9jhYpAnYa
 dQK5e41VGpUoYjl/5p5/yoyp8hZ7DdXkXiKOQ59CeZlI9yx6VuW0ZcsCKgCQiPjx7mToWvaLBv
 v41juswSlIQRnG2N3oryeE4f4dWff3n9z4stn0celPMY8Dun7Pj3hrX2yMqEEWRlVuzrYWqM7n
 Dj13L0OqRU3caJFqWBNoaKApy1pCroC+6CoPwVxVVFFMRa3DtCRRfOg6EUhqFcUXRTWZgek0Fm
 v/ynzPP8A7yQQP6ABAAA=
X-Change-ID: 20260215-impl-flags-additions-0340ffcba5b9
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3681; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=oE7UMUxEw/BRrCcd+B2kQyoYMD0e+XsieSluCjHY/BE=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrG+fouyROZqfFt4q4ltygC3cMq0R+qA8833zWS
 98MBQ1C94CJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxvn6AAKCRD6UCkIqsW9
 0LcLEACQHWmvkjpD6q9ZTR3cMom0Cni7/MCLWimsAH6hxmMxcqzWpk3S5d2snBEWtH0WCzHD/pT
 a4hrVR0aldKlsMD2F4gmIuMH8QH8q2SmLeKHOg3ZSt/W5pe9L/VESEJTSSgYtyv7rgQTy4RRz4Y
 Q/RZRw8Dbnz+Mufb6NKcy1Qy5ikddKg4mf9CKkRAp5IZm7rLQmzvxnRYY8gZaCIv9hRQAZRsn2K
 7JpHMbx7BOR0PphRuuuRpempNTwIixsM2zalNHemc6OU+cOJTcP6gJESL3oQSFHclRkPNBMW0d8
 xUaIPt+/8XS7zWvl9V/yY6MbXd5r3JbgbR8E8n+9+fwTFSrg/fSZbFz23E/UaOzeHBc9vtoSKz9
 /hJy7xqWTg+oQmU5H/3EdIjfOTwanBqkGOmG8bwnSzKlxbJyz2f8GLmjJsu2l0kkWx4VdyoFHVh
 AJMLlXUc224wNZpVM6w1/23h9rvpRzd4Y6A44gT62rXk0o5J1us3V/yQkwAzFJOGCcPmBP90D6H
 VATmXwJVIH6POXuhNlyzQqDSWj9BEZHqHO/gtj20a8p9/WZW7jsQzbzPd+wW22aFYPSowaKXVTs
 9TWDpCCjQZQxxKr4aVtucTnz8EQBQ2fIpF3Kq4zIPFU1l22sZf1XrjcCQVWl5mys4iEcqjyTrRU
 WLvka+GapRRQulQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add a few convenience functions that make it easier to work with the
`impl_flags` module and C APIs.

These conversion functions are useful when assigning flags to C structs in
Rust abstractions:

  let mut lim: bindings::queue_limits = pin_init::zeroed();

  if self.rotational {
      lim.features = Feature::Rotational.into();
  }

  if self.write_cache {
      lim.features |= Feature::WriteCache;
  }

Or when providing flags from C to Rust:

  impl<T: Operations> RequestInner<T> {
      pub fn flags(&self) -> Flags {
          // SAFETY: By C API contract and type invariant, `cmd_flags` is valid for read.
          let flags = unsafe { (*self.0.get()).cmd_flags & !((1 << bindings::REQ_OP_BITS) - 1) };
          Flags::try_from(flags).expect("Request should have valid flags")
      }
  }

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v5:
- Use fully qualified paths for `Result`, `Ok`, `Err` and `Into` in the
  code generated by `impl_flags!` (Sashiko).
- Let `BitOrAssign<$flag>` for the underlying type delegate to
  `BitOr<$flag>` (Sashiko).
- Document the generated conversions and the operators on the underlying
  type in the `impl_flags!` documentation.
- Rebase on `rust-next`, which carries the `bits()` prerequisite.
- Link to v4: https://msgid.link/20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org

Changes in v4:
- Return a dedicated error type, `UnknownFlags`, from the generated
  `TryFrom` implementation instead of `EINVAL` (Gary).
- Drop `#[doc(hidden)]` from the `impl_flags` module, so that
  `UnknownFlags` is documented.
- Link to v3: https://msgid.link/20261105-impl-flags-additions-v3-0-5b17c01c2b15@kernel.org

Changes in v3:
- Use `Self` instead of `$flags` in the `TryFrom` implementation (Miguel).
- Drop the hand-written `TryFrom<u32> for VmMapFlags` in
`drivers/gpu/drm/tyr`, which is equivalent to, and now conflicts with, the
implementation generated by the macro. Without this, tyr fails to build
with E0119.
- Expand the commit message of patch 2 with a before-and-after
  comparison of the `gen_disk` call site, the alternatives considered
  (`as` cast, explicit `From`, container temporary), and the trade-off
  of offering operators on the underlying type (Miguel, Gary).
- Use `pin_init::zeroed()` instead of `core::mem::zeroed()` in the
  patch 2 commit message example (Miguel).
- Rebase on v7.4-rc1 and on v3 of the `bits()` prerequisite patch.
- Link to v2: https://msgid.link/20260605-impl-flags-additions-v2-0-0d27242f460b@kernel.org

Changes in v2:
- Use an `as` cast instead of `core::mem::transmute` in
  `From<$flag> for $ty` (Miguel).
- Replace the `match` in `TryFrom::try_from` with an early-return
  `if` (Miguel)
- Construct the result directly instead of via `transmute` in `try_from`
  (Miguel).
- Use `Self` in the new conversion impls (Miguel).
- Mark `TryFrom::try_from` `#[inline]`.
- Extend the rustdoc example to demonstrate both new conversion
  impls (Miguel).
- Link to v1: https://msgid.link/20260215-impl-flags-additions-v1-0-6538c8fb841c@kernel.org

---
Andreas Hindborg (2):
      rust: impl_flags: add conversion functions
      rust: impl_flags: add bitwise operations with the underlying type

 drivers/gpu/drm/tyr/vm.rs | 13 -------
 rust/kernel/impl_flags.rs | 93 ++++++++++++++++++++++++++++++++++++++++++++++-
 rust/kernel/lib.rs        |  1 -
 3 files changed, 92 insertions(+), 15 deletions(-)
---
base-commit: 21227ca9c49b3755414b4cfc8e492538d1dee0a4
change-id: 20260215-impl-flags-additions-0340ffcba5b9

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


