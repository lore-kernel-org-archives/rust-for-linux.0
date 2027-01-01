Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825745;
	b=D+kEOeSvMjWYpUxOH5nvyrXDeAG0BOb0eWgPxVASa7NAtEbgSqWhITLzUd+u2DRz03wA
	 m63qInHJjD9YuUjoFVfaBIIBz011NbpCte8025B/ku4uuWNtCXYvsQW+O5ZrRvrgT6Ipb
	 0uiq1gmzNKtjalWclO5LKeG7s/094rI23S+vaZYUbmmZ2WX1WaNA+g5PZbdWJW8PaEaH/
	 YxkoxwW7JwhcNHYvbfgA/C8BxHrJk+affwUkuajGaU9znAEesVNdqqEumW07D+cBB3ps4
	 PZMuURasLRbZG7rTV0aQPvRhSS4FWTiGizFc7PQmVlQx3A+uDABCTG3H/Zmh0aev4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy0JNI24IwEQAvjFglAg2yDi/NTIYzwTtchgV6QEFMk=;
	b=XkJ/0S+T/SoaOENe0XP+Cc++OqCeSWOErnni6NDAFr03hgZGsk555iRxINLz7G3n6Hru
	 KLwKXMHXuCdp8GRYASq+mLQyj6EXsVTMg0glbkFftEzI9We6/JW/Ct7BfOHvMntFQRRIS
	 z9p2oPWQvnFnEkVkle9OJ7M0QTHMFQ0JB/ciE0CWzr34SFst8VbS2OCyi4ngxY2XAg9dd
	 zn6dJvq6Qszc9KPn1K3SzG9I78+0ETv23VFhA3j/5VnZZZzVeXfrPXqlDxgl1gtIAjm21
	 nh+wIQRMFsKneWQA/gdICWudn9eXbN+OTAdxavI6qTiOQYSs5T4GVZ/2kyy+Ohsk0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNTyYNof;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7348606A31F
	for <rust-for-linux@vger.kernel.org>; Fri,  1 Jan 2027 17:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7348606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNTyYNof
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so2416476a91.0
        for <rust-for-linux@vger.kernel.org>; Fri, 01 Jan 2027 09:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825744; x=1799430544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zy0JNI24IwEQAvjFglAg2yDi/NTIYzwTtchgV6QEFMk=;
        b=tNTyYNofKWGoT45LbSpUz77ZtbdCandAjAFKe3fJhsweYKwZsBNuCjeYGImfUxi/g8
         42EuA0fKYuUXI/Pdd+JKMNh4oIO+7dbF8iEohvBSEltaBid/UqDVZSO+kMuaeAF+Vb25
         COt8eFSH3ZWcXyEeGCqob8E8RTJ1sOBFuwrSqWteuMABo4PlJ1Q0KH8gENZPSTyPVqMm
         csbmJQqQ6WYQEafUFvypkqsgBihhAjbkGkj2aiohMXTEPAFCaIet5o4v1vKHSu9Ls+6F
         /Gt+DVJcD23IhBdFm2ecxYfl0A3CLLdUbVUrZN2emHrpzthK911JOr9UH62Fbt1q6lH9
         /7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825744; x=1799430544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zy0JNI24IwEQAvjFglAg2yDi/NTIYzwTtchgV6QEFMk=;
        b=sfOjb8E0o9FTdl1/MOWBRHQ8hChv3rzkPRgHB9qmbD5WRLrzEzUciZVinzjA8IcG/9
         ZIgcQdfvxvcaJcDCcEUsTcXPARpYqTm5/mBqPTTNYrUFDh5oLEdC9MrUMOmCGWu2+0x+
         Do/Xv0nMyxztCbNx+eFZdkVFw/L7JUJeJf2tP6D+LGSz/WuxiP9xTBdqro01f9zG4JLE
         NlIw0xCm29G1GMF078I4MbQCt0t8LfhPHcZh1fv7qbJ+4+2wjT7LVRGn+hVwOeZsYtjc
         J/2v8fny+9b/JVUYjYcnuHUPKRodtEBEAH3sbdxS+L/pI1y6o04OCF0Vdo/DVFZhcFSi
         3+Sg==
