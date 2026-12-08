Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739073;
	b=EbjBK1MyIVfpGsnpIwq6OWLxBM8Nz2gfACYDML27+GU2maAmv3XcceEuJWdGMLhe3MMh
	 f1nV37PPwDoPCs4DJCbUexHkT91uKVnt3Wao119lewvThNeYTmamOCASSshSUDcCzuVRb
	 smNmp9BhmLwVCKJlNqIYW0/j+OKGtDFymnp+QvFhRT011EM9J6OLd95Fw1RrkBMVL6y1Q
	 Lm2KXP4Pb47lrVLzDzjuOtQyuf6rrJ/wm9K049S+PQkAb0gKYqMmUZjpr7UoWAGOlPXaE
	 dbhsEB0QAm1ZBJY7UCgrT+8Pg3TynLr2XOeGNs4KlpQheXKdGaphDqGbd76OB172pnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739073;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WyNxLrgR8HTQG2MA86h24rFp/Yh/ld1rByEILXdLX80=;
	b=LuPz5k12Un5tupfyBIU3TzsJEk4GJ4suM6UeR6Py8sdXEQn+ggEnn/DD7LnNHs3LZ41L
	 xb2DxkhLEzF5nzSdI8whbPlK6Ur/wgJyiUtu4JCqMBqL/ctc8fV9YsdvSL0lkzbFx+Z1O
	 dqcHGdUpK0Xoa28hTXVsZnp+VN03iazdvVsfvyxbft421LimtXrJzVpnygd/uepSdbObO
	 +haSAQt9+mIcFu45cNePoSi61WDIuPrjkydSTm7X1K76dBFvfYJoClyM+Aa4tq8/xgTky
	 97Tf5MzYJJ6AXvaV3TRCXMXAthVk1fRw7aq+C3V2JmItYsjniqgeFsoa9fQNHlM4Nsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eB3e15b/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500AA606A682;
	Tue,  8 Dec 2026 14:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eB3e15b/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ED371F0092B;
	Tue,  8 Dec 2026 14:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739072;
	bh=WyNxLrgR8HTQG2MA86h24rFp/Yh/ld1rByEILXdLX80=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eB3e15b/iOFOwINlnxjx1oaYJCyuEBQvMjthstXR6VNSKBAWOhES52Pv1b8iLATsF
	 OZnzpFu91nJUdIuSvjHLK2vv3XrfVqszJncl9trE0+onV1IVIh5nuzZ75cdhjN8STS
	 ERzyt+WUNaeBAjTAgtYox5v8DBDiSgvJAcR7JCqS2Xorh6YSFWDXvfDGrtShbQAyj9
	 jRP7LNR5sH2jKRgfETd/12apOyB9Besen7VK1WDNtjgkXM4IcQGhiU9ie2fV5sqGzv
	 LCrX103PdoLVkcWn3wfSIdb7Ks3GmWzOn894WsPeL/uFLaAov5QAxZXsSuTHfWd8/X
	 5hmbyFCytPfnA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 08 Dec 2026 15:10:57 +0100
