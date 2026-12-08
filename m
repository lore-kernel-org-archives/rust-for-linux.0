Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716371;
	b=d+yhRMqQuR3w4IB1XBKO3QMCrJhLeFF5pJl8nqrZikpZgN8/R8uuvmmYtvMoc2lYv5C+
	 POien3dqczXuI8jfoVQA5ucl1v2mapEariGRQ0z0bCR93tvtSrqrHg1vdQ3ApjVzF23ji
	 mn/ERluJlMYGV1xluwDRkOoC+cB0oEbVmOBeHm8/H0PDxpdCHtT4zBI9ttCGi6QLpezwF
	 DQ6dUPjVmG8CiQMRySOW7/+/1rp44ahZUQgRospaz2+mLetvMNyzP3IsBSWN5k9yGS1xJ
	 FpS+DVlaH5ekJyJ+9pfqVG7sC8mafkrRiU88kUI6rLzmQlbkDzQFhb9LlUwQqBl0w4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mUmedrkDnplD4mRDWF4StwODeYlPRqS9hqXDcpdpF80=;
	b=m7jakk4ZWqWjkwRyZqyzEVvPsayKbprGjYOvqJ/NEgJEotV4OOcG7iC9pjt/tPqu8Ncn
	 tyH9mXLXQvblfUJBfKqb4RFFKZ9D2LSXosNAbDrCHVP6TKjfj82brvWx3PU5dseaCmjS8
	 0v7HKHHRt++reztVLMmah9a8yuNzDZniAb+YfC93sOpjxPy/ypslis5ibhyi1izNXCJts
	 54FUjyoGUjHnxcJEjJ5bjQCO9gQmlqI6q2nIB/BtjhnbeWh8kAj0rwCiRpSZfFu48QvqR
	 nggJqq+x21TBWQDNXToJk0h9Zi94SmDrrxf6xEtlzvnekSTvmUfT888CwkS24Tqm0WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecAKCVS2;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC06606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 07:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecAKCVS2
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1981156a91.3
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 23:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716370; x=1797321170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUmedrkDnplD4mRDWF4StwODeYlPRqS9hqXDcpdpF80=;
        b=ecAKCVS2FPlyU3R3q2inBDfQapguy6B8zeWcrDbGn4WQbohALE2o2BQHGaRwSCQ+Ak
         W83zCmT4jHx3zYC4EttG3nmMxrsJ1A3HRkTmRSe+KaWIrj9Rv78HcJtqZoIvmWqwSkq7
         10aIOc5nAuskY5lfsRh+cu84Akfa/WVXo0CnUz/+srdJdyOz1f1+Bfoz2Pu6f8jGEib4
         AWpUu/Ghk4JIh6o3xoxfj6SWIaIIla9Vr1/UHy8XvcwHY03KlDKo2mWYV3znua6ZTFZR
         7BOQaCoLJgndpXdcxr2QXJo4Vj5gOJKHcJIkLByKWbMuWHCtI7fGyICRFV8uIcRgLDEe
         kwwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716370; x=1797321170;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUmedrkDnplD4mRDWF4StwODeYlPRqS9hqXDcpdpF80=;
        b=EQD2++yPEWCLsKY3dH5NSySfJjOkyxrfwYLQ/2EIp2qYplaQPm5XWVFGS1oFc0LhT7
         ngM9hu9RC8kDgS5dbsNHQiHyUAoBLd/5HZkmZjhZ/wduofCvVeo4sDs7s3yl5MUcfasp
         2oWdpa+Q+BfijpQipMrPHtNd01cjW8Zn+E7aPqYjvafn54VxI2NnxYoPmWPGJsxAsXjn
         Bh9u7466ZWSgdWolkokr2Jf4cX/enFLEBcq+7NGyPUP5bOirativj54cdr/FZuDuU4B1
         1HiD0++CsG+9Bt0MTTOoFlTCXS9UF/7fdiOSFL1HAKJJEznP5z1mcebs2eAhyTPWB/cH
         LOSQ==
X-Forwarded-Encrypted: i=1; AL+hErEtAG8msn52iE9/yq2NEeFqVSDNmaJe+ffSknfwrTp3PzFnOGPvIrfpCRrEh3gNiWcXpRocWSpbLJX2R+rP+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEc1tAakEHpaiyQi7vzy7UlIhO2E331UK5S6sh+awtjLt48aQsK
	HYyrYEO+oLDgmp2k0nj6xdgBZP8r3ZBD2ZVm7Yw6Hh5I7cbjumBFaaTu
X-Gm-Gg: AZFdTZf2dkIVw8jTRP6b8hL+1Kzr38LKj+2FlRm3PJOKD+SjH/Ou6/2DFhuLv9pD8+X
	7QF54l7/8ySg+Xn8LP2iLTn6BQmCoHCkCwmyYPHx0JihlnZlC7fLNPhSR/52HREIb3hEr5m+Q1+
	Ha6QRX1akBcyRdUT4xGofPin+E0eN4s9lWa47YLbaETmkNj0y8/CImpvOsrwl5LbPRE4IjSVtBw
	lYYCLA4A0t9UaoRoJfyUz0GqFhpN4YUEZCeepeDevQy9FxHiEMNkCwiPhaWTpZ+n0Y2MIhsr/pR
	eC5Vbj0u6o4ObQXrV2wohiQ9/AvSGI65FTPf8oov3A9IpgRz7YkxFp63KnOul/4OhFDAv6gT6Hd
	utazZFRQotImK3IceoGyUMC3nx4qHHO21FhfHch7eShh5IKysOq/CFWzR3UaIUG0JiPl4ZbjA4w
	9gvUnJu29l858TmG8/qG1dqVleaiaBrJYrufdVRoV+kFr5I7iuvUZqIFsdBOfMUkIMhu20A6wTr
	CY62QwzGMGEcEIJcejngYkhmaV1sj9YDDpdAiWBXf1xGACnAtL0SDjZwpwYrLHIDZK3LO8TUv0X
	yiDOpO8S47bjJpLqXlfxECwVEVntjakRKHkU9w==
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr10806406a91.27.1796716370052;
        Mon, 07 Dec 2026 23:52:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm2972456a91.11.2026.12.07.23.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:52:49 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	stable@vger.kernel.org,
	Shuoqi Yu <yusq77@gmail.com>
Subject: [PATCH v5 0/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue,  8 Dec 2026 15:52:25 +0800
Message-ID: <20261208075225.10280-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Andreas, Miguel, Tomonori,

This is v5 of the Instant + Delta invariant series.

v4: https://lore.kernel.org/rust-for-linux/20261204083408.229840-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-1-yusq77@gmail.com/

Changes in v5:
- Rewrite Instant±Delta with checked_add/checked_sub and a shared
  from_checked() helper (Tomonori / sashiko on v4 1/2).
- Do not restore Instant::from_ktime() for the tests; build fixtures in
  the KUnit module with an assert that ns is in 0..=KTIME_MAX (Tomonori
  and the 0day dead_code warning on v4 2/2 under CONFIG_KUNIT=m).
- From / Signed-off-by now use my real name Shuoqi Yu (Franklin-Qi was a
  GitHub nickname).

Tested:
- LLVM=1 rust/kernel.o with CONFIG_RUST_OVERFLOW_CHECKS=n and =y.

Shuoqi Yu

Shuoqi Yu (2):
  rust: time: keep Instant invariant when adding/subtracting Delta
  rust: time: add KUnit tests for Instant Delta clamping

 rust/kernel/time.rs | 130 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 106 insertions(+), 24 deletions(-)

-- 
2.55.0

