Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833881;
	b=wtCSpzwFgeCWkFhrz/GMm5TWaInNy0DczdCIOYNGzd0AjZu1ufsZIUYh47Dje3z0n9Zt
	 Nrb/UI3YgqLe2XftGzh3ExTDZOZO0QPdk4A59zmKlD2vJGWyVTX9A0ntxxoN5hfjhyTGZ
	 ZLYxzHSE4QP4kwZ338nisohL37smHUs6l2sX+rq7QN5/Q+9NBC/Avnt9C18Mp+iY5/XOW
	 RXSKt2o2D3xSjdS+IVCGBVKOzSdb2O5SVIfKdQakFy5KqIXMHUgU07ERrqOCUIx7n3Rot
	 AS9QivHXjY152h9fY2zylP/QtZk54LM5dJ6F/B6WOKT0KPGY1auftpoJJlRCgNBGCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833881;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oISixz3wkJqnoPzZNah+gN0mQQhrO4Gh0uxonv65b5o=;
	b=2tg5WkDFHKSZNMUWyoacRcFGD9Iom1a7nsO9nDEPY/PqN7O41muYqk80WthFJ1mphjaZ
	 2zOXzmv3bdj1es6Ew9k6xh8JPRMOIyLrMTtX/+eTwM2N2pBCAcCmG+gFPxqHP5id8ncK1
	 K2yw6BkTCrsav4d4APjlq3MfbDP+WG2VLg4zzKkZ36n7c9pDolRmUf13EvlpAMJsh318u
	 AOf7C0qDCu8XDQh57RwhPNj1d8+YcJXCGwq8cPQzzjHxxoF9CBjwqaM+i7xY2yXkf0Bgb
	 fhxTiLCNwS9RuS4Qupvd86ArQP9xPjY5igYbpB+p2xVXaG1SZtNMKYFgGf+elGx5ChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTKMQY+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B05606A33A
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 16:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTKMQY+J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1C11F00A1E;
	Wed,  9 Dec 2026 16:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833880;
	bh=oISixz3wkJqnoPzZNah+gN0mQQhrO4Gh0uxonv65b5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YTKMQY+JI1nnYD9ZJJT6CcQQUm3WkFVRdoN5NGdZASwkJU5QZtLhBU+FAwQaD+mEs
	 Hv/Rn/HJWsV2IJtf1SoV8SSGF1XyIJt4SsW5BtUNLPdFWVNcE3REljP0vsfj0iIYbI
	 tPlCjggiQHy5nnBs1CRR/XPhM/6Y2oryB0aEq7eHj4eTlpxKP3T8/cnskSvlhr2ttF
	 LrY7hBkQUhUj5OUGyP22T0qeAcarZF05BJDxSxykqErJ1sRKsc2m5KO67XItUIXjmR
	 K5fPW/t7rZ+CPJVtIQiF94lAj4NOYUFjcXjuydBtvhr6+bYHmb1YaPRbt493A5CxkI
	 BlrMVo9aKctZQ==
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfauth.phl.internal (Postfix) with ESMTP id 7DF66F4006C;
	Wed,  9 Dec 2026 11:31:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Wed, 09 Dec 2026 11:31:19 -0500
X-ME-Sender: <xms:V4IZa_1MprTAVPT_uwHnUrVdyO0P9Qs3Bvw_d-SBn-M3BD9THi41jw>
    <xme:V4IZa1rlxwkwqv9_6HsEk3OZx1_wjIg5DUbeR-WJmjEI0geuMJ9X7kvV5SlH6GIr5
    VyVJMVlPxNzzvKuMTNG2p49F6eze1rsN2dncxVLCsr69ig9qTAXfkXE>
X-ME-Received: <xmr:V4IZa_iNzld6uZk6dsK0n6me8cvffvXhXv5qoD8hN-4gN3O3lPB--ztevVGuvxPXcCq14MZXEjFG-i6eDlSLOKNyUsKbA2nW>
X-ME-Proxy-Cause: dmFkZTGv+9p5TuBGwYgDs4QGHRQVNqwpqnS74UiUpoO9MdkF0mFfl1ODH47RSvIK9gh9+x
    +9BQw8BLvpscATBQvr6gT93tSEgekOtZpoAJ0xNBo7xoiMPj3t7spPakrVr3cufJDgXijK
    ZVmn2McjoBH84EKe44zKTEAESBd5+5A+3wVtQoN67ZGkOLn0PEBppN8T4abp8xNilHJ6lV
    iDcExcfFuUHWjwpIPsvk0OA1aMotWvFdMNgT4So0JT3SSnY3t7pdEou6BKEPOeXPbkx0bF
    x9XkR0e40LL1k0BQ9rDm2Pq/sRwRD3S3jJ6Bkl7x7hgy8OucG6DU/f4K65O34ncR8b5Ji0
    wWBMF1HGO/uwSQB/j3XPJIgUF5VUmiDtOb+Fd4Y2caSMY5HEFSXYetfhmPiH9qvmNop5IQ
    4K/i5TTs+tIawOy08nu4I8AFk4Uv4fIxuXkSuj7lY7ZuytTxDIPkdErNaD+PbJ9Mzrxks/
    GIDku5e+bB4QMhXPI4BjPFxPO/SQHYqfedaqHmRDA8wMJHt1EHu4E6/DdKOa77a2nEsjqU
    Vlodfa+uJKGvR5vyHECMqJ0B20xCMjf4KgcB3q8H0hryjd+aa26N2UCpCFUh5yJe1t4TVo
    gmmE13iGsO+nWImjBOlnm63QsCpa499CE1ptK6SFaLfT+W/Rc92iMZgDizvg
