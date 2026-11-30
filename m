Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036288;
	b=L+fW2BBgAekDTRGN3puTai6rD+MZdqR1iPcNDRUK7pOFk2Ln+jW/YtvLnoWjvbKngeaM
	 9Sld6/ziUqxov6kdrd6axTes9KtziPfyw0+dP0oeFwYJf3vRb+YjMM6TkvSYWpSaEQobK
	 kpUkCY3nFdbXbrrihY5URqMxx3f5k0C5iTIquG5+Vyrkyu2X0fXbyOyi0qfFgKiTaKAJO
	 OtufaJK+xMVYbZNWfKFxqNN0+bxiT9me2yPJoi7SQqxEMJcLpAh1F2cORvhBw4Bkn/Hva
	 DIOGYOKq6k8INeTz4sDYijzBd1nUwox3XR1G4eVKF9k+7p+dQy5X7QhcPAkGdDU402w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036288;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YvZ9FC/LKvkKf1TpVY/QdliFkvUmfGP6Sv/Nyf+O704=;
	b=4XFkDMlYwo4qrrODmR1C9gfkWQryCfPjRKUmPDLbHpOZR1OVX4JE1iiV7Q/+64bLIWz/
	 FG4KRJXPxG3gPmmYk9aaJoOg0W0Km71Lz5kOzYpQwZJRAj+W/i548u8rCrYvnOQQeyl7q
	 mYnQkcKLhBtUAvDMUOhr84p9oNdxGvW4nUe7VOEQUuziSQNJPC6gDSdsppsKajT608/1F
	 LTIz1qJvc6SPNxZtxDENOiSrV8jQ/qOaLYQ9ZdivnyeCzAkdiI5ljWvUjPiyw5kE+K7kf
	 H311KJN/ckz2sQlVVWcPlmpazJScKd/iYWUoBBiIJ2R72jhNIyDOVoGDb8jZbKBbvvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=oLMvGgcX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=xREUmGM3;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDE2606A320
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 10:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDE2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=oLMvGgcX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=xREUmGM3
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5033A7A056A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 05:58:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 30 Nov 2026 05:58:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796036284; x=1796122684; bh=YvZ9FC/LKvkKf1TpVY/Qd
	liFkvUmfGP6Sv/Nyf+O704=; b=oLMvGgcXk5cSvox/b958D2gIO0xS45/Dw0a9r
	IUEY/85kw4oFFfosyaZtA9Zw/kHBwrsZNeNyOPiabOXFSfkAzhoS+NtxButb/0xk
	lBMOFicz8QLe6qhO35O29N2o2cYR15K3is6a0x5oiCL5mYd2uoMyLPYgvJRu0S6e
	OLotlWrVcvExH+n8t4TchbEJRrBl0qCVO3wNyZbyr5sadca4m4aHoDnhPuTaybDA
	mGHcR+NeTDxSs9c5AFiSc1sR2WrmgNU0WhFJX7U/NaB1ngGdOyBGuVmXEnn/2+ba
	o6UyEEKbWMn9X7F2vKCtOuX3z7BEfIdve+73uk8WZLH8NRvSQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796036284; x=1796122684; bh=YvZ9FC/LKvkKf1TpVY/QdliFkvUmfGP6Sv/
	Nyf+O704=; b=xREUmGM3+Rz2Cj7mVznOtWSOnQMj9w3BQliYqTiEKGsyBgkIX95
	+kJwA/Kyf6c9gYfCNHFanEFg59g/N8oJmmLwgKhXzrpK/kzP3s+dE1U55yA3nQaQ
	8Z5L+6bYv9ryxxiodvAa+/v+9mUOtzWUsIf/APUj+38o+AFrNlcK2l23WSjNIlpj
	1GfIkGXacGsvkiAULFcNMLwwM+lqndKmMLIahsDERt+OpNH0V/O9pUkSe065ADbC
	nv2Rkc8rlRrS0s9dpt//enGTxIfYV0yIh6o03fvfBx90EPEmDiXr8iY6IpYadXw+
	dhSRG/dbmv8UMLOMkt1zmFCbV8KqXQgICVA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796036284; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:CRBcr/Fgsul+Gu5hLUEGyqLMiMw2CBMOKft2NnDEoZ6WegQ
	A3A+NxsLTL3vLICkzWZsHwxjrkwUSnEMKOjb28fLh4zSJ1YUXA2JOHzW9sEzYIdj
	1Xi8bLhoob+1q3o/H8pccetELccneR/lPJ2rWuXb73mTZkDG37rv5Q5+D0B2mVz9
	dkU3MATpb5mrVr3zI/d4QCYce5p6D3c8nTzsFRW6Y+f4PDc1/E3Snd/VKF2CQhBp
	bysPHv62ralHTTZ+HU36ECzMdFr5qH6SCpzjrzRnp+w8digSU7xUC40IMwOavoSA
	EcCUOp7iNzksYFIBLhCM9rBvEw4wnraPUqoLHfA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:tEE4VgaESRzgQ4jf27Jchy4moFOF2XjKH8q6tAQdSOM=:13TIyGLbils+eXguSZ6KJMgk1BjZK4EAO0Elhvt92Bw=;
