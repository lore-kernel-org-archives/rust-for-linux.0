Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177308;
	b=vwqKeEoyp8dTWXMgu7klNxjd8F7Zvyk1s41mlMtzNcxOGU85UWFfNilJt8N+WgtGq439
	 YzXwCevJN63G2s3gD7XgLjbIBLfaPqAlpAqXUcFLIJ2L3AJnVUS3XvjfihJgQMgj+9DyF
	 bjHN2iLGSRDIPGYVzHgzBfzZdLDbs8AP73Z+XYeNKRfX3zvMEUwbRkzEEb16EsuwaEPnD
	 g73hLo0DYNcTNrnKAB7eZictSETldAaZN9QPrRv7oliL3vMjN4vVvywh5IzUn5m+0t1CD
	 ZyKCO4iZAYWlROlhx7HGlDydBlvFzbdJ+VjjJQZ1QAG7NwP1i4ioZlZ8GtI456o4yEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5gqmuprZiefDXKyd0h40NKa8QXWKDEB6kvOS1WqCosE=;
	b=i6zx5N5ISs8h5dsBhYeVchDVZGYSjtIcE24qpBhUcUbBNNTlgqywt4781S10T63nFY6O
	 bTH93AGZ97cOe4Jfv5h9D5k+RS27VyxA/cyolNMawynZc356NIIgFMdJ3Sptu93QhRTFM
	 4wyd0G6WrWlTzEIyUZw696L1ipwHfdO0pvj+1HoGTI0N4ftR+Lx08FfcoIP6TK2f/Gs1x
	 tXrR8Eb0a4cptTppiW1e9J87NoTk7eaj936DoK3kZiGY6jXaZLPPznLoxqVIhip6VOfui
	 3s5BB9D/MtzEzR7Iw1vLI1Aer63yTNxpQJg0hbZtCJaYfZA4qm1VnVvuAoga0Mt8m6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJUhA97I;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D987606A31D
	for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 15:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D987606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJUhA97I
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1301310f8f.3
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 07:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177306; x=1797782106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gqmuprZiefDXKyd0h40NKa8QXWKDEB6kvOS1WqCosE=;
        b=rJUhA97I573XGZxXIrhmzt6dk4mar5gbfr8jWopMCQ6Q/Kemjk3o42eKhHJAHNeWtc
         US8SOscpw1NinKxmPYJ26zxu4iX9D7kpK3Q9TjEm+rnNbYrbFJB/AYjUeW+BnytCQd49
         coYRX8fL8J9pUT8QDHj2ICYkBWS6QEytdkpe2y5tCxvWvc0sVTq5Fh593kLAbtoNUyir
         UsR3bEqIRAANPr6h/2vvRC8E/gpBzOcil5vdAQazCMphv3a4zGfg8/lMtUmw6rVTSq9P
         +rbmTXHILuCX6XvVVj6XFoRIkN3TliFvM9mWxbf1Lk1+7ixnUDH1Hx4tPuarKA+e+pDj
         7q8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177306; x=1797782106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gqmuprZiefDXKyd0h40NKa8QXWKDEB6kvOS1WqCosE=;
        b=TI6xLGzW8QNOuV1OhXjdzK5w6ocg5w0wNK32XLOcXnxhkbb8oqKHzoc5LeYCrLoXcq
         P73wj7gKKvaVoZ+Pf932wdhF2M8k5TalOWYt0gnx2kw1PYBCbM94qODkR7z8M6RZjlv+
         VijFrmEqiH0MRM9tHU3Bam/JyKkEPY5y69HBXP+fDJIlVyDHDCeSFQqWafZSbsPllpb4
         AnQRJkjCK0GzX+MbKaN57t2RVmKTpJJpsQBPJKkd23KK883Lvwf2moVMYsepbJTAUuF0
         mhmDVg1Fg5Yew7s9VNZMWHvi5CF2zh5cl1HHGRgfreDW3n/nATOny9gY4SgtT92lt/gO
         3ZIw==
X-Forwarded-Encrypted: i=1; AL+hErEWtYkz/NwrJ0cTN0wAGu/nhctTcO+osOLifo7WYNvzdQDk6gDD5Kl7V23AFjqSLBgC/0V3gil6l6k+N4x9NQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xKWjQKieCwT+d1ge3fwI3wp+Otduag2u54vf/eoeRnbjl9Szo
	pgIcwj1Awo9vznYBSWdTn0xqunlOVOSggAFxmGklzRvHh1j+lSu1qiwT
