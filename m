Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344387;
	b=QDje9QcH0//SLmTcViKOFMuvjAcxfEEflKX80OQbVjNIL5pCKXO+tXDexTkPifHJUClk
	 jkbELYa7ldIaaTIwWAy8hNYC3fjLaGwdsabRVL7G/bDG/5jOM/uu6PscDXz0DhmMPC4FR
	 4DBhBXoTmrl15XxdC0tPzru0gQxuwdttodr2/8p9wIvZyMcotM5V0HFpSWUHIuZDMKq5U
	 nUVYh33HEAIYwpkG4VyofnbfkXcvuoio7Yc80JbCosf7fwT3oYYyW9ecSVSJq6CkcSY75
	 Iscvy4HYqE5Gb4ViEKKH91kYywtionTnfdxMdgV1QOwnVZOieDIElN+xoKtvoMKfAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GP9k57UDzPhZASRbKd63fKNrQQOBL5Rsnz8pE+zaklo=;
	b=i1UWvNqog3lfY6AqPyhoJEdALkAh2s9ir5a2K22RFafqPe7L8shmaVdJHEBJca7GCL35
	 BueZm2aXjeXbWKbIXrnqldhRlpgtFKZaCZ0G9ZfTCIam/nnxaAy4CgLY3hAr2vRJPVrqL
	 xWLshVmj9/tdcI4pRa/3ryk7sV1lXoHrLy9vVbVIkOFc3a2LS0HLRbMw5sEBqO0k+BdoR
	 380kthJKxE4XwnBRcKRAMYWLoEPH8AfLU/Vk6yBt+Tl1xBSB2ayhOuwI/5FMuPZX8YIab
	 7xNct9Z3wneItVx35G8GkAnx2kmFfZoxnqzV4BGPakHD201QHBDnuT95JYe/PLTthpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--grahalt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q59PLQiV;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C4F606A334
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C4F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--grahalt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q59PLQiV
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5d8de9619so111916b3a.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796344386; x=1796949186; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GP9k57UDzPhZASRbKd63fKNrQQOBL5Rsnz8pE+zaklo=;
        b=Q59PLQiVIjcayQDimXq2wvoKAXrxKscv/bFfC9mhgeQn0jWc3/rGgT1lm8k+8BeQLx
         uArGeVzO6gt5rn0hiDaPj4ffvia+Kjp1PKL8vKFVQ0fdDTIgbOGgFIZ/woBDALUnWaw2
         d2tP/ygq7FUYlW9Tc8mc4CxvdIdzyVXM2lFfwIzRFKcJIffSLw5hs6rQLlw43IvCrb3p
         chlUo+D95LHGCMWOwnDEB+1tAdwrOwQt6ZPCFdEmDcTp60D0qYcxxiWV4dtbCSPTKs8d
         c95RN/AlHO2gRCrPSSU7NuMDjlIvHRQ5sEh6egCGEkHuG/69SgXjakYApHC76DnYXzdj
         JN+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344386; x=1796949186;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GP9k57UDzPhZASRbKd63fKNrQQOBL5Rsnz8pE+zaklo=;
        b=k30L8fhCjdPlpiQYuX0Rw4syCwnRLenSaQUfIps3gMQqg+NW5qL6FbgcTbZJvCeSdR
         gW1BJpJfIQPQ+LJXvTbru5jRpIbX5LXhl3QaDrB0b9ZQM9J3w5QSAyIulEFqwo3fSj2l
         JPORwz5U6tIE8Jiy/IICi7Y8PF7CO7rjww7j+bcm78JbIMUlCRtsEXrcsrykLU9HVzyb
         G/P7jGWbkqCBkNfl5eBWEKeMCnaGAVHTGfy8Y3IV2uXJx+vTZ6uCcaHr84szuc3FbgyE
         hjtOaSPDfIbupFHzYLqdzdDxdN92UOJ+Su+uh92Irv6ZWuM+eXYxsvh2oP2C8xbGx53t
         l/hQ==
X-Forwarded-Encrypted: i=1; AL+hErHhlY4X40GGcgE4qMtgUPXP3de7u0n6i86flqP1pnEkPriLevma2hFSOm82GqYhlfV8Jnyfs2Y2HZTB4cWM+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8H6llR8WuUXeOnThBo3EhOfpWH4sZ25Ad5ZK0CSUJKPbzaMeRY
	99tQN51vpjsbZHbHdngAL7MCIWmuxgyruOaelHkgZW8b74B38gR/R+59edRgQCvX8y/aX+AkbLP
	m4CU+e21ESQ==
