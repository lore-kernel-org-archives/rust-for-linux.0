Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742781;
	b=xTCirCxDgXcWP7S/O1g/6Yru7tgfLGCZhHUAC0m2+OVycBPtqKZOtNLqP4k8dOuYJz2Z
	 pM2d/wrxvZ+RwzS6y0E4x19XrmNZnDcM38vONce+OUilAI6FAg1BYkbnXc31eGmih6E4J
	 e6UxAtVyJQYMKwnbMDU0PgNdn6ghpz6yjILRjqrpHi0odBznJyDXW3ggkD6v4jGyPMMCf
	 kdRWXm//JbN87Z5bVRrzz+vlhId04a9xHKtdX2k08y3kFWlUwWARWVfwPj+Gq+prsO5LT
	 SMlgqzrIp91k0/nr1tk2Ig204ONvOAg4ETZVYL64/vLmutid4m7bT3+lN8KNwJd4NHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YSNGv6ryL8llJtIC8D3mwDwjASYmVDJlgZyo4ielI3w=;
	b=dkIg7twNDauGKnoVKqMsPgPYs5TDRRXe98+CgPz7dZmv7CPW++gpFwV2/ZPiVOytajpt
	 QD9oVu+8ACfDNDoSTGkIbVYetk38QjvuMYQnQn4R7v/9dBasSse5WpEmH/0q5p1e5VcO4
	 QpE/fJkwkDavgE2ZCyVQQ2yB4Ymxcpt+LDsx4H/mqUtXEU3NbTuNtopUJB5De06skyQLJ
	 xateJPFLWNf2ZUzdPmYefjahH4I9hriAnH1saTkDZkS34BFgL9PdUc/69p79jASDyvQRg
	 DcXnFXXlG9iO3v4ci5lqrujZmZ29sYnZWUeqfLYF2GW61r/UuTGegHOan5KU/pfSWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPfWIzjT;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8B8606A31F
	for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 18:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPfWIzjT
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1540b4945so3116982f8f.1
        for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 10:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742780; x=1799347580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSNGv6ryL8llJtIC8D3mwDwjASYmVDJlgZyo4ielI3w=;
        b=vPfWIzjTtmc1RRC4NTvldssnT7Lut2A9nRfjoLZqWnZjVL1CuGPQEDU3MR8zdO2EFL
         sQOQzdfQXBs2ypXtx0HA0eQlJYIyQ0sWx8Zoew3BJ/gWUyQ0sryf/Q3iXi2rlMlRVpEE
         4U/yQrlOyOipkIMiE4jtAXrI31DWKOqgbPi+9GPJL5yV6iFy199699d+tZAb1Hl967CJ
         sL9quJ2rGW/IR69FbkntufYvCyysuzC0txLV/Hkh90DfEWaFxZzttG/84/A5uWcJYjre
         Z0zFlM2XufuBqZesbgLd4AabEJ82eg8EzE2yjEyXPqVl90EmNakca8IoJL+5vH4/0zGP
         9XiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742780; x=1799347580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YSNGv6ryL8llJtIC8D3mwDwjASYmVDJlgZyo4ielI3w=;
        b=wOngIOnk8BCxhV106BsJ0pDjDyCTJ7KriOIyxG2ax9KVYlvtXqnCriuTgYm01lQDMz
         gVJK+63VqhI2wpVPIfJ2vHlfBxYjTAirnmkE7aCfHMajq3X9BICWxM8dsn5BoRCS5wOq
         1R5eDo7dhvKaWytdjUO2T4We9hXjBfa0NBbENn/jClYT5RNJAj0k2XMfKZG/eVEyeyCn
         srvE4UxGUlm+mQBddtyz3Jy6laqwU/My/RNGgFlPospJe3UfFTbOtJ3yaHK8Bmmr8kx6
         jFbE0z37XncsohGpRigSFtpAZnSJQ9+9qkdTyM344EO0Z21oMEoHceJSMfteP7LdotJO
         sThA==
X-Forwarded-Encrypted: i=1; AL+hErGEAnEbN6tlvHeLpBO/0GfNhoUvL7fNYP8DJcwm/BKO3HzZURr3zxUTwFlNwBPjJH+eAxlLJlPyf+eO16um4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvvT3lJR+SHO9K13sIHd/Ct69n16+is7Xe3cCVGZhHBGQ3EMl4
	y50akywUBGk5Sbgxbflp9YrPVvtriB1H4qi/nlcoagebulKAWXOZo5QY
