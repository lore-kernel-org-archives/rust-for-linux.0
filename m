Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004070;
	b=IYCk6/1l9R0ix/jqc9LhdNPR1YcnzTmf3MQ6N+FMGTmnaaMT65TkGlMzyKXhA2vF7qNX
	 8z8Xmnczx/pCcc9BxfY+TWC/WfFUjRYpvCAEAycWqWqtYn34bG8JLsKr8FWYA/25CD0B3
	 ngKUtq7ofD0rZusmfUWyKIcyHUYVobiPT+wnnW1GyX3iOwu5ja20m8b96IizSncCa6lRy
	 WGpudjabBH0yaPiiD0w49+zyyG+yW6tNe5M3v1aWDULUP7YRrPlvqalVLfLmjP/7Z6v1H
	 Qd4J2v7U7+MSNXIhMCXvegBRkWVdj4BHvXFkc8pPvhZ5jZvtXsA67dGMrM9y/zhbFuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yyw10pI/nHNwSk24hiCrN8fQgj9t0kexxkj37zrVwGs=;
	b=BZR5V0DFsrIlJEBj5fPkPA0PsEQihYQ2DxEAOilbSUZFj5sX6O8g6W1w2M4W6whAwSsn
	 r5FpwRCSm5vbnqnXcx5GxRTyANpdAGsnKRDGOSVD8U3HUi/G3Z83sXJ1T6fq++TpQ7Uj3
	 /uZZZh3pjBQ5aKUlf0WuHbu8kyXZoVRWmof3ZZCH2TU2k8xyCQonO1c9sEhR7BVh+myQg
	 WsSv8SMkkYn8uFUMSMTPLvbpWQUKZ9MXUxuqCXA7YeuYb+bSrGkBT1pUsCiFsy5JVzMRc
	 Q05x8vOl/X091x2Zj3OMzJgXpwSb6zuq6dAuipJDGmXXpJskRp1tu3gJZXnoBgEx9tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l30OsVBA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242B0606A31A;
	Fri, 11 Dec 2026 15:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l30OsVBA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797004070;
	b=PTemmhaj0z4AxNikx5LLyhGc+vKQ9YfvNlKCDPR2W/PXx5iEfuTXpbzzngVexBknEF4c
	 shi8KmEu988Qa08AR49GtoTzkosHoKrEqt75vw3nhEnDA2sVHHsAklILqZZlC4mMEtPBs
	 k74V4Lm4P0cz1hx2Zrxk8/a6aEoGs7NUQqXr0Kv0v46Ha2MzDVI5bnETWejM1lMg7uDVJ
	 TSRQyknYhXcdx0MZhIjFXGAr0C1QqidwuTkqHe2lWa90ghHiLpsklQUeopUuncynCmm5p
	 KohrtfbIpfnKePZ8Y06AO73laV1B9c0HBU8MRbgmHwWsfQIKRrwY+Vkx8LDt+nSAx9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797004070;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yyw10pI/nHNwSk24hiCrN8fQgj9t0kexxkj37zrVwGs=;
	b=uqSRGZTcSRIJxt5LE1CHuUlqW6kKnbNiLLuLnPdE92lUdmY/IeWPNhkBRp7iT/Oi0lro
	 A32d0M9OSVzq7xj6u2damx2AzkM1lsdm8UF1qB69Yng4ROkNyozz46VYL/gHsqv+oGm8v
	 xxhlPHTTybtS8GVfII3pRw7RqkwJ1zRjnbCxZKiMEhWRmXQpovh5EFtjUaAqTujTUBAfO
	 H4gBv5mzhGuA1WBigjXYA/U1vPDOdiUMn7V54QUkobZv06S2F+SXHQE68ER9NTVBdlwqz
	 IqrkhSlQt2i9ejk0MeTfVElCTk6JMnNsL0zfsbiw6/wF691OXXQCUS7aSeJkC3cZ1WQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E2EF1F01562;
	Fri, 11 Dec 2026 15:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004069;
	bh=Yyw10pI/nHNwSk24hiCrN8fQgj9t0kexxkj37zrVwGs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l30OsVBAbQi3cdSuVCoOm/kfW0rpsFjPw0VJpyY4aA8LL01OcHfS637dvr9heQuC6
	 Iu+l7QJBhYmGBVrs+0IU5PZHJj1fOxfaGqA9kEkhHX8mH3Hjw6BSBArY2h+BL4Vf9C
	 1iQV0TPjky5Qc81SWTIpWarl/9l9gOo661iRsly2SL+sn29LQUelJeNmdsIJRmG9Mk
	 vvAWYk1/Nrwh4mijIuHbAe8WcEKQFkRejMZIwhkxIcM3WgmfBR81cbHCRwHwaN72um
	 cLFTILBZdjMaJKKA+kgfHsnGxujjO7ssmjn/pOfvHyIUbrDUG83boXd0Ks29sov3Gf
	 DGzmz/kzk1z5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98CBA4D85F;
	Fri, 11 Dec 2026 15:47:48 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:44:45 +0100
