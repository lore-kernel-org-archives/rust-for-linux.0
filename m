Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218248;
	b=RxpeytpXmjJlndoMu3+0vNJbfoLhKLB0NIKijxGr9KnVS4ivAbfY2IBykElFpNJ72jRK
	 EeHnVcwjCZdZFjR0HznCtEy8Z4xWsoS1NjvRwjkTu8oQBuFmg4qPOvguMpjTcV7FEqcxD
	 J6KRgVsxpGXzvtm2LJzT5vQTTaPWJ5JEN+rKgWA1Mtf+rhLH+aPRYid59x76/ElOGj79b
	 YKdAvXiFlLKYOZ6ssu2mOuk+irJ3kT7OmA+4eGClyFVvSPs7uccyKGCPVjiz5TVG4RClY
	 q9QHdLCPGGk1KoadCGVD0Avuy02vCy4aLW/Y7wjHGnibTbIRHAbYyRnk6QGtU32MMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uRTOPDgRxVD8/I/5UnLSN/sXqGazGw+UZsxaXGFH0kc=;
	b=T52Ead4mIj9v6gaZeyrZBCA6szM9dxTNa+t88e62fnUVuYVbtc0DrOdIoW+/n/Bal0yo
	 t+roYeIXqBtAmH9e/dsBvRyjU1D7DmInzTB+kR8gEdG5ZlGR4k/zsbYX0sOvx0WS2BCaq
	 IT9d5QCCUbu28vuujWSeJ6MEzA1zuPFA2M+qawuNsMNt6QPnYmBIDap6IhGrR5tUfT6oh
	 xmVRmoIKQQPB55GAP9ZHwmRTYhtYIend6c8MOymefC3QwWZHfQlpZMgH3VAYSgSyvPaG9
	 I+5dSSGwB21L4hKRCHDCJ6S2eFw76G/ZhoSoeWCehN1bjxLiN4icPHVmLOSwFijW6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKfpQg8i;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44649606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 17:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44649606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKfpQg8i
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f76bb5e893so27825315ad.2
        for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 09:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218247; x=1798823047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uRTOPDgRxVD8/I/5UnLSN/sXqGazGw+UZsxaXGFH0kc=;
        b=sKfpQg8iabYABppxQfLLz0WxJmIqjFgwx6H27sMXWPzhs6p7O4HyWT+rimD49mV3zx
         qU9DLWDyqRGUEVUOvSmHf8DU1YNQucFPnsAuhTxlnxngq+Pl1rNuNWHZnG80khw/inzo
         NtRfWHWs/Q/9vIByDadYbMq7qfGfrIEqsXnMIOcPcRfFBSJsdLfh+Z7P4MWo+HGNJalk
         TvqSKpU1axbL3gtkjdoRs3rbyECJT2mnPRRomySMgCwsyDRjS9r7Hhyfd6DljHh0QyFB
         k4Dbi82ONmAOzNc5TTsxly+SU9gjRcsLyRnTrt8f8O9rGPzt8/3ilHCNN3HOyPhBLfqA
         TyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218247; x=1798823047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRTOPDgRxVD8/I/5UnLSN/sXqGazGw+UZsxaXGFH0kc=;
        b=WBub6WnqQBQI0rPdROYBs5tXaEY+gdtLjJ4yTeoTI2DUI85Qu8hHWPWwNX/WElGp78
         VoJc2r/59ztmuULDlP8SxsGUYjlH+1PmRlpdf1/VpWpopsKiyFG0TqYVvV+Irq7EwRWG
         uArIvq2lmHziGckZhX2croFdLYoB1N+uv2hv6LomXOqb9DK6/XdVZs+e1m9N1i0WIRnk
         32XAXKAFsHZGG/HJrutRZV5iWj7jxjyI6eDo7PexGJmAtW4r4X19iKyocsn9N8dIZDvR
         0z/tOD8YWLHzkiNRkAQFuL0FQ0jGsZCgG4VWhjgU2ywo3eNPXFgVYYXk2LB52x2xkLUd
         EcZQ==