X-Forwarded-Encrypted: i=1; AL+hErFOgpl6itgefgYBQLV9izJjzsVJERoeBrECY4liHIco8/tw0zH0mZEX/kM2Ra5pczYewmQMIugh9/tlb3rjtw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHL63PfqFq3VdJ2ibbyhEwTZ7i+UMZVDPNTqoY/9t3NPBJjB6bm
	vg2bWfZ7NiWP4pZJlw2NoXOdjB+HKXqx/FDqGaUWscc3pUySbzg01ECi
X-Gm-Gg: AZFdTZf0TmgGwAwBQ+PzUSuQy7m6l0QJvGMD1aeRUAgBjo3YZYksZr0usM5aqb2zlJt
	ytqIem3zyArpacEzL93XUp3BxnpLu7RMZWtAIvSnbLJw7VIuY/dl9tAvmpi7RU0M33BaKOk15XF
	iUoQGQSV0nx2opFTQzKMZG/TOVHRXYdghP5mZpo2byaH5ovR4MoVHl4nFgTdt52IWbN1oSgePRX
	zkd2I5iVxnx+t1Uv7b/E765pghmceBucFlVCRQqTiBp5yCAjrLOfnk6T4Hjh+K0k8DbOZVD30y5
	EawgIC+HKLYGD+OHq1jN+mpnddUqjcFEPnDAQ9seMZkfstzmJGQlcU28DEYIYVli+CkVeoVwIzx
	2ixogKHx7wIu/WMsfHg3CWj/y3EfgsoQDeZ9wGdxRCw8oWGi4Muu3Iqiv5bxU4C2kwunHTv8/5h
	Y3FPNgJmIayjD2xZq2S8F+SumTI6lqhh49i5cEPjVn18zlfT22QEkITyvkap+/iI7vL2JBWv2dS
	cFKwySySNXOaCWUkHNyNYCmZED7zGQBqpTmMIlgCgyGnRaCGSgeGZ2bAD5vrLJIP7dqMgVvRP8D
	UOWNhpFmies8X1ZRfh8Ly8eUQRus8mIByO78spJpqZdhFCUC2s9TicLtTsvf2IsVXcDlX08JEk4
	FTlT6Mev0beObrQDKYqCA8rw+dCubvn3rDiCVotnU5UY6meqCsxivrXTih53C5bLqnHt0SqGClj
	QFZKNcE7hj
X-Received: by 2002:a17:90b:314d:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3bbbb4424d6mr16139206a91.15.1798825743993;
        Fri, 01 Jan 2027 09:49:03 -0800 (PST)
Received: from localhost.localdomain ([104.28.215.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm32827811a91.4.2027.01.01.09.48.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 09:49:03 -0800 (PST)
From: Kunal Chandoa <kunalchandoa925@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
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
Subject: [PATCH v2] rust: task: mark Task::pid and Task::tgid as inline
Date: Fri,  1 Jan 2027 23:18:54 +0530
Message-ID: <20270101174854.25593-1-kunalchandoa925@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101172920.24617-1-kunalchandoa925@gmail.com>
References: <20270101172920.24617-1-kunalchandoa925@gmail.com>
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

These methods are trivial accessors that read a field of the C
`task_struct` directly in Rust. Without `#[inline]`, such a non-generic
function in the `kernel` crate is emitted out-of-line and called across
the Rust crate boundary from other crates (e.g. driver crates). Mark
them `#[inline]` so the compiler can inline these trivial reads into
their callers.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kunal Chandoa <kunalchandoa925@gmail.com>
---
v2: Correct the commit message only (no code change). v1 said the
    call was across the Rust/C boundary, but these accessors read the
    field directly in Rust; #[inline] avoids an out-of-line call across
    the Rust *crate* boundary. Reported in review.
v1: https://lore.kernel.org/rust-for-linux/20270101172920.24617-1-kunalchandoa925@gmail.com/
 rust/kernel/task.rs | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index a989c3f67..ac42b9bfc 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -228,6 +228,7 @@ pub fn as_ptr(&self) -> *mut bindings::task_struct {
     }
 
     /// Returns the PID of the given task.
+    #[inline]
     pub fn pid(&self) -> Pid {
         // SAFETY: The pid of a task never changes after initialization, so reading this field is
         // not a data race.
@@ -235,6 +236,7 @@ pub fn pid(&self) -> Pid {
     }
 
     /// Returns the TGID (Thread Group ID / Process ID) of the given task.
+    #[inline]
     pub fn tgid(&self) -> Pid {
         // SAFETY: The tgid of a task never changes after initialization, so reading this field is
         // not a data race.
-- 
2.47.3

