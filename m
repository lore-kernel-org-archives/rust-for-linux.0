Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955426;
	b=IgSkb27is2gineLVqgX0HfPPi3lJkgbmYYm/3Xe6N3QILwNJA0bAzWuRs6UbrLBsShw6
	 PAobhQ16rNgLbTnOZlP6sX0oT7jF9PzckQJPrkS2hLpQA86AdZXnWAMN8Sg0VkGBhULqM
	 1liVNNBt0oDcwQpDh/EGmso/K7LoKlHh/xIN8c5oSF6PnEzDVHZeZAaU3CI0YpElIhQTk
	 ygSnM0x9E5mDOUxWmIq7zN6KppdQfsrYkIRSUNa3eDlu5MOFdNy+lhIZUgM6vaDDfrUVC
	 QM7cg+WqU4PbVqAx9ySUi5av70w2eNB0EKnVIkuhQLIaXhMm3lL5zTsJSV2no/UELcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
	b=WZ4W2VOVjI0xqRwZQ/bgQ/QlfCDl0deBmeLo3qncjHoXaXcVkPlbHB2yEiSi0UggZAIK
	 a7N7N7tbzCV8JMO60oRg/Dkw/vdxIue/xOlWcvud1T4E4XycFJwv8mM8yCeU//Cwn4Vn0
	 Nfr1M5XT0A5tmetsDtU4QYvgL6oUu1LzqaPcVNnonm0lng3hiDqUp7ION1SZm8X9yCZgc
	 8qMurAFJaq3WQj2+6bBJSH1h6m+YlgvnBwG5YoNSnZuv2/ZxSEnaUn7j3hvhqSTlDmD+C
	 57WU56Z/H4yAXL3Ec/qtaP3RpLsG2f2F+OSCD3qqC/bTfAEO3q7wEwWJ4qKkXN9AvOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkeVuZcM;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E951606A334
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 16:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E951606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkeVuZcM
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5608e3fb864so10133981cf.3
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 08:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955425; x=1798560225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
        b=VkeVuZcMaDQEgBRSqnYcoaUVqArIf8tB8ACmckGpLfjWGbh/WyMYyHrw+fArPQdUIz
         DtTg9eLeADk6tIoa/zoGvtI8X9PsQRNDrZALCLyCAkeWr1aqXOKeNUP7ucPqmyI5qR7F
         WFDLsGea5fn6ZhB6rWJu0GVSWiEqPbEp3f3SzzhqjzSt6NL3I/fVMVlPxLkweiGbzmrL
         tjX1hnhXRfojD/ejC2POGiEwrCWAItHlLpsL2Xjc2PV1SFHZhNDBbjCSMn74KPz0V9Ey
         Jdo6dz+obLDbzTEdJgkGcKAknOZfqiHI/OXbS8dbNdQpCFek8ncIIxkmZnK3vtCW/NnF
         2j0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955425; x=1798560225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
        b=CFGoC4C2qM86kwlz+DBo2aNF5TYpupCk5JtolsEUvc+p7hMy4uc5YMPOupY0p5shcs
         Bych+gEYchEeSWYNUMd75ST9l32x4Eb9uB2LJHP9cDt4QwrSZN8FIU1e2C7+hCej+n7g
         p5mVS8sK4CgLYpThinsN2tHZjp/baUMM3/x6whIxFJJcErnpLRZG+IELw0GwJv/OI7kw
         Uty1kBBdLHKAK7Z/LX45QBdkL063VidGPgiidj+vD0YRZKHC6Cq23Kwl4y4mg2dpNkpR
         4ITRM1jwH0LqO+UuE259czH418oG9mdSgItG5aVKYw7atX80mjIBy5JpUOzSBnMnDb6n
         lwMQ==
X-Gm-Message-State: AB4q+uFVhB2xZDV48i5tCl+s96Gj5Vjx9U6Dxg8lHAoysBCsiMbnt+TN
	6vs5XWembs6vF2yj+6R7YbMfAKbBBXHDaUlfMUqpHF8TtfIeh/6IhnTS
X-Gm-Gg: AZFdTZeD33C8p+AizNRhJ0h3+/faSwoJVRIEfOVVHK3E1AqaC16IsnVgbzLQ5/j0mKJ
	UjOmBaN/RFEi07I9wfdCQ4HoiL1hGZaTUEfwtGGKmxmvzVM89jRzyJZzU2zsWWZHjCr4qkToyBv
	Ck5cRb5evcvBC4o2k35qDuIwYLeHluycodvCQbkHIb/QjdppRDtJ7NG5WMmsgrKvqlZhfYZu3bZ
	IaRKV/KQZqzubok6M4HtrXRMjxx02Qi//C60DI+DpNI+OyL6bBpwpc+DYOUZsO7R5b2t8X6FKKH
	bJmBO7XTlNWqZHLvF5OdmNvr7UEdAP02+YGu/bWmB9Z76RKckxJmRoL95Z2d7IMtNIgtzVdkATo
	vYKleVKFFjTXqAdMQ/jj3JdlAB0qNU9LN/+mcE5HKF/lBLWWI1fkiGWa71PFpQIiMFOAk4/JvxR
	Evk1dgRNkSV9k1EaMxJmXc1gZFrygOgA2xpi9tIJrT72XpujEvHJxQOeSfgasMvrx2wUIh4ENxI
	n/bsz7G8g9RQFUUoXnKHkXcJ9RT5S7qFzqiBPe5jx/vUJR5ee78r1XfH+iIHmk/8mUe6ntiHw3J
	EEeQ9LGvnQNx95Vbwq1ihpbhsMnjg3T4Z3W5JKIJfewB7bpahK9YvQmVA6r9NR3uz+Ieav8=
X-Received: by 2002:a05:622a:560d:b0:560:39fe:bbf9 with SMTP id d75a77b69052e-5608f3c0780mr38375501cf.7.1797955424934;
        Tue, 22 Dec 2026 08:03:44 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm63094291cf.10.2026.12.22.08.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:03:44 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com,
	robin.murphy@arm.com,
	a.hindborg@kernel.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH v2] rust: dma: remove DataDirection::None
Date: Tue, 22 Dec 2026 11:02:54 -0500
Message-ID: <20261222160254.2340035-1-georgeandrout13@gmail.com>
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
direction for DMA mapping or synchronization operations. Passing it
to these operations triggers a BUG_ON().

Remove DataDirection::None to prevent this at compile time. Users
requiring a placeholder can use Option<DataDirection> instead.

Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
Cc: stable@vger.kernel.org
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v2:
- Remove DataDirection::None instead of rejecting it at runtime,
  following feedback from Alexandre Courbot.
- Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
---
 rust/kernel/dma.rs | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3427bc..19d05f667758 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -322,12 +322,6 @@ pub enum DataDirection {
     /// The device will write data into the buffer for the CPU to read.
     /// The cache for the corresponding memory region is invalidated before CPU access.
     FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
-
-    /// The DMA mapping is not for data transfer.
-    ///
-    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
-    /// will not perform any cache coherency operations.
-    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
 }
 
 impl DataDirection {
@@ -361,7 +355,6 @@ fn from(direction: DataDirection) -> Self {
             DataDirection::Bidirectional => Self::DMA_BIDIRECTIONAL,
             DataDirection::ToDevice => Self::DMA_TO_DEVICE,
             DataDirection::FromDevice => Self::DMA_FROM_DEVICE,
-            DataDirection::None => Self::DMA_NONE,
         }
     }
 }
-- 
2.47.3

