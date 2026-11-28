Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880253;
	b=X7ozksCY7zIOdem0UlZryH1gi1Tlc1DYHQ8zez4oFIslkTvIyo09dBF27qksgJc5aGCJ
	 OU/g1f7fQupGg3KKeZ9Aty5g18uW7j9th+UdW98Hn0cCJcwHOHc88nNqgXxsbQ+ckV+OT
	 zxzxSiQf9GSaovMWGtId4N5SQ2nNcS9RjH+JSO1HiDocnDsQV2MG/S8v0Hqo024coz/2Q
	 cLPqIEuM3ciiwBjTOL3BlQfrqdhMXYXtvlK8DnBLdbyoIduSpO+FURVi8zSunW8l7Banx
	 p9TLra2VqZu+xmHT1lOhDDOuwwT42gaIn03vn3G0MV6zlxj+AKwmYzLE3CyAZBFZt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tAUYIpIg6ERx4thJvYFrFqZXVL969C5RBu7LcxRaFqc=;
	b=eDgt2c7+agMOkh2Pv+Z5SJhg1GHk8OmpDjWBrO+5gOIQvSfdWz85ZThnoeibcOh2TrxM
	 aG2Ed/q3QcG3A+pLG0L3iMSm2sK15VEtJo1TgppBeu+XYHpHbGxbPy4r1C3q9sMUfjRf7
	 +CU/PyorEnWgFu7/yPXa+nnp01RDmfNLpiZXMHwUFFbClJZPZjiOerKadVYwAhZ+aK1Sb
	 C3BEYV/kSdniSOeW9md2k9SX6doPuCU/csstBvk66hVxS6eO8Rm4e7WLP/BguU/92bLu4
	 j2NAoEIiLXcKxk7JiMl3kk+ve/XdBymX8f9PCcUDEULpCIMe64fo1eVU63J3Un0aeSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P70hHyoS;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FEA606A31F
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 15:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P70hHyoS
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso7505330c88.1
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 07:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880252; x=1796485052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tAUYIpIg6ERx4thJvYFrFqZXVL969C5RBu7LcxRaFqc=;
        b=P70hHyoSEeIPAvGIn0ZYPcspgiBpHcPTSF0+0ZJe9+SCXjZDHjwn/cP3zb1LlaQ9GP
         GZoSKcLAkqGrjOmea+JmG5i+R3yKNtwT5MvPli4Yx0+rpjvwqfuKdn9x/QMee8ddZ9IQ
         BXqKNYRYGkIxxSsUekogh081c/V6x6cIMUFYr9YZvLzesB9ZWLg+kTBSNPUh/B6jRJIa
         XfpL5cLS6gkXWtKCY9Yt/bYKPKspT8fAVok+M0jDeq3O2J+Q31FtZUtAX+nq3U9Imhyt
         DBRkN1gnWKbaQLcCWv+GE44OaL96rxjVPd4JkxY2b9u6QK8qVnfbBS2+chgHwICoSjf+
         Sryw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880252; x=1796485052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAUYIpIg6ERx4thJvYFrFqZXVL969C5RBu7LcxRaFqc=;
        b=ZHi/RlkCTCw6lp4a5tSGhNS4ClxUiUcrHfqYr0cOMqYcDrsYD/QsVKJ9dK8B0k3Ddg
         Oq+ySE4FixV+3BNmgqeprUQKdm41/1QRA2sdgmsWEvKdwk3/HDbb92zlKWn+iuPHC05T
         iv83QrorAhbDuMhtXL2DT0ld8tOrUZ/PVj76H5kw4cHJz+2EQ/Lq/cgeCzVKgOgIs3E7
         sFa8yOw4Kl/WzPqsPw7L0TC2Ir08e0nD+LyFaopfmiR6yLDGhm/m9tGtKxbjiuAzB1uN
         nsTxQtC+WQ6MDoNxkXV2SR6MhwVhYBTMBq5tWRIp1uyqtSWHe9uj5L5YqYEfOTiKsc+L
         dXkQ==
X-Forwarded-Encrypted: i=1; AL+hErHCNOTKY7vvIm6vIXWnz/j7fArENHqGz7yheCtNlGcwOx+eeX1lw9pwlbnGN/9RuZFN1WuHT7kikoplzYHgWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z84fTxSOWnmRuEsOVTILYwkWBC23mwW8NXsGmPc9QflurjG2pky
	p1JDm0UCjOlTBEJ55oVOJbtYRBh4Hma3Jdw31vljZn/aaN57TJtGqr6j