X-Gm-Message-State: AB4q+uG/ekpseu71rvtKhsyy6RS6GWUba8FFJ+sKnV6z1//3WCj+rpTf
	kyvDGnhu+Q8166oNavLVdeQOQPqtgpveX/gZNAC3Fo4PD/0dZuccuHn4
X-Gm-Gg: AZFdTZes+ytWiy8DUXQBxFNk2l9EJYoN5s3mMaQ3wKcFJJoa+9LlLtL76xzvf/h6nsE
	SBjIYofeceua4sZN+DLMSPz+wLfiOhRBQSHAOpl1O8yTN0QFyC6F/3HLylfiyBHsWRn5z5dSBAK
	VgC0yVs5jJFABQLWtTPI7U2NykUpAQvArIs8QMq10tk7RaGn5cXJ5wjisgVaSs2IgOIp/oWUZXp
	uxMZjCT/IFUt+CkdW212rh6jAptfla9Fl5Eiz2qn5E596xzUJZ50+Bzpv0wM8Q38ej7EAfHrS43
	+jOxbLneJPE3yykHvWPSsZbi7HVYTVAL4RyTQ+bdQAR2A1c9Vh2h8hHxwNW9br7KTmjSvMB2fiV
	bKaz7HBpDyqdjRQ0Y7cLS0eUAa2sBc7mj8fLQ+swebZIrO5crgI5WyYprzxB3/UOBdwQZmA22gh
	lRK0Zj5U4jcbKzjztGgIV0MdfJZfxZXV0d8xpwTEVlLSJz/z6N4vk+joV3H48rjcSFr2rYm7sgS
	yTL5bpwVZoey2Mq0MvAyw/+8yzYM7yuGtlif8gFEUtmLvaNeDpSl4kSxU9ov6McZbPFzDD7QQpb
	+bMyf2HyVQSBj3c73hqo+WOL0eI+xXiNkMBZQp3V/tiQUbNqnc/ow22UbzgUFDfQPtloAGdOL3/
	GyGOW
X-Received: by 2002:a17:903:189:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f772387321mr106804065ad.53.1798218246421;
        Fri, 25 Dec 2026 09:04:06 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm128556565ad.49.2026.12.25.09.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:06 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH 1/2] rust: print: document remaining SAFETY comments
Date: Fri, 25 Dec 2026 22:03:48 +0500
Message-ID: <20261225170349.89285-1-mubashirrindbaloch@gmail.com>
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

Replace the two `// SAFETY: TODO.` markers in the printing
abstractions with the contracts they rely on: `ptr` points to a live
`fmt::Arguments<'_>` passed via `%pA`; `call_printk` relies on its
documented format-string and NUL-termination requirements, and `args`
outlives the synchronous `_printk` call.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/351
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/print.rs | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/print.rs b/rust/kernel/print.rs
index 0d62bee..21485d7 100644
--- a/rust/kernel/print.rs
+++ b/rust/kernel/print.rs
@@ -29,7 +29,7 @@ unsafe extern "C" fn rust_fmt_argument(
     use fmt::Write;
     // SAFETY: The C contract guarantees that `buf` is valid if it's less than `end`.
     let mut w = unsafe { RawFormatter::from_ptrs(buf.cast(), end.cast()) };
-    // SAFETY: TODO.
+    // SAFETY: `ptr` points to a live `fmt::Arguments<'_>` passed via `%pA`.
     let _ = w.write_fmt(unsafe { *ptr.cast::<fmt::Arguments<'_>>() });
     w.pos().cast()
 }
@@ -109,7 +109,8 @@ pub unsafe fn call_printk(
 ) {
     // `_printk` does not seem to fail in any path.
     #[cfg(CONFIG_PRINTK)]
-    // SAFETY: TODO.
+    // SAFETY: Caller upholds the format-string and NUL-termination requirements;
+    // `args` outlives the synchronous `_printk` call.
     unsafe {
         bindings::_printk(
             format_string.as_ptr(),
-- 
2.98.0

