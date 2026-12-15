Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340228;
	b=nX9kJGcKIngQZJMKIREWKtnTJF2SEftDlrjjGhv6YNfTztulXDbXpwnygC6q7F0I1G2T
	 MKUTWb+BE073lQPMkmUAmYkm0b/utBQVjnF+Whp3bZjNYh8TptqeieiJFakXt+zbgztxy
	 QzsKVo3y6+iWMj2GMikJrmUo8DOP7gFeT8kUiqBD75oS3k0Sq0+SbWr7zK3YGgddKdlgL
	 tfpySsJBFAJPI9rmRdH41teKE4l+ljXztDycrrHBqATbdSKnEs8jPDy8G8nqRSUZHyTkQ
	 Bn8S1Yks/DW7ERh0SwN1+EUH3EDpp0ocH+td2D7zcRa+Cae5jwWnGD8JMlhkArayigg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340228;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Q87R7sCLqWzW8Uao5rt553yw72/zscUoLu5LfkdxpQ=;
	b=tKLjZ9fjtH1siHnANK9VTdPuZCJ9JObHpu0EEmRA/3i0RwJmcHtC7/Nv5iJXArVXzcYh
	 wfPi+lrXjfrfsUwr2zp6k4A55FiCw4wW7QYDItFX8j/DC9xcEqPwJQeaMT2sN/oRV7m5Z
	 eFZtRXxg80nSfoUkeycNjm+ldDN8OOZ5DI3+LJwGskTREgGfvFsKSNHN2Mdl97EDvV+8I
	 jw0SZ++au87kfzXOCbtRXwDY37lqeDR9in+f5WpmMfhtLO2AfcIUNPuZ0aGSAUTl7RKZv
	 j9Ya9h9WGyFg7g6PvYaagS6iguO/euCuHSQbnB5n9hYVbthJ/fZk9aoHU9fPHQnYqWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIpXEUkA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FEB606A31D;
	Tue, 15 Dec 2026 13:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIpXEUkA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797340228;
	b=GuQhKquLTlaAaRj0WxGNrPgZsbveXHsugs+NLtrzJM1EC9PrA2t+M58704jDXwwupw9c
	 nfrag9covjgqsEMY267W+/gLfrDz4aJqL+smPDnEkXOe8tp9Wps6BcdPIBYUP1gQh5FZo
	 Ia0YXWzY8B3ZPM+23zbUuSJT5JOh+9xZFhXT+kvsdvOM89jI+tiBhKi++PBIyuVL2F/As
	 hReNzEwDM7OkKHLUE9QO+8vbvHin0YmRwdi59TQFSGV6cSZLzMJzPOPOh1/KzdWbMSfAT
	 WlhG35HdTw4CJjMiwSLK0cMaYe5LnIMbJi7lqEoEQWW2xEvDnvyTOsWIXl20IcKaKKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340228;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Q87R7sCLqWzW8Uao5rt553yw72/zscUoLu5LfkdxpQ=;
	b=DbZHKiidQc7dgo/bTilheeR2zD/l3Vj1FtMVsHr2byOv8tSsEBX4dCRrEGW65Jcs9nli
	 uNRZWXGA3SZmiR2wXKEPyzbU0F1ZGfvbPktWAFbEwjHGcBayskYNbqU0erVOenvN0WWn2
	 AX2kj4pM3rx86gGWC7Cr+oGmgY82z/ytYWKiQrSfPmggVvPm/1BCkcSHv4wQp31UvZ+zy
	 j9rJdFIBACvbNbxr95Leen9SV2wqXYaYvCtsJADlaueac/+c8zb4CX1RMQ8xmafERo5zi
	 N1XM4QXnk4BUkG8VpKlpFtp0JnlBhSK2xAF4WE7sM644uE5yplRDAy5FJ/JlECPneIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDB101F01564;
	Tue, 15 Dec 2026 13:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340228;
	bh=9Q87R7sCLqWzW8Uao5rt553yw72/zscUoLu5LfkdxpQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HIpXEUkA/NL2edOlG9CwaM/R5ol/eOX3UjgGTvbmrJgOO5XXzfg7mbrcF6CKamXC5
	 W6yK23sy4M5epXj9SPQec9C/drdu+n68uOjeq4+itBLykyWPcm4jnQ+e/IGbWOlGrX
	 NsoZRWBKX74HLwPxoPaAfDLwntuoEnziiqViDoChyJwq74eETWm5n3KDG0yCYFSRgI
	 5v1I0FYynKmOOtcPlGnBHSPAGdv7jYDpuTfOzayz0yUUBm3mKfNZzlqE8mFSVRexH+
	 U3SQjgLJzZnF5obdnhGIiDHJqXMYUKXz66Nq3hZfvxqI5k9Yc2M9/7MG8h9/arChnX
	 D0jbL8cvbqIAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F47954158;
	Tue, 15 Dec 2026 13:10:27 +0000 (UTC)
