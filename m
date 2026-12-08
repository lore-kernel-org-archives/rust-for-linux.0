Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759301;
	b=jZGYBVp4RVRqq+cqIfWV9GU0wtqSCKIsfTVesFi4879wcK+gtvHrZyx3Ftfo5+1U8+l4
	 w0Hp8LBbO1EGx6t4tovDoctpsMubI7jyTYBwYniTkflovXh+taFG09OE4sTq3BbKectFQ
	 zIZMs44AjQtG9BVyWd+Ds3IJW64lCictDdA6BFmI/ij+BSw3k8F7zH97bcZcI4ynM284d
	 GpX2bI8pojFbMg4jxJIYpxG/DzCLorh1neTa3yfMHigeS7eWnZkIde2LyNSWFggq967+Z
	 Upy4nzGpRdQHVcGD19jy9nqGkX8d1RUpZrMsRrUZrDlkG2O6b3djlTO4NLaEXh9egqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759301;
	h=Received:DKIM-Signature:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Subject;
	bh=u4pEFxu4U9ypfCbQQVUTqdvO3ef32AfrCtWdh3PPi2Q=;
	b=iEbHo7KwyB/FzuY0z6OPvAJAV9Sr/TRRIJ9dk8Zmli2ikPF4KdmG0m9o/46InSc2JwzU
	 5nA1OJJYVhSE/p6bTzNgBHsH7MxieCiGs+J8Wl76pgye9k32hYJKwRsF90MMLuZ2pBpmZ
	 QhiZ1oLVTt5J3+MQV5GPzxDirYYsUBcgq9gvtUL0wrAin0jt9S4pPXrkLWnUEPiHdec5Q
	 qn6CxYpvahKh8PX83dPj6J/MeJp5IhfcM/3VNDipzRxjy/+YQKiLVXFBbFBHeDulicukw
	 SoIr8ogm0lN7aauLRn3fi/sYC6CnOo4bn8mCXSVtDyXHy1UFoToy7cy1TTe7KsFXO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0zHa+PV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DD8606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 19:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0zHa+PV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81331F0092B;
	Tue,  8 Dec 2026 19:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759301;
	bh=u4pEFxu4U9ypfCbQQVUTqdvO3ef32AfrCtWdh3PPi2Q=;
	h=Date:From:To:Cc:Subject;
	b=k0zHa+PV8TNAcOchEmXLapYO/zl0WR/GEHieXnEyIhSKraSnoMeNN+W6jX0bXbyFW
	 h5lE1lPwk43Q1KWOsPaznfxzSBna8tca17z0hFbGtDjGDFub6707tQVlsg1+loXTI3
	 ztdGd7NCp4Z6vBsYxbNKocaEZYWN1sMNOY6QJiifrUo+j1ZGcIMz17jEaQsHRfTSAW
	 70NLHIoonDQsHbUsi2Pid5HbvnWVVvNOZJyfk4IuhngWxvk/oKkSuVeLo1J7Xrf+Q8
	 M97qYZ+b1DzRTqqFzCPqv/I4z4pmTqlglHsZPOuSPALx3Q5Bp1WsmVqMDYXyGU1v4Y
	 LxPD3z4C0SSNA==
Date: Tue, 08 Dec 2026 20:44:14 +0100
Message-ID: <20261208204414.cb0bf59d305025f2@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
 FUJITA Tomonori <fujita.tomonori@gmail.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Lyude Paul <lyude@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>,
 Anna-Maria Behnsen <anna-maria@linutronix.de>,
 John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>,
 rust-for-linux@vger.kernel.org
Subject: [GIT PULL] Rust timekeeping for v7.5-rc1

Hi Miguel,

Please pull these changes for Rust timekeeping for v7.5-rc1.

Note that this pull request carries one patch for the C hrtimer core,
"hrtimer: Add hrtimer_forward_safe_from_callback()". Thomas reviewed it
and said it can go through the rust tree [1].

[1] https://lore.kernel.org/r/871p8tvhf4.ffs@fw13

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/rust-for-linux/linux.git tags/rust-timekeeping-for-v7.5-rc1

for you to fetch changes up to 8ecc26b396a2b587088e8ffd4d4b77d878f1eb33:

  rust: hrtimer: add active() method to query timer state (2026-11-30 17:08:48 +0100)

----------------------------------------------------------------
Rust timekeeping changes for v7.5-rc1

 - Make 'Instant' generic over the time unit and add 'Sec' as a unit, so
   that 'Instant<C, Sec>' reads a clock in seconds.

 - Make 'Delta' division and remainder panic consistently on 32-bit and
   64-bit when the divisor is zero or the operation overflows, document
   the panic conditions and add '#[track_caller]' so that the panic
   message points at the caller.

 - Add 'hrtimer_forward_safe_from_callback()' to the C hrtimer core and
   use it for 'HrTimerCallbackContext::forward()' to close a race with
   a concurrent start of the timer.

 - Remove 'HrTimer::expires()', which read the expiry without holding
   the base lock and had no users.

 - Add 'HrTimer::active()' to query whether a timer is started or
   running.

 - Add examples and KUnit tests for the 'Delta' conversion methods.

 - Replace leftover "clock source" wording in the documentation with
   "clock".

----------------------------------------------------------------
Andreas Hindborg (1):
      rust: hrtimer: add active() method to query timer state

FUJITA Tomonori (9):
      rust: time: make Instant generic over the time unit
      rust: time: add Instant in seconds
      rust: time: remove leftover "clock source" wording from doc comments
      hrtimer: Add hrtimer_forward_safe_from_callback()
      rust: hrtimer: Use hrtimer_forward_safe_from_callback()
      rust: hrtimer: Remove HrTimer::expires()
      rust: time: add examples to Delta methods
      rust: time: add KUnit tests for Delta boundaries
      rust: time: add #[track_caller] to Delta division and remainder

chenhan (2):
      rust: time: rename the rem_nanos() divisor
      rust: time: make Delta division and remainder fail consistently

 include/linux/hrtimer.h     |   4 +
 kernel/time/hrtimer.c       |  30 ++++
 rust/helpers/time.c         |  10 ++
 rust/kernel/time.rs         | 333 +++++++++++++++++++++++++++++++++++++-------
 rust/kernel/time/hrtimer.rs | 108 ++++++++++----
 5 files changed, 409 insertions(+), 76 deletions(-)


Best regards,
Andreas Hindborg

