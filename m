Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709336;
	b=4/Y/1cuquAbdqrImIaA9DMVHjNxriJg2CWKDgiw7d9sPgE8b4fKUDAmNs2uoOUhQ6I3M
	 d3Pbvj1T2uijq0Muv/vaj4d+TdyWclOxEre0NLfAMwitqTo1XTTqqq59lwFFk4Vc6y126
	 GMXXZKyK56bdXYBcAvBj7c8CKdFln/T+UDpqZZpV4scafMyivhZI6hIPK9SOn6DPyaGN3
	 xcVQg+rdMJfGZL2dygCQ66H+H3cNWsK/YocaXHIShdnpY71AIDZKxjLrNQaCDFFIrmcgi
	 bPeo48bBiEP1a6UJz864G5x7szEG62uuKgvrhX3ZPkrrCrTxFevN2azYXSVq5/yOlRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
	b=PAezF5wD8M1CRwOF0WMe0e4UM95peglDehsZAJJX21D2lk5L1QfssRg/+t7yDeS65Pob
	 jPm6hLbLL/PFKW/6x+WyTbszvJq4nyVj1n6L4ZPK1/PBxLxsbL4KX0kWFGH/zdsCR+iL2
	 zM9aQ95MQEfxiGmZ/YC501tLwSf+/dr1JjkOg+y0xQ0clWdJMoCqri7SvRlCi8t4K0Lhd
	 F5Oupu2Ag1peewnboRtS5zTV1FGvIhq0plUWaZ8NGuxTDJRRFWU8iw00AKRKf/GFtQmlD
	 Bwp/1o3qs9ATAAzXw1Nt/5sgAbZYsX7MeWsWY43m02om1vfS9h8iyjO9Y3HezEtyRhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3uwP7Gv;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EF5606A32F
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 19:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EF5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3uwP7Gv
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94caa6bc4d1so441024285a.1
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 11:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709335; x=1798314135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
        b=g3uwP7GvQGK9VOsxJhYtt5ZAQzeo7ZLIKfSngtEW1B+XGxPRk16eByYhIKChKdNcmC
         SPMPVIjCj1OTnzKc21UEBnDcwWS/kSdSX8hwiXy305WumnR9reYB2jgZSBK6pgOnoPFc
         k7gTcUqqYCjz2uhy+/P5E3SXd3EHSWR+OCB9kYrOMY521N+ENs/mtyPebr9vouFUqwae
         mVRYY2V31I/g9by9p+5h9t81lJfp4vEdeuvG8NRqkBC56DK+5oOeEnkMBToEwKNDVaXF
         la37sMDQgCklxLSY5CAb+7OQt9AkqQ1IL2YBHizVaAxzdcePPVav6YSR60NPipu411KD
         we9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709335; x=1798314135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
        b=KRQN6iNgV870VVEgSCXe8EKFrOM+mGH+F53kZbhX3SG9Bs/wwwFowGYN1axzmUJ19q
         EqlOwD0/Hs81tmyi9GipHmK+WJwqWCtE+uCxI/mXjfG1nCgR2gfSzDPSq6hPphaL+FLf
         16OZoBayNifYxzXeankRHuNAJsjGXD0YvcbxKQHwR84reIcyTr2ZxPi8k7fIm2DTZwkQ
         qDIfB52YaTbGkmfaisuaGPMvjxjDsTdqAKv7xgKQ/egNMMh4mcbstHntpw6d24Rodh4N
         jBSfAZoXyKBKJvBfk4DvIeaK33Kxy0oefHEuvZNnvmXOLi7zGsG01HYhgjbUbP0vlJTF
         8emQ==
X-Gm-Message-State: AB4q+uEDMss+G9NQplNpNuji++UrZ4+Z6Fj1Uqiuw7W9yxAchD+DYD3p
	PXmtA6go35wIBTR8Ln7PE7N6TVzq+9HGekc8eaNIa5gVSEw+QbzDYMnh
X-Gm-Gg: AZFdTZeRFwhHtKL3X2uLhmu+SN4uRbWdBWa9iLZI5uW7Hrg+NNA7Xr0npSDrxEHFW99
	U+TfFKIqtTGdW/QMnRF0o46GcWBlML7WZUQmtReybxB8A4zQQZ88P5B4t78hfhNZvn06sFYvu6U
	4JItDukrAivVwL6LqKfb+MD9N9xHsBLRWoToCxRpssVBZEJ11et5OWljXDRG+OGh46GCVCSYfKo
	p1SHXwvKsOsyXYKfeZfoQ7/MCAMpGziBDdQiUGp0MD4o/UWd76z6GqvcVdR31NJ1IbUPVzcyKUL
	9uRf6JpI9giE5HOW7LL3iA3IvoWfX4/sHHFEkB/tjlUx55EhTBuz8QuxRHZ++5w8MbKCp+grE+K
	51wUbUeK8M1we5RwwFcSFNMGxEnKyf/PY/kSGfZiXHgiR4ZJOKEDoO9tDum20uWVlnT/dcH1F27
	v01qeGV8s7Fkzw8rgI3il4xHP9iFfjJ/qwzufjQ04Mk9QV7TeAmKHt/Y494bxXUn19Ih0ka+z0n
	GcD6yneyUDss8566WN3HCqp4XVZAZfpDvJiA/bcvFQc/JGRB2MNlV65XYzq7scBBz5W0viFBwvg
	4a1D8gYTfekjoMBGr5oNSC0utACTUjllaviib01COajZUGWCMEykR6yXPSugxudWlld5SuGWK8Y
	8ST5ndq9j0cE9zp30
X-Received: by 2002:a05:620a:4546:b0:94c:9c7b:901 with SMTP id af79cd13be357-9520ba1db32mr388826585a.55.1797709334827;
        Sat, 19 Dec 2026 11:42:14 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm6611446d6.28.2026.12.19.11.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:42:13 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lyude Paul <lyude.paul@maintainer.cc>
Subject: [PATCH] rust: scatterlist: reject DataDirection::None
Date: Sat, 19 Dec 2026 14:41:37 -0500
Message-ID: <20261219194138.1281692-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

DMA_NONE is intended for debugging purposes and is not a valid
direction for DMA mapping. Passing DataDirection::None to
SGTable::new() triggers a BUG_ON() in __dma_map_sg_attrs().

Reject DataDirection::None with EINVAL before calling
dma_map_sgtable().

Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
Cc: stable@vger.kernel.org
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/scatterlist.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
index 3a5250f85000..8d670952ebf0 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -204,6 +204,11 @@ unsafe fn new(
         dev: &Device<Bound>,
         dir: dma::DataDirection,
     ) -> Result<Self> {
+        // DMA_NONE is intended for debugging purposes only.
+        if dir == dma::DataDirection::None {
+            return Err(EINVAL);
+        }
+
         // SAFETY:
         // - `dev.as_raw()` is a valid pointer to a `struct device`, which is guaranteed to be
         //   bound to a driver for the duration of this call.
@@ -412,6 +417,10 @@ impl<P> SGTable<Owned<P>>
     /// * `dir`: The [`dma::DataDirection`] of the DMA transfer.
     /// * `flags`: Allocation flags for internal allocations (e.g., [`GFP_KERNEL`]).
     ///
+    /// # Errors
+    ///
+    /// `EINVAL` if `dir` is [`dma::DataDirection::None`].
+    ///
     /// # Examples
     ///
     /// ```
-- 
2.47.3