X-Gm-Gg: AZFdTZfTCF0fNAAfo0wRWQIvlYBAE1m/68CQ8KlRkk1fbI6peFU+At7Djo+go39iZTK
	1vmsFYIJ/QOaqLrpdcmbkpb1jfuprL47IabhFn/L058HCmh8F1MBfZ9uIEdcwPYI13Fq0Mkik8z
	5X8lrVAWIpQEsQgszIF8KzCLSii/gXcZqmOhgXEiB1Gtgc9BUCv0MV54G6/tJNbcnL1l6sTFSRR
	JK+/MW3ZKIjFxQR9jIAjGDtnogFjMR2C4xhhOE8Y+iooTcQ88JYZmSFzyk8P6DTcpKDI0axV9Sa
	iAKu0i/XLT1A4VVuCqSJivlTMP2tf/6K3PKvTJGHLcrzaThx+LHdy8Ctegr7dwoG69tLLIKYrbO
	t6fpHpYgbOsU0sY+HLJf02zTB3tZs4OdMOFzHvtNk4BjiZ6k8W1yHm0Jl4WK/IWg/oaiKsrfusc
	3TM/8dd71a1tsE3ZXhoquJP26hCMeTr2Wt6pVlPnSdKULv+Q8S4ljN9nb8StncgSBNf7qkD2+ua
	xxoXtZ/DpEFGr+t8lMqxw4MZJ6beunIyqZYT4vHKtw4zRr/PzxfAGHCgbiih4HjUU9U9sw0STIg
	+BTISRm3OjLeIf8qbuJDA9tnhmoExTueGQ98GKqpjoYYlyTF6oys8BUC2ZX8oXI9OPM=
X-Received: by 2002:a05:600d:4121:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bc34d4c0f0mr76219685e9.18.1797177305633;
        Sun, 13 Dec 2026 07:55:05 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm190374245e9.0.2026.12.13.07.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:55:05 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: cpu: use unsafe_precondition_assert!() in CpuId
Date: Sun, 13 Dec 2026 18:55:01 +0300
Message-ID: <20261213155501.1014-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

CpuId::from_i32_unchecked() and CpuId::from_u32_unchecked() currently use
plain debug_assert!() calls to validate their caller safety preconditions.

Switch these checks to unsafe_precondition_assert!() so debug builds
(`CONFIG_RUST_DEBUG_ASSERTIONS`) report precondition violations
consistently across the kernel crate.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1232
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (21227ca9c49b) with LLVM 23.1.7, rustc 1.100.1,
bindgen 0.73.2, and CONFIG_RUST_DEBUG_ASSERTIONS=y: rustfmt --check,
CLIPPY=1 build of rust/kernel.o, and rust/doctests_kernel_generated.o
all pass with zero warnings.

 rust/kernel/cpu.rs | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/rust/kernel/cpu.rs b/rust/kernel/cpu.rs
index cb6c0338e..83f2ed445 100644
--- a/rust/kernel/cpu.rs
+++ b/rust/kernel/cpu.rs
@@ -4,7 +4,13 @@
 //!
 //! C header: [`include/linux/cpu.h`](srctree/include/linux/cpu.h)
 
-use crate::{bindings, device::Device, error::Result, prelude::ENODEV};
+use crate::{
+    bindings,
+    device::Device,
+    error::Result,
+    prelude::ENODEV,
+    unsafe_precondition_assert, //
+};
 
 /// Returns the maximum number of possible CPUs in the current system configuration.
 #[inline]
@@ -54,8 +60,8 @@ impl CpuId {
     /// The caller must ensure that `id` is a valid CPU ID (i.e., `0 <= id < nr_cpu_ids()`).
     #[inline]
     pub unsafe fn from_i32_unchecked(id: i32) -> Self {
-        debug_assert!(id >= 0);
-        debug_assert!((id as u32) < nr_cpu_ids());
+        unsafe_precondition_assert!(id >= 0);
+        unsafe_precondition_assert!((id as u32) < nr_cpu_ids());
 
         // INVARIANT: The function safety guarantees `id` is a valid CPU id.
         Self(id as u32)
@@ -78,10 +84,10 @@ pub fn from_i32(id: i32) -> Option<Self> {
     /// The caller must ensure that `id` is a valid CPU ID (i.e., `0 <= id < nr_cpu_ids()`).
     #[inline]
     pub unsafe fn from_u32_unchecked(id: u32) -> Self {
-        debug_assert!(id < nr_cpu_ids());
+        unsafe_precondition_assert!(id < nr_cpu_ids());
 
         // Ensure the `id` fits in an [`i32`] as it's also representable that way.
-        debug_assert!(id <= i32::MAX as u32);
+        unsafe_precondition_assert!(id <= i32::MAX as u32);
 
         // INVARIANT: The function safety guarantees `id` is a valid CPU id.
         Self(id)
-- 
2.53.0.windows.1