From: Joseph Zhao via B4 Relay <devnull+zhaozihan542259545.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 05:10:22 -0800
Subject: [PATCH] rust: sync: atomic: Add wrapping arithmetic tests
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
Message-Id: <20261215-rust-atomic-wrapping-tests-v1-1-1639a3850563@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDtgUi3Yq5QuknSiU2gMmWgF8
 e5N7PJ/PL4dhBKTwL3ZIdHKwnMooS4NuMmEkZBfpUG3+qa06jEtktHk+cMOv8nEyGHETJIFh77
 1/krdoG0HBYiJPG8n/nj+Wxb7JperWB/WCKFNJripTqcdaMtwHD9pKC5RmgAAAA==
X-Change-ID: 20261215-rust-atomic-wrapping-tests-950ff3e492b4
To: Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Boqun Feng <boqun@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Gary Guo <gary@garyguo.net>, Alice Ryhl <aliceryhl@google.com>, 
 Lyude Paul <lyude@redhat.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Miguel Ojeda <ojeda@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Joseph Zhao <zhaozihan542259545@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340225; l=2085;
 i=zhaozihan542259545@gmail.com; s=linux-b4; h=from:subject:message-id;
 bh=0smWO0Srw5kCJzrB0ryWPd991sNkAg5QcKGfw+tn8JU=;
 b=eUgN9om282qFUb/46vojyZfdFdO0ETa7ZnQhRxZuurQEegRs+JgP/iVbkJxy91SsmaI4+I+0A
 +Hm4Xf2/NzBClRCxzK6RumqzpuC4aarUzqtW+Jfv/1facFNP01ES8fU
X-Developer-Key: i=zhaozihan542259545@gmail.com; a=ed25519;
 pk=tlGTSIf4t9+d81ly063uxsNr6Dmmf3cpkEiZ3ua2sXU=
X-Endpoint-Received: by B4 Relay for zhaozihan542259545@gmail.com/linux-b4
 with auth_id=1886
X-Original-From: Joseph Zhao <zhaozihan542259545@gmail.com>
Reply-To: zhaozihan542259545@gmail.com
Content-Transfer-Encoding: 7bit

From: Joseph Zhao <zhaozihan542259545@gmail.com>

The existing atomic arithmetic tests do not cover integer wraparound.

Extend atomic_arithmetic_tests() to verify that fetch_add(), fetch_sub()
wrap correctly at the bounds of signed and unsigned integer types. Also
check that fetch_add() and fetch_sub() return the original value.

Tested with the rust_atomics KUnit suite on arm64 under QEMU.

Signed-off-by: Joseph Zhao <zhaozihan542259545@gmail.com>
---
 rust/kernel/sync/atomic/predefine.rs | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/rust/kernel/sync/atomic/predefine.rs b/rust/kernel/sync/atomic/predefine.rs
index 3d63f40791fa..8204e182551f 100644
--- a/rust/kernel/sync/atomic/predefine.rs
+++ b/rust/kernel/sync/atomic/predefine.rs
@@ -168,6 +168,22 @@ macro_rules! for_each_type {
         }
     }
 
+    // Check that add and sub operations wrap around at the type's bounds.
+    macro_rules! check_wrapping {
+        ($integer_type:ty) => {{
+            let x = Atomic::new(<$integer_type>::MAX);
+
+            assert_eq!(<$integer_type>::MAX, x.fetch_add(1, Full));
+            assert_eq!(<$integer_type>::MIN, x.load(Relaxed));
+
+            assert_eq!(<$integer_type>::MIN, x.fetch_sub(1, Full));
+            assert_eq!(<$integer_type>::MAX, x.load(Relaxed));
+
+            x.add(1, Relaxed);
+            assert_eq!(<$integer_type>::MIN, x.load(Relaxed));
+        }};
+    }
+
     #[test]
     fn atomic_basic_tests() {
         for_each_type!(42 in [i8, i16, i32, i64, u32, u64, isize, usize] |v| {
@@ -273,6 +289,13 @@ fn atomic_arithmetic_tests() {
 
             assert_eq!(v + 25, x.load(Relaxed));
         });
+
+        check_wrapping!(i32);
+        check_wrapping!(i64);
+        check_wrapping!(u32);
+        check_wrapping!(u64);
+        check_wrapping!(isize);
+        check_wrapping!(usize);
     }
 
     #[test]

---
base-commit: 21227ca9c49b3755414b4cfc8e492538d1dee0a4
change-id: 20261215-rust-atomic-wrapping-tests-950ff3e492b4

Best regards,
--  
Joseph Zhao <zhaozihan542259545@gmail.com>


