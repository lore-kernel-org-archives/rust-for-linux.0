Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026462;
	b=uDDhtFM9iMneWNQBFUWCOVpVB65/D8GuMVNQZddBIPxw/h4JFccH3fsqHhYz2K3GzHN7
	 dNz8FpsrgkJrNvsQuhYcSsGJxcE+TUVJw0ZLzJOzfFKr57EO7NWTBkc4ZUgzZTlxIHvIX
	 Dl1+3oDhkqOWnyRp7y2NY7y6X233BcRurCzLIogQlPigcBbrXAxxH1lnuhCxZQsLX6o2J
	 1NqHwPlVKp5uP8ST2pNVzPiuYpI1WNA6p2yO8jWYmkpAVjF3Sr3d1oflt6YKQ+6xxiiBu
	 v69V63UeKwNlFL5t0IBB2qGY3x09Hgq2VpJWHsyippuCUlpqXZDfsu8MhMoFWqk+YHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=84PQhD6EIBO6Ap7UihycCYpmr5MEaG4XidWBIZXO4GM=;
	b=EeRfllALXusTNf9wrrjC7AUPTiXyZ2/H7+api1uc+MeBg3mcHpm+z9+3ktmgbInVbBt5
	 GMYvzoxjpCW+5nJorKiOIO1DMzXNUCmqUz5MvUnEPdG1Hue7Z8awlbCG8mCfK2pGi8R3/
	 XgA+SkbdfD4F2f7o56RE14CzRWbojbIEavC+eMj5k/dBmprygjR/vgiuE+xp2zoRPkJos
	 65LBE3VINsEuxJGKK8xiERQTcAqcdf4gjzqIdbLeITk0tJXTbQUcYESWtuhRPCxTBTlFN
	 v7JKQum3LtiD+AaeZ4hgArFH4UOr18kIGqxM+YqOgbVMFRgjcmJNtsqdlP3EMEj/H9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp2LPrt1;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B5F606A320
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B5F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp2LPrt1
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495d543b91so617329785a.0
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 00:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026461; x=1796631261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84PQhD6EIBO6Ap7UihycCYpmr5MEaG4XidWBIZXO4GM=;
        b=Qp2LPrt1FIQojSvZ6BxY4r3SGxtyWiZC3CctJJDA43/Epjm/cssQIm6FnUvBt84MmN
         5WxjY1mBNmfhxT/zcfg/cdoNPA2E9k4Rjw6y2DwUy++B0QEugZXgJc40VScH9jHJ1Fbj
         vch4FSL8O2QeUYwI8LiDa/aoxlXjKzgwQNMefHEnZTtBlMHbWat3BXnAUk3+jaxij8Y4
         FuBJ3f45uqC1KixoSO0+XSdhbf+Z5C12syPBDOezPYHVVcwFM4zQQOSSb86VuF3WiFnx
         df/zxxdr/kQKzruuwRRWRVh6q/96BKEnBUj106E2mjJTsqenlXl4o0ziI3NaOiITKIhn
         Hipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026461; x=1796631261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=84PQhD6EIBO6Ap7UihycCYpmr5MEaG4XidWBIZXO4GM=;
        b=dWHIchomryhpX5EUdUoaB82Fr8fE7rtqtzUUj/t619RvQCV4rYtyUjWps6rlcfE5xt
         YJiZwWh4pZU8iLmPTt0/JQjXQcy1wG/Vo72s6px2ztDDNb/V7SMavisSkSJnZFCz0MAI
         Xty8TyLGyXY9uSk7drUJqumwvxmfGwn3K1X1YNApOtILPqvbNTodKaKu0OW4tp173h/I
         fYRAhg9XLBMMEvuUOFdu4QP7SWZo/pH/YVbsIfDipPectToqsgIJ2t+Qaz5mE9lEP2Rt
         b10mjXR7N132AgJVdb41q8yGiamZyb/bHexlvLkW2PX/nrIJidzatb0hWNz5VQLBv0Q+
         V0Eg==
X-Gm-Message-State: APuU4Z8mEdd+00SuFVTzEutYLnbQ9JB2hzfa71cMwDtjHlEa/2yncIhN
	xgz5kLyoUKp5LrrCnzi3Nl+vlgxHelImdv0gXEoet1exZhwEcy8fxJ/GSIVBQ0se