Subject: [PATCH v4 2/2] rust: impl_flags: add bitwise operations with the
 underlying type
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
Message-Id: <20261208-impl-flags-additions-v4-2-e4590231cbd4@kernel.org>
References: <20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org>
In-Reply-To: <20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3125; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=oW/11c6+5KPv+jKNr/op6eBA30Lw1S8E5ae5LC7eqg4=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGA/1VGwsEV+7SOdVs0vsfPz4HH6fmxFk99M6P
 11JfZJkYJqJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxgP9QAKCRD6UCkIqsW9
 0PfWEACTxn+WuBxOv6HACa3ElDKTDX8BJYumQ6xr12QoYbWbVC2N7DYNPIZe/EB+ddjdSSBkYrY
 x1BvbVD7BL47yWnKqj/4WEkwrqR4/bETZ9KP6nwfK4NjErdbggqex5u3x82at2TKCinasBkSPKE
 JC1Abri9sKh4Vl0XQosLm54o4qf7Yd93mCP3LMtp9S364MHFQMI/6UJeeJozLAk1cwNsaDEFoaN
 k6aavCt6CTgtcAhBqJHnS+AU1JRvakE5pmCYrxebqmJxH7PSimchQxvxtY59gd4Ia5S/iagyAgB
 a/GxA8lqndeGMH344NkNYH0ozOFyw6s+3YxbYpIxbkngxMBpHMpEhyNHObtb/GWlR9tyy5tjUAm
 /mVerhSxBXnXbDiNcOgL03az5EdAo4y9Q1VA5fe4DxlVSj9/mGl6F5aclaesufqOnHR7ZFpNQjb
 0RBPviawRcmA2QCmrvrihXZO7b40nnewV3lmugXLbWLQuAv2coJMjRv9QcAQQplWquBKmfVgjLY
 i0iOmi1lvQd/kbF45HpMZA8PRcmvzjgDHfTLvlvYsZldw1WXU+AjZf7pEmfndez6e0puUL+I7sA
 WeyFQnQ2ruZsDMQYOmxE8f6Q4xR+LjcsFa9uunaEllv0PDYux0tPVixZs744czNJSpzHehg7pu3
 3JwTyIYjyY0lmHQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add bitwise or operations between the flag value enum and the underlying
type, so a flag value can be combined directly into an integer field of a C
struct.

Rust abstractions that configure a C struct assign to a raw integer field,
often conditionally and from more than one place. The upcoming
`block::mq::gen_disk` conversion declares a `Feature` enum with
`impl_flags!` and folds individual flags into `queue_limits::features`.
With only the `From` implementation from the previous patch, that reads:

    let mut lim: bindings::queue_limits = pin_init::zeroed();

    if self.rotational {
        lim.features = Feature::Rotational.into();
    }

    #[cfg(CONFIG_BLK_DEV_ZONED)]
    if self.zoned {
        lim.features |= u32::from(Feature::Zoned);
    }

    if self.write_cache {
        lim.features |= u32::from(Feature::WriteCache);
    }

With this patch:

    let mut lim: bindings::queue_limits = pin_init::zeroed();

    if self.rotational {
        lim.features = Feature::Rotational.into();
    }

    #[cfg(CONFIG_BLK_DEV_ZONED)]
    if self.zoned {
        lim.features |= Feature::Zoned;
    }

    if self.write_cache {
        lim.features |= Feature::WriteCache;
    }

Note the asymmetry of the first assignment to the rest. The plain
assignment can be written `Feature::Rotational.into()`, but the compound
assignments cannot use `.into()`: `u32` implements both `BitOrAssign<u32>`
and `BitOrAssign<&u32>`, so the target type of `.into()` is ambiguous and
inference fails with E0283. Without these implementations, every compound
assignment has to name the underlying type explicitly.

An `as` cast is one way around that, but we try to avoid casts, and unlike
`u32::from` it would keep compiling silently if the field type were
widened.

The other option is a container temporary: accumulate into a `Features`
value using the operators the macro already generates, then assign
`features.bits()` to the field at the end. This requires a new temporary
per flag field we want to assign and clutters the code.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/impl_flags.rs | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/rust/kernel/impl_flags.rs b/rust/kernel/impl_flags.rs
index 016d9908a760..43bfd165ff14 100644
--- a/rust/kernel/impl_flags.rs
+++ b/rust/kernel/impl_flags.rs
@@ -309,6 +309,22 @@ fn not(self) -> Self::Output {
             }
         }
 
+        impl ::core::ops::BitOr<$flag> for $ty {
+            type Output = Self;
+
+            #[inline]
+            fn bitor(self, rhs: $flag) -> Self::Output {
+                self | <$flag as Into<Self>>::into(rhs)
+            }
+        }
+
+        impl ::core::ops::BitOrAssign<$flag> for $ty {
+            #[inline]
+            fn bitor_assign(&mut self, rhs: $flag) {
+                *self = *self | <$flag as Into<Self>>::into(rhs)
+            }
+        }
+
         impl $flags {
             /// Returns an empty instance where no flags are set.
             #[inline]

-- 
2.54.0