X-ME-Sender: <xms:u1YNa8STvkoV4AhEvDbbHBNNXMfMHJlzNOi17_f9nSX57N6yVK-QRg>
    <xme:u1YNa1pRmhh6UJicZ4M0jZX4K7gB7paMgib_r34qTYGD1AjplZhlrVSdA0QeoKjFD
    9fN0mBbf79nlaBhgTD-FnvTUq2owNmveLMbYidg-Qdv3s3Q14liPtDI>
X-ME-Received: <xmr:u1YNa1Vm1zIAnkWg1GcJndl0qzAk55Z0k8n4ZiJXiUKPbCuCf9cTCmx46WsFmYN3NMB_4RKUznnThyZUMLY>
X-ME-Proxy-Cause: dmFkZTEPklf3ZkYksR6Euv32n+HTzCPQ6W1Ia3q8vEcv5RQtB/ZZG/Gc6np8ZVrfzuWtxz
    JZ2hEqaWmfffuzzAvnpgv+XykPvskgqohEm1yR1eSwDxoCWfPwxj+c6fd+aLslDgL7/itu
    5H2EdrelWFLWhDZwpZCJg+grfHtPmLIgPV9UuIm8IpB+/oVlTkCo96JLUMd98IyzjIfh4x
    f7Hmnp6RVP7yLMBKUmfIE6Yemp8LvA6ix+j1JT9cNdTzNJ/t0xiqpI1e4Sg7jAs6gwJwzu
    HGiEHpi1x3zMHIcfbGsNiE2EMZI4eHrN3T7/llu95XCnfw36ZRmIPDDlyEB08t5GwznOfB
    05Wc4kMypx9chvH1xICp7xoXvbjDy6ZvR6lyG8ImHDgnqjQx+FHd9KtvGFfCCsh6f9iMdb
    hQB4ZTolRk0dzPv9yZzfa0d52mlsxBFDjwALGdAFIuqOi6xJidxXsRypiKNh3IseSdEp7C
    ABd0C0026RVNFm5o4pxXkhEgiFwc+N5CmuGoabocuNcxnXvI5z2eBRscxy6eQmvUDzAdg6
    L3TxwaS19S64O/vxODhYzPT71SWTuWyuGjxV/gB3enIoV24O9K0M9rUqqHSG1uwAw1F6mG
    QdUHDRSx58S3+LfWpewxXSpYm6Ly1weRcPkPKx13SL+U3UHGbq5Z2hKPFACw
X-ME-Proxy: <xmx:u1YNaz_adYug6MqN_i_paU-zWt1Xlv-pYm8VXhTgbJPNKRWPaDjxqg>
    <xmx:u1YNa9Y_wpIx-R20ElH-4cv0ccadbjbiVlG0hgmQgIs6_pt4khZmNw>
    <xmx:u1YNa7cIsy9Ok2cnwGvw8JczTWH-Ww5mTVlJ27cTU2BFEknWKnkrVQ>
    <xmx:u1YNa3pBje3C5yQlwZgp4CwspYougCc2-e2ZL2k-05KQ3VGZvEFepA>
    <xmx:vFYNaxfJkUiFfAOgZ6Qyh11ju7jl3CP16UrFWElHGd6NvOMcu-8KcjyK>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 05:57:58 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: a.hindborg@kernel.org,
	ojeda@kernel.org
Cc: acourbot@nvidia.com,
	aliceryhl@google.com,
	anna-maria@linutronix.de,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	frederic@kernel.org,
	gary@garyguo.net,
	jstultz@google.com,
	lossin@kernel.org,
	lyude@redhat.com,
	sboyd@kernel.org,
	tamird@kernel.org,
	tglx@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v1] rust: time: share the code of as_micros_ceil() and as_millis_ceil()
