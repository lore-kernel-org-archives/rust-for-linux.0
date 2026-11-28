Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880541;
	b=ssB9Ch1a6P5sfEb7YmQRAHfCVH286WVfTxP1T8TqCZukz1hI50PRqpAxom/8mffCOOTr
	 j6kplNH+0pSYPy2XhF4tlv9+dUZUk5V+B4jbCTtpYn2XVdXNVI4RwpFTOHRZxFlvESHeA
	 t4V/AvdE4ifkQSw/lMHxPbV/Z/G81V/jXa7EiKBkfcfyMEZuTZxyj9O/PTFAwnbtbu5K0
	 ZRJyFOPdIYAuFdMvo7Aa/3RRQyLoCoAaI1fIxH7R+UeV34BYaev1sOzRX/oZALVfevt9c
	 Dz4PPoV6HSPwYFQJcZ9dAkWdUODYdtvVEIAOBoOkzFtxADBmgwOSxc9qNvRJ+e77t1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qOiLnHbNPZ8c6R2ejuuX7TbwV7W2M+4Kvf6PG8Gn4hc=;
	b=ifN7SWhUH74Oqsg/zQBltF/+tmKwsT/51qNmIqZVJK10Y55tOEcTdGWqzfaP9dHxJqLG
	 z27tkahOUHHcbMtxeAmGNkZ9/QTBnWg1lbWucYiD2qfMN5q3Lr9pLZ17SlA2tL/mTOWln
	 Q8Rt/aVFDlUKMhofZNx4bYVqrTTDsOemkz6yi73793a9zUkB+EMV7U31mOF9wKijmXn/j
	 K7mSu1hVGXbmqFd+H6mS6yZJsOM54ZQR8kNXtf8nZxoEyo4TBcuY/rwrglTO7bprM/lWe
	 25JgD8RYJwzvSLZHXXQz9rS7Ucf52c0ePlP1UqV/5LZneqzHRQIQVqyfKw9Ai5h/LMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRy4rF1j;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96779606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 15:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96779606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRy4rF1j
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so2281188eec.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 07:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880540; x=1796485340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOiLnHbNPZ8c6R2ejuuX7TbwV7W2M+4Kvf6PG8Gn4hc=;
        b=hRy4rF1jNY9XU6sOSKdhIF3GppB+2qq2qcLQptVupeAgJv/AZfoOpMRupBLXkQ3xGs
         l0hcAxg4MYSvtcb5UB2ivyhBenQkFDgCqfwBoRNBK2ND9o9Tff8dW6KEtBiBfh6NAIuO
         J1sfVREQ+xhzxPApApQqeuYuYhEma8hTvW/No3+9WdhhTfEQwEJouyjQ8845uoPRZHTb
         /Ts831a1wwIaGjWU7Yi6UJJ/wPVe4WvY+jktP8YPK+0GmTVszf8PrQyTNrgP5QoXraE8
         C8LsM+UfJ6wTFVdnDf9C3LaEioHhSC4UaCrHlCDFlB+teKKr5UpJxWDJthX9AgxkghaX
         T3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880540; x=1796485340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOiLnHbNPZ8c6R2ejuuX7TbwV7W2M+4Kvf6PG8Gn4hc=;
        b=EpBpOhJ/diQX4cYwoTzQu+lYYNZ/ragEfdxTIRROVJ6Kb4VrG2olMiz5n18irXCPm3
         cOS6JGu9g76xkFrQsQ4BAzrbJi77XrbAssYfHdhfkiTB9B5ogTmEvcp17d4kAPhuoysh
         +FSvSLMu7RGGBKzWxK/Koz17tRESXfnkEPWZttQCc/xQDL2pSjjI3DjI50O9c7bBw3Cl
         lHFsoOaDsTJR6iapkpV2LNNm+yJX5TfhVs4mQLUookF6Zw+CSztFkPcMqL7XY/0jl1Gs
         vUMXih9wBgGZURU3zrwHGvVXUYOIcQFgZnr4nyNSbLUMhGYYhvkN0qwLsDEqam7Bh6H/
         fmug==
X-Forwarded-Encrypted: i=1; AL+hErEezQwFTawJkwJKh5RjBv7LPn+zJjhVsZAcnSSAcsuH4d0EK92ocqSrtlku9kMYCrShlLNQQv43YAO4gzeHCQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/d3LCFpQXrFy7YiBYXiGwZ2MHB2FGDbLq2ZHcb1/RPftWiaXZs
	H74Jnimg2M1HtRPMsp339L+cOabGQ5dTU3Rd/sIHIVx79ILoTjGHchU4
X-Gm-Gg: AZFdTZcRT0YGebaV13KX+H5t9Tgr7mZBkQQsktPcMwTWLHeG4CUup52kRHZPCFVp1yv
	MSN3Yd+n9kYDv/zzA5zk4W8VI+yVTH36UezefKQgsP6TS24DS3kSAY782f5zw9W4Dzp5CXBk2Lp
	r288lAdAwIruQZ1sP26elxu5bywBUUNwyjlrmRCSmRBbMh3BavPAXI6mM8p8BaK7+Vc8vuSwntU
	S3eJAk81hmC+11d/UMlueUjZNWCb/jOQuCsT8orTeSAfJQ0OhtN28PE12ltuEMg163+eFrJN48L
	i0uXLt01+b2Z8hKxZiJ+uFKByRkBFWat+Sh9H63mbv+PO9+6xw3wMVN6soDbcNbHBi5oSVwuz9O
	+IEwOSNGFym/5FT50aJDe0je3YUHkgpmQRT1tb5FUJaczLOrvflkwj9R3osYQGReFWYi4nPY4m4
	gFfCUQpyCvG/gfrltSomcjJmg2iTPCdkNi+atXW6BSPjsFuKLROLF4u4aaWy64fPu8hFgrXUOMm
	WL1YBqPmgA5Y7eEoNtpWE08M/akij14/zIdAkdwFxHcHYAKdGTvtV7WOvIDMtcLKU+S1z5aNQcX
	WIgpylB1Dub1EDOQdeRIAagWxqIlVAquHmVpQBA=
X-Received: by 2002:a05:701b:2816:b0:1b5:3b83:5374 with SMTP id a92af1059eb24-1b5568cfbd9mr24969901c88.19.1795880539557;
        Sat, 28 Nov 2026 07:42:19 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm65484407c88.12.2026.11.28.07.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:42:19 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH] rust_binder: return EINVAL on freeze for nonexistent PID
Date: Sat, 28 Nov 2026 21:12:12 +0530
Message-ID: <20261128154212.145103-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In C Binder (binder_ioctl_freeze), when no active binder process
matches the requested PID (target_procs_count == 0), the driver
returns -EINVAL. Rust Binder's get_frozen_status() similarly returns
Err(EINVAL) when no matching process is found.

However, ioctl_freeze() iterates over all contexts searching for
processes matching info.pid and pushes them into procs. If the target
PID does not exist or has already terminated, procs remains empty, the
loop executes zero times, and ioctl_freeze() returns Ok(()) (0 for
success). This silently succeeds and misleads userspace into believing
the nonexistent process has been frozen.

Return Err(EINVAL) when procs.is_empty() to match C Binder and
get_frozen_status() behavior.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
 drivers/android/binder/process.rs | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de..3f10826f329 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1648,6 +1648,10 @@ fn ioctl_freeze(reader: &mut UserSliceReader) -> Result {
         }
     }
 
+    if procs.is_empty() {
+        return Err(EINVAL);
+    }
+
     for proc in procs {
         proc.ioctl_freeze(&info)?;
     }
-- 
2.56.1