X-Gm-Gg: AZFdTZc/q+dvtEsZllzlpxqECnrF7v1MkyELkmQ1ffmyRAARl+asOHU2rbo8lCqJaND
	rqZyMZHWP/jEAl2n19wlJxvysuaVmlG09/S/dd4IJqEOpYrjNDq4Bafsu5CscmbD4mPjPRpuMyT
	Yp/DatRd82oI7o1/5z9y9iqPQ+HNq0McBiSSJxd6xH/AwUNVuxjYaI7hNI4AhE1iI7HWhNBDmSL
	AFGMs9z5fDLjr5hvvkvTSGEGWWHnZuDitK7U97WeXao48H5lmwQtVMKMsKs3hzs/rEhhJofhJ0l
	bEwG1JPSAio1Kif88ZTjq57GswsVcF+BniLyST/F2586HB0ScNbLTJZYgKXdAsrd1E5AQxcfIvC
	upAkiOtdo1oDW24bxAwLO/3oAml9zKvaSQs736G5vs/XUEeuT31+eSk3xro/wCXvb5VvOwoQBBZ
	9rDVkVQy4LdgfJOe7GYnqoEHlJsHx61n6Zs3fxhNCTxJ0ChWmBml6T98os0G5mYoQIog0d4BfL2
	4QpBOMiN4GonjgkfcIl0crLP7Gss+6qxCVzfp+nScdVXDO12s9p6mldhdqfuk78ifGrjbUx7VJx
	vxjYfP37wa1qEfoNxQh2nM7QGvAgLdhGBe0CDH8=
X-Received: by 2002:a05:701b:465f:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b5568cfbcdmr28253412c88.16.1795880251716;
        Sat, 28 Nov 2026 07:37:31 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm75420907c88.6.2026.11.28.07.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:37:31 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Carlos Llamas <cmllamas@google.com>
Cc: =?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust_binder: decrement requested_thread_count on BR_SPAWN_LOOPER write failure
Date: Sat, 28 Nov 2026 21:07:19 +0530
Message-ID: <20261128153719.143637-1-adhyanshverma2010@gmail.com>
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

In Thread::read(), when more threads are needed for the binder thread pool,
self.process.needs_thread() is called to request a new looper thread.
needs_thread() checks that requested_thread_count is 0, and if so,
increments it to 1.

Subsequently, writer.write(&BR_SPAWN_LOOPER) writes the command to the
userspace read buffer. If this write fails (for example, if userspace
provided an invalid or faulting address), the error is propagated using
the '?' operator. However, requested_thread_count is never decremented on
failure.

Because userspace never received the BR_SPAWN_LOOPER command, it will
never register a new thread via BC_REGISTER_LOOPER (which is the only
place where requested_thread_count is decremented). Consequently,
requested_thread_count remains permanently set to 1. Any subsequent calls
to needs_thread() will see requested_thread_count != 0 and return false,
permanently starving the process binder thread pool from spawning looper
threads.

This mirrors the C Binder driver (drivers/android/binder.c), which
explicitly decrements proc->requested_threads if put_user(BR_SPAWN_LOOPER)
fails.

Introduce undo_needs_thread() on Process to decrement
requested_thread_count if the BR_SPAWN_LOOPER write fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
 drivers/android/binder/process.rs | 7 +++++++
 drivers/android/binder/thread.rs  | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de..a6d49e7dd84 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1269,6 +1269,13 @@ pub(crate) fn needs_thread(&self) -> bool {
         ret
     }
 
+    pub(crate) fn undo_needs_thread(&self) {
+        let mut inner = self.inner.lock();
+        if inner.requested_thread_count > 0 {
+            inner.requested_thread_count -= 1;
+        }
+    }
+
     pub(crate) fn request_death(
         self: &Arc<Self>,
         reader: &mut UserSliceReader,
diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc53320..d36ecd12dfe 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1658,7 +1658,10 @@ fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
                 req.read_size as usize,
             )
             .writer();
-            writer.write(&BR_SPAWN_LOOPER)?;
+            if let Err(err) = writer.write(&BR_SPAWN_LOOPER) {
+                self.process.undo_needs_thread();
+                return Err(err);
+            }
         }
         Ok(())
     }
-- 
2.56.1