Subject: [PATCH] rust: sync: aref: document SAFETY comments in
 ARef::into_raw doctest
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
Message-Id: <20261211-my-rust-work-v1-1-7e4f5a6a0f6e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGwaHGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3dxK3aLS4hLd8vyibF0zi0Rjs5Rkc6NUE1MloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loAyS6M4HAAAAA=
X-Change-ID: 20261211-my-rust-work-68a36dc72e45
To: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 Alice Ryhl <aliceryhl@google.com>, Lyude Paul <lyude@redhat.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Miguel Ojeda <ojeda@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797004067; l=1710;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=HJ40bGsuh+0Vs7XZbVJVEmFweZOVI8Rd4ATsA3SlX9Y=;
 b=dAoJp4xy8KJ6xIpEEcoc9xvC8t2a7IfvkcCroUa9BPi1gfIu1vLrosObLE1opOQrioW4rmdge
 9uBqaTcdBF8BwN34w15bopwVV7VlNZzhS48XHsVfFjoWtr0BVJJET01
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Replace the placeholder `// SAFETY: TODO.` comments in the
`ARef::into_raw` doctest with explicit safety justifications explaining
the zero-sized type and lifetime invariants of `Empty`.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 rust/kernel/sync/aref.rs | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
index 9983ee085..7637fe721 100644
--- a/rust/kernel/sync/aref.rs
+++ b/rust/kernel/sync/aref.rs
@@ -129,7 +129,8 @@ pub unsafe fn from_raw(ptr: NonNull<T>) -> Self {
     ///
     /// struct Empty {}
     ///
-    /// # // SAFETY: TODO.
+    /// # // SAFETY: `Empty` is a zero-sized type with no destructor, and in this example the
+    /// # // instance outlives all `ARef<Empty>` references to it.
     /// unsafe impl AlwaysRefCounted for Empty {
     ///     fn inc_ref(&self) {}
     ///     unsafe fn dec_ref(_obj: NonNull<Self>) {}
@@ -137,7 +138,9 @@ pub unsafe fn from_raw(ptr: NonNull<T>) -> Self {
     ///
     /// let mut data = Empty {};
     /// let ptr = NonNull::<Empty>::new(&mut data).unwrap();
-    /// # // SAFETY: TODO.
+    /// # // SAFETY: `ptr` points to a valid `Empty` instance (whose refcount operations are
+    /// # // no-ops), and `data` is not accessed directly until ownership is reclaimed via
+    /// # // `into_raw`.
     /// let data_ref: ARef<Empty> = unsafe { ARef::from_raw(ptr) };
     /// let raw_ptr: NonNull<Empty> = ARef::into_raw(data_ref);
     ///

---
base-commit: 47af928073f8a29c20925e6a78beabc5b654724e
change-id: 20261211-my-rust-work-68a36dc72e45

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>