X-Received: from pfbmt10.prod.google.com ([2002:a05:6a00:6e6a:b0:8a0:4085:d831])
 (user=grahalt job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:b96:b0:89e:f8e9:205f
 with SMTP id d2e1a72fcca58-8de2d426bc4mr478256b3a.32.1796344385994; Thu, 03
 Dec 2026 16:33:05 -0800 (PST)
Date: Fri, 04 Dec 2026 00:32:46 +0000
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
X-Developer-Key: i=grahalt@google.com; a=ed25519; pk=Fdl8UB2iAFT3+RcdOulskhAYycOow7vcBsXiopOEuZQ=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796344384; l=3803;
 i=grahalt@google.com; s=20261202; h=from:subject:message-id;
 bh=u9rlL+wj0jYgXYhflQvhfXGjeqIMYQhzIjgUlyHg3bs=; b=qUJeEeydi4F04dSpIt9x8j0+klZy/GnPONAkfBf0VGyCgaaGU3MpIAOH2qvxClqM7nepCJY/t
 DCfsNUdVduKA37JoK7tQDWEx4KdO63PPg5REYfSpoz24kpemaFTgrmf
X-Mailer: b4 0.14.3
Message-ID: <20261204-rust-binder-thread-spindown-v1-1-8702c42d4437@google.com>
Subject: [PATCH 1/4] rust: sync: condvar: add wait_interruptible_freezable_timeout()
From: Nicholas Giunta <grahalt@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	Alice Ryhl <aliceryhl@google.com>, 
	"=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	"=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-api@vger.kernel.org, Nicholas Giunta <grahalt@google.com>
Content-Type: text/plain; charset="utf-8"

To support waiting on a condition variable with a timeout as a freezable
task, add CondVar::wait_interruptible_freezable_timeout().

Rust Binder requires this functionality to allow idle looper threads to
time out and spin down while still allowing processes to be frozen when
their threads are blocked in the binder driver.

Assisted-by: Gemini
Signed-off-by: Nicholas Giunta <grahalt@google.com>
---
 rust/kernel/sync/condvar.rs | 47 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/sync/condvar.rs b/rust/kernel/sync/condvar.rs
index 69d58dfbad7b..e5ddf7427eea 100644
--- a/rust/kernel/sync/condvar.rs
+++ b/rust/kernel/sync/condvar.rs
@@ -177,6 +177,22 @@ pub fn wait_interruptible_freezable<T: ?Sized, B: Backend>(
         crate::current!().signal_pending()
     }
 
+    fn wait_interruptible_timeout_internal<T: ?Sized, B: Backend>(
+        &self,
+        wait_state: c_int,
+        guard: &mut Guard<'_, T, B>,
+        jiffies: Jiffies,
+    ) -> CondVarTimeoutResult {
+        let jiffies = jiffies.try_into().unwrap_or(MAX_SCHEDULE_TIMEOUT);
+        let res = self.wait_internal(wait_state, guard, jiffies);
+
+        match (res as Jiffies, crate::current!().signal_pending()) {
+            (jiffies, true) => CondVarTimeoutResult::Signal { jiffies },
+            (0, false) => CondVarTimeoutResult::Timeout,
+            (jiffies, false) => CondVarTimeoutResult::Woken { jiffies },
+        }
+    }
+
     /// Releases the lock and waits for a notification in interruptible mode.
     ///
     /// Atomically releases the given lock (whose ownership is proven by the guard) and puts the
@@ -188,14 +204,31 @@ pub fn wait_interruptible_timeout<T: ?Sized, B: Backend>(
         guard: &mut Guard<'_, T, B>,
         jiffies: Jiffies,
     ) -> CondVarTimeoutResult {
-        let jiffies = jiffies.try_into().unwrap_or(MAX_SCHEDULE_TIMEOUT);
-        let res = self.wait_internal(TASK_INTERRUPTIBLE, guard, jiffies);
+        self.wait_interruptible_timeout_internal(TASK_INTERRUPTIBLE, guard, jiffies)
+    }
 
-        match (res as Jiffies, crate::current!().signal_pending()) {
-            (jiffies, true) => CondVarTimeoutResult::Signal { jiffies },
-            (0, false) => CondVarTimeoutResult::Timeout,
-            (jiffies, false) => CondVarTimeoutResult::Woken { jiffies },
-        }
+    /// Releases the lock and waits for a notification in interruptible and freezable mode.
+    ///
+    /// Atomically releases the given lock (whose ownership is proven by the guard) and puts the
+    /// thread to sleep. It wakes up when notified by [`CondVar::notify_one`] or
+    /// [`CondVar::notify_all`], or when a timeout occurs, or when the thread receives a signal.
+    ///
+    /// The process is allowed to be frozen during this sleep. No lock should be held when calling
+    /// this function, and there is a lockdep assertion for this. Freezing a task that holds a lock
+    /// can trivially deadlock vs another task that needs that lock to complete before it too can
+    /// hit freezable.
+    #[must_use = "wait_interruptible_freezable_timeout returns if a signal is pending, \
+                  so the caller must check the return value"]
+    pub fn wait_interruptible_freezable_timeout<T: ?Sized, B: Backend>(
+        &self,
+        guard: &mut Guard<'_, T, B>,
+        jiffies: Jiffies,
+    ) -> CondVarTimeoutResult {
+        self.wait_interruptible_timeout_internal(
+            TASK_INTERRUPTIBLE | TASK_FREEZABLE,
+            guard,
+            jiffies,
+        )
     }
 
     /// Calls the kernel function to notify the appropriate number of threads.

-- 
2.56.1.915.g69d5ec7298-goog