Date: Mon, 30 Nov 2026 19:57:50 +0900
Message-ID: <20261130105750.465220-1-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

as_micros_ceil() and as_millis_ceil() are the same apart from the
divisor and the C helper used on 32-bit.

Move the rounding up into a private ceil_with() method. It takes a
method that converts a Delta and rounds towards zero: as_millis(), or
a new private as_micros().

No functional change.

Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/time.rs | 79 ++++++++++++++++++++++-----------------------
 1 file changed, 39 insertions(+), 40 deletions(-)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index 0782fdb06bfc..261acd4b6ce1 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -636,6 +636,43 @@ pub const fn as_nanos(self) -> i64 {
         self.value
     }
 
+    /// Return the number of microseconds in the [`Delta`].
+    #[inline]
+    fn as_micros(self) -> i64 {
+        #[cfg(CONFIG_64BIT)]
+        {
+            self.as_nanos() / NSEC_PER_USEC
+        }
+
+        #[cfg(not(CONFIG_64BIT))]
+        // SAFETY: It is always safe to call `ktime_to_us()` with any value.
+        unsafe {
+            bindings::ktime_to_us(self.as_nanos())
+        }
+    }
+
+    /// Convert the [`Delta`] with `div`, rounding towards positive infinity.
+    ///
+    /// `div` must convert to a unit larger than a nanosecond and round towards zero.
+    #[inline]
+    fn ceil_with(self, div: impl FnOnce(Self) -> i64) -> i64 {
+        // Only positive values need to be rounded up: truncating division already
+        // rounds towards zero, i.e. up, for negative values.
+        //
+        // The usual `(nanos + d - 1) / d` is not used because the addition overflows
+        // once `nanos` exceeds `i64::MAX - (d - 1)`; saturating the addition instead
+        // would drop the rounding bias and return a result one unit too small.
+        let n = self.as_nanos();
+
+        let (delta, add) = if n > 0 {
+            (Self::from_nanos(n - 1), 1)
+        } else {
+            (self, 0)
+        };
+
+        div(delta) + add
+    }
+
     /// Return the smallest number of microseconds greater than or equal
     /// to the value in the [`Delta`].
     ///
@@ -652,26 +689,7 @@ pub const fn as_nanos(self) -> i64 {
     /// ```
     #[inline]
     pub fn as_micros_ceil(self) -> i64 {
-        // Only positive values need to be rounded up: truncating division already
-        // rounds towards zero, i.e. up, for negative values.
-        //
-        // The usual `(nanos + d - 1) / d` is not used because the addition overflows
-        // once `nanos` exceeds `i64::MAX - (d - 1)`; saturating the addition instead
-        // would drop the rounding bias and return a result one unit too small.
-        let n = self.as_nanos();
-
-        let (n, add) = if n > 0 { (n - 1, 1) } else { (n, 0) };
-
-        #[cfg(CONFIG_64BIT)]
-        {
-            n / NSEC_PER_USEC + add
-        }
-
-        #[cfg(not(CONFIG_64BIT))]
-        // SAFETY: It is always safe to call `ktime_to_us()` with any value.
-        unsafe {
-            bindings::ktime_to_us(n) + add
-        }
+        self.ceil_with(Self::as_micros)
     }
 
     /// Return the number of milliseconds in the [`Delta`].
@@ -717,26 +735,7 @@ pub fn as_millis(self) -> i64 {
     /// ```
     #[inline]
     pub fn as_millis_ceil(self) -> i64 {
-        // Only positive values need to be rounded up: truncating division already
-        // rounds towards zero, i.e. up, for negative values.
-        //
-        // The usual `(nanos + d - 1) / d` is not used because the addition overflows
-        // once `nanos` exceeds `i64::MAX - (d - 1)`; saturating the addition instead
-        // would drop the rounding bias and return a result one unit too small.
-        let n = self.as_nanos();
-
-        let (n, add) = if n > 0 { (n - 1, 1) } else { (n, 0) };
-
-        #[cfg(CONFIG_64BIT)]
-        {
-            n / NSEC_PER_MSEC + add
-        }
-
-        #[cfg(not(CONFIG_64BIT))]
-        // SAFETY: It is always safe to call `ktime_to_ms()` with any value.
-        unsafe {
-            bindings::ktime_to_ms(n) + add
-        }
+        self.ceil_with(Self::as_millis)
     }
 
     /// Convert this span to a [`Delta<Jiffy>`] suitable for use as a timeout.

base-commit: 6d614de4288dd9738557b5bbc5be90851bf27701
-- 
2.43.0