X-Gm-Gg: AZFdTZdAtpGZixE5RNv+Rlfyrao52W8ZRXGZiElJ7+uB3y3l7SXuTi9EGOj+DXhDdi7
	QlvKeoRk0y5kfw4V2IkYCh93idwJPUmpVyvMrG+V4esEgAEbIres4RCT01Q2W87HJ3DyPP3FrGx
	IjihfueeVt03gZblVVHgE+bpCgvu1ja7SVAz4J7jVxmh+yWihfjDan5rBmcXMYUrWKerC6DRJ3v
	EYTfthKfXu4zs4kVIetmK1Sj9kMOLzP797iDhPgbMyxj+6EEu0euFJLlhDbQxM9NI3fNuvKPcoL
	emUzq3BfFP4zfz4suof/iJiY4BIhvtMznpWmIrKqqP2/FxN1IyqlJOTE7qba8caeKy6cO8hxt/b
	n3ihX5IcDmGqyUEGmOBidachAvRI/9u1w9aj9qwnzTz3zjdSuPlr0Zb1NZkL0maASl1+DaxwQuN
	4UiijQM9HSMIqG9tck7lAFByzXyukkNNGNDUn9VIyP2OuIkjpfLjSGY4rxW9lVws1OfWMXb1EX+
	yimcR1Sl1OfPYAjl16DT5v9k0P68CEw7+pwf/f9orl2cPDTIwqf4Qr2Jm1l1+DrWZVHgA9a8oMs
	Hkn0pog37UTupAZvc1g2Msvc6PLCeV+sAPmycbAjUWk3R01+WcPI8mAJz9uGVY6slRTtrLB1+/f
	Duo5ZIQHAV3Qpszeh8DAn7MTWrOLySw+TrTgN4OAEYDOGixMixHEf0IzkPJWu
X-Received: by 2002:a05:6000:4283:b0:4f1:384a:aea5 with SMTP id ffacd0b85a97d-4f1384ab018mr42793164f8f.31.1798742779463;
        Thu, 31 Dec 2026 10:46:19 -0800 (PST)
Received: from piko ([156.203.155.175])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm67922285f8f.54.2026.12.31.10.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:46:17 -0800 (PST)
From: Mostafa Mahmoud <mostafasensei106@gmail.com>
To: Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mostafa Mahmoud <mostafasensei106@gmail.com>
Subject: [PATCH] rust: sync: atomic: define wrapping addition in AtomicAdd safety doc
Date: Thu, 31 Dec 2026 20:46:11 +0200
Message-ID: <20261231184611.45029-1-mostafasensei106@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Replace the TODO comment on AtomicAdd by explicitly defining wrapping
addition as wrapping two's-complement arithmetic within the bit width of
Self::Repr (matching wrapping_add on primitive integer types), while
preserving the requirement that the resulting bit pattern remains valid
for Self.

Signed-off-by: Mostafa Mahmoud <mostafasensei106@gmail.com>
---
 rust/kernel/sync/atomic.rs | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
index 17e60e171..1541fc561 100644
--- a/rust/kernel/sync/atomic.rs
+++ b/rust/kernel/sync/atomic.rs
@@ -127,10 +127,11 @@ pub unsafe trait AtomicType: Sized + Copy {
 ///
 /// # Safety
 ///
-// TODO: Properly defines `wrapping_add` in the following comment.
-/// `wrapping_add` any value of type `Self::Repr::Delta` obtained by [`Self::rhs_into_delta()`] to
-/// any value of type `Self::Repr` obtained through transmuting a value of type `Self` to must
-/// yield a value with a bit pattern also valid for `Self`.
+/// Given a value `v` of type `Self::Repr` obtained by transmuting a valid
+/// value of `Self`, and a value `delta` of type `<Self::Repr as AtomicImpl>::Delta`
+/// obtained by [`Self::rhs_into_delta()`], the wrapping two's-complement
+/// addition of `delta` to `v` (i.e. `v.wrapping_add(delta)` on primitive
+/// integer types) must produce a bit pattern that is also valid for `Self`.
 pub unsafe trait AtomicAdd<Rhs = Self>: AtomicType {
     /// Converts `Rhs` into the `Delta` type of the atomic implementation.
     fn rhs_into_delta(rhs: Rhs) -> <Self::Repr as AtomicImpl>::Delta;
-- 
2.98.0

