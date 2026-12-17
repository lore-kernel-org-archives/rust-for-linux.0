Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493952;
	b=UR5D/TLewMEF+d6yddgg6S91WBqjfuae6O8r9UMRlNz5Tos2aaVz/NoUTNp2OZL0xeBe
	 nDtRz867Rl4YPBbG0NdTb53vbUuZemjmLZqh269LN5ErUoAemS1NOm2IGs3ClsRtHJ+ot
	 FhSL9/NOEz0x5JfO5nbEl0aEGM9O0cMK0qlwDEPMuuk7mvQF/C2BXmLQbq3lid0pskWSA
	 O5WfG9t1bfoe/7mKDJqxcHUYW8vyM6vMWtWEq+aBdbA4hfumb7MtVFznJ9hfUumb99PNO
	 lUesyJFDzZSvLPazOEpezR6BTyUA1adp9X0lNVWo5dI8SMKi9KTwpBUSJBEOznrr5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
	b=XZxvBmvjK1Kigago+kJu5zgkIJGZJ6GY8b6/zLxZzCPlu1JibU9NFtLZcYqzn2CfWUDZ
	 uCiwRhAySqcgvRNQiOtYMyrh39Ct7+FhK+Hq+Bc/tBjgwZ1/kRHVMkV3XRN8PP+6dk/Jw
	 s6m/yO8YE9vuoVgL92B7x1Bjy0q+/QHAohPohRcyDKCznjICsCslsdONpcvD0GmDfjlWn
	 PGxxQk1qwa/Y6+uddDY/gzWuT4YL7JP6+92uOC7CgpzVarFFTDe9k/iEV4c0ZeL0ApoGe
	 uz+OoQ7yyNnSi/VTlKepxGWo8wTg9UsoBc8nwGED+Qtuxcr6NFq7D5Pj0Od5ohBCBTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdWrs2re;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C7D606A32C
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C7D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdWrs2re
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e07f81c279so398808b3a.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493952; x=1798098752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
        b=jdWrs2re6bBkg3yddYacIHEtI/+yN1UkmFTjlSa+2sl42Ry8fI5TUrUP7q2NB2aaVo
         Pn1vhTo90nRVLOEK6QHqhElGTeof5lyDrrtlGHmyIlhdxs+iF6Txn9UggT5chr5ynv3l
         GewS9B97Mpwxqu8N22sX7ZUvRkjVX5cNvfsj0ZJZSTXEBajQ4FsIgmnwIulrfu8xFcUv
         g8z0wtRPEGOZRY0ZSjhQuuz3QDblBeTPhYCI2+B61Z1RSIFD78ZoHRsli1R/0Mxn9XNu
         66tRBZ7exBlWBqGrTe2+1ltj2CtO2uDe4h+lDahSyQhmt+d8Xc1ZgseikDXB1dr3jelp
         TKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493952; x=1798098752;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
        b=1pY82tVbcVAyeo0Srrf5CTcWvjXFHD+1TWPL4y4SaVR+fm+gq33S3xCtKTGePStWuc
         Y2+ioYmqUZG6rBt3oy0BJGPVrf+nQ/tLMBIGDD6x+SK61JUdAdCUX2Cj9gv90x3AXhzJ
         3v5QDsETi9wHlErwKEY7C7ATr9MB9wz8S2C+3M4kh3+q9bv/0YQL47Gf6RXdjqPyZsfS
         PifPIKf0x0ygFC+dTqglsHN6VYHhS3XmIoVl7wi6+kJS4epy4yLQdwV1S+rIHc9ENeQc
         zXwa00Apgh2AZ+l4CAWbyIFvo8ZyAnZkXEL07/m08x8ZWIDUp6chXwgIhpfYyENz0DUs
         0FJg==
X-Forwarded-Encrypted: i=1; AL+hErH3UA7fOijPGqiHcdzVDqR0XV0+HdEAg+hJGeuumcP27n7pIbzrDdxbsdDQg+bsIi3IwTAb/Bq8xrZbkbdlHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTAaHeinjXM6ReOImNGHTqCViV4SSbK5a5HZvPvFFt5aAKOcNg
	gpiYGyB7/K6TqGppi7n9Qa4y76jHR9wkkKNXiY3RQfKHHe8kZ9DS5+r3