X-Gm-Gg: AZFdTZe4cKP9MrdM22az6XBXb8UOZwmEoM7jIEuMieCZFzDIZDu8+GbtbGQKfRRDssG
	FwJGfyedvkgD96PJEbz0VnkiF8nnEzyyeD5E2hlqAThlTKBZth1RyYI7R49UT7acSBGKoBVrXJ0
	KmyBY3Tzys4igPRCImFqNuxypj3xSJP2dMjhvBoVwXDfJjR+bjOlBdnhXu1cgZiAFFN+vO4r6C3
	GeJ0sLDjbkvoG164p/38ttW8hkZ3g5XhedfiqiBVznbnQXtRNsPxR7BNmRYelNGXTS4k8dK1+vH
	25iVuIDfo19h83LfPb/U4YICcvSUELmE1AQw1+OcDJgBAh9wh2EW+q7LM5DIj4jsrIqTrvA7C+J
	rGet1XBW4FhsoWQfweYXk2nVUDNDzpTHc4xIb0SO4t1aaEsW2EfTpWwBCoYqi+VqAtN8ZtvY0Bx
	3gvyjdrZOH9TMNVCmDRpQq2XthgE/uojrCOf+UHPnV72wTzguJRH0myiFNe4+djL50SkBLJlOOt
	NNEifUYbZnt72tY1Ac0KNBAFY9iDkkS+WuLFjCMXyjONS7boNQae03nR+q72QlsXj/B8Ufgo4X6
	gBBgibNi1hCDJatfxkMffplg629w4df/TYZXcm5Kiclrp1L9kGA101+gv+uISo36wgQYmKA0aIp
	Y2q8IJOJuF5Roo/sWKLfP3OXeiA17U0H9V0SzAWw8zlPyeQ==
X-Received: by 2002:a05:620a:29cd:b0:93a:2611:270f with SMTP id af79cd13be357-949ba9baae6mr5896277785a.13.1796026460871;
        Mon, 30 Nov 2026 00:14:20 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com. [64.98.249.166])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2457456485a.40.2026.11.30.00.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:14:20 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: Boming Kong <michaelkongboming@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev
Subject: [RFC PATCH 1/2] rust: bitfield: added optional overlap argument for bitfield!
Date: Mon, 30 Nov 2026 03:13:57 -0500
Message-ID: <20261130081359.158313-2-michaelkongboming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130081359.158313-1-michaelkongboming@gmail.com>
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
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

Implement bit range overlap check inside bitfield!, set default to
true to stay the same as current implementation

Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
---
 rust/kernel/bitfield.rs | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
index 8d7d781753..9d9852a7fe 100644
--- a/rust/kernel/bitfield.rs
+++ b/rust/kernel/bitfield.rs
@@ -292,12 +292,12 @@
 macro_rules! bitfield {
     // Entry point defining the bitfield struct, its implementations and its field accessors.
     (
-        $(#[$attr:meta])* $vis:vis struct $name:ident($storage:ty) { $($fields:tt)* }
+        $(#[$attr:meta])* $vis:vis struct $name:ident($storage:ty $(, overlap = $overlap:literal)?) { $($fields:tt)* }
     ) => {
         $crate::bitfield!(@core
             $(#[$attr])* $vis $name $storage
         );
-        $crate::bitfield!(@fields $vis $name $storage { $($fields)* });
+        $crate::bitfield!(@fields $vis $name $storage $(, overlap = $overlap)? { $($fields)* });
     };
 
     // All rules below are helpers.
@@ -358,7 +358,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
 
     // Definitions requiring knowledge of individual fields: private and public field accessors,
     // and `Debug` implementation.
-    (@fields $vis:vis $name:ident $storage:ty {
+    (@fields $vis:vis $name:ident $storage:ty $(, overlap = $overlap:literal)? {
         $($(#[doc = $doc:expr])* $hi:literal:$lo:literal $field:ident
             $(?=> $try_into_type:ty)?
             $(=> $into_type:ty)?
@@ -379,6 +379,7 @@ impl $name {
         }
 
         $crate::bitfield!(@debug $name { $($field;)* });
+        $crate::bitfield!(@lohi_chk $name $storage $(, overlap = $overlap)? { $($field;)* });
     };
 
     // Private field accessors working with the exact `Bounded` type for the field.
@@ -554,6 +555,25 @@ fn fmt(&self, f: &mut ::kernel::fmt::Formatter<'_>) -> ::kernel::fmt::Result {
             }
         }
     };
+
+    (@lohi_chk $name:ident $storage:ty { $($field:ident;)* }) => {};
+    (@lohi_chk $name:ident $storage:ty, overlap = $overlap:literal { $($field:ident;)* }) => {
+        ::kernel::macros::paste!(
+        const _: () = {
+            let overlap: bool = $overlap;
+            if !overlap {
+                let masks: &[$storage] = &[$($name::[<$field:upper _MASK>]),*];
+                let mut used: $storage = 0;
+                let mut i = 0;
+                while i < masks.len() {
+                    ::core::assert!(used & masks[i] == 0, "bitfields overlap");
+                    used |= masks[i];
+                    i += 1;
+                }
+            }
+        };
+        );
+    };
 }
 
 #[cfg(CONFIG_RUST_BITFIELD_KUNIT_TEST)]
-- 
2.56.1