X-ME-Proxy: <xmx:V4IZaxmi0ppbCg_HQ1h8oz1u8ICvz1de5X5lB7MRLu54HfvKh15eaA>
    <xmx:V4IZa4oCr1pX_8BUSHq-xPMaNoRxsd0OlfeycpGh10Om5EkWJ2jK1Q>
    <xmx:V4IZa9JOiru6ZTtMHJmH2FOgs8vEoEKEgaFTVqn1NwleemGh-zDTMg>
    <xmx:V4IZa0BXSFgRmVgnIBU8vOgV3iEewvk928bQcV1yp5My6TBeVw_eYA>
    <xmx:V4IZa_7xllWw9hLsyOyyqpn3JtgV_2phTYiBg9mhvnppS5nRdOjcRQK8>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 11:31:18 -0500 (EST)
From: Boqun Feng <boqun@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: "Ingo Molnar" <mingo@kernel.org>,
	"Will Deacon" <will@kernel.org>,
	"Boqun Feng" <boqun@kernel.org>,
	"Waiman Long" <longman@redhat.com>,
	"Gary Guo" <gary@garyguo.net>,
	"Alice Ryhl" <aliceryhl@google.com>,
	"Lyude Paul" <lyude@redhat.com>,
	"Daniel Almeida" <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	"Miguel Ojeda" <ojeda@kernel.org>,
	"Danilo Krummrich" <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Priya Bala Govindasamy <pgovind2@uci.edu>,
	Dylan Zueck <dzueck@uci.edu>
Subject: [PATCH 3/3] rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync
Date: Wed,  9 Dec 2026 08:30:59 -0800
Message-ID: <20261209163059.79810-4-boqun@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209163059.79810-1-boqun@kernel.org>
References: <20261209163059.79810-1-boqun@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Priya Bala Govindasamy <pgovind2@uci.edu>

The `GlobalLockedBy::as_ref` method allows `&T` to be obtained from
mutliple threads even if `T` is not Sync.

This happens because `GlobalLockedBy<T, B>` is Sync if
`LockedBy<T, B::item>` is Sync. `LockedBy<T, B>` is Sync if `T` is Send.
Since there is no requirement that `T` also implements Sync, it is
possible for multiple threads to simultaneously obtain references to a
`GlobalLockedBy<T, B>` and then acquire `&T` through
`GlobalLockedBy::as_ref`. This can lead to undefined behavior if `T` does
not implement Sync.

Note that a reference to `GlobalGuard<B>` is required as an argument to
`GlobalLockedBy::as_ref`. Therefore, this issue requires that
`GlobalGuard<B>` is `Sync` which happens if `B::item` is `Sync`
(for example, ()).

Fix this by adding a trait bound to `GlobalLockedBy::as_ref` requiring
`T: Sync`.

Fixes: 8eea62ff94f4 ("rust: sync: add global lock support")
Reported-by: Dylan Zueck <dzueck@uci.edu>
Assisted-by: LLM
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Boqun Feng <boqun@kernel.org>
Link: https://patch.msgid.link/b3cd79f567b83712155bec1a32a0e1fe174e9b1a.1791594262.git.pgovind2@uci.edu
---
 rust/kernel/sync/lock/global.rs | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/sync/lock/global.rs b/rust/kernel/sync/lock/global.rs
index ebb10521d8bd..76602d9719da 100644
--- a/rust/kernel/sync/lock/global.rs
+++ b/rust/kernel/sync/lock/global.rs
@@ -161,7 +161,10 @@ impl<T: ?Sized, B: GlobalLockBackend> GlobalLockedBy<T, B> {
     /// Access the value immutably.
     ///
     /// The caller must prove shared access to the lock.
-    pub fn as_ref<'a>(&'a self, _guard: &'a GlobalGuard<B>) -> &'a T {
+    pub fn as_ref<'a>(&'a self, _guard: &'a GlobalGuard<B>) -> &'a T
+    where
+        T: Sync,
+    {
         // SAFETY: The lock is globally unique, so there can only be one guard.
         unsafe { &*self.value.get() }
     }
-- 
2.54.0 (Apple Git-157)