X-Gm-Gg: AZFdTZc0gnwIrORZdFnmdfv+GYA6oq6TFg1h9oO6agfcPwfHlRV/GdxdX9vMtl2xs4Q
	HhZjkoIS4VjUZCeu04NxtpyU/x9kLE1eHoaxs0tqRDXL295C9ZwC48GZ6HvIOxssTxdHnmKAmwg
	NNUU4ImXlS01Uk4E2AXZnWNn41vyc3TrN3POvcAtOB8cN4SRGFGjNb+xvWohiCbAVPFqS2Tk0nV
	wdE4jYd4936tS7oDBSsAhaUIxe6VdV5YSLHoBPwNNq4NZfFigLbAvm8eljClDECrV+BeM+30731
	auew6slePnuvxbKs2jBfMk4TAcL+8XZ7jo+pXa1DqgbaG7LIcYq/nGl3FOLpPDHvevtWQdmCcMa
	2wLyITFyr85C74KJSRgJuAKwrDZE4bqh649jfB/wNbGRcIti+p3Rq9gdGgZNEzWJs6f+DAfF/B+
	nCpvGnwODuyPsS21YFvcPpEfYHsZ18sQd21uUrElOILwfMYQrtZsSMjbSiEMlyEk0tU1iDRFFGj
	DqrwEM4SyqumR/CxM9qPYs2XCWz0ibt52IiomI0GtzR4ObX3JAJZQfGAoRIaHrYomVVd97XySrq
	kAo7fDG63gcEe8nVEEazfKhMIEUwW5Mo0AX8RkmxN/w+F2yeOs5Xn7SFg/+hZSHt+RKhoiykbr1
	vDQqYPqxJfatfJ5ZbKoQTjGPlbfeeSsFMSih+OMWKr+/kNQw=
X-Received: by 2002:a05:6a00:1798:b0:8ef:5962:8c4d with SMTP id d2e1a72fcca58-8f211bdfb0amr774231b3a.38.1797493951733;
        Wed, 16 Dec 2026 23:52:31 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:31 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/tyr: synchronize firmware sections for device after loading
Date: Thu, 17 Dec 2026 15:51:29 +0800
Message-ID: <20261217-batch4-work-v1-3-03b589fbc5e2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Firmware BOs are DMA-mapped when they are inserted into the MCU VM, before
the section bytes are written through the CPU mapping. Return ownership
to the CPU before those writes and synchronize the completed section for
the device before the MCU can fetch it.

Use the same DMA_BIDIRECTIONAL direction as the shmem mapping, and obtain
the scatterlist through sg_table() to validate the mapping device. The
firmware BO is private and the MCU has not been started during this
ownership transfer.

Fixes: 44e7e7f7cffb ("drm/tyr: add Microcontroller Unit (MCU) booting")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires the DMA ownership synchronization API added
by patch 2 of this series.

 drivers/gpu/drm/tyr/fw.rs | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..59d94c70522d 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -19,6 +19,7 @@
         Bound,
         Device, //
     },
+    dma::DataDirection,
     drm::{
         gem::BaseObject, //
     },
@@ -166,7 +167,7 @@ fn drop(&mut self) {
 }
 
 impl<'drm> Firmware<'drm> {
-    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
+    fn init_section_mem(dev: &Device<Bound>, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
         if data.is_empty() {
             return Ok(());
         }
@@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) ->
             return Err(EINVAL);
         }
 
+        let sgt = mem.bo().sg_table(dev)?;
+
+        // SAFETY: This is a newly allocated, native shmem BO. `sg_table()` checks that
+        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping live. The MCU has
+        // not been started, and no other CPU user has access to this firmware BO.
+        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) };
+
         for (i, &byte) in data.iter().enumerate() {
             vmap.try_write8(byte, i)?;
         }
 
+        // SAFETY: The mapping, device and direction are unchanged. All CPU writes
+        // above have finished, and the MCU is only started after all sections have
+        // been loaded. The CPU does not access this BO again before it is unmapped.
+        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional) };
+
         Ok(())
     }
 

-- 
2.43.0

