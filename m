Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880735;
	b=DR1rV51EDxSganRAD3qUNbZErQ28vkanbdQSpBKSAXt7KgXEJBFRsbAtIeRIt7nEyY17
	 QsP6o2uzpn2mUl8mmdDW7BE3mTrtCSw8iDvCEFjANNhgbxFxneKvaAJEYbM7ZBRhbK3YR
	 kxS+7UQV7t5uIqhidqgz1XGvIwnUhD5H7WIOcfbPZjFjG5wpazKoXSpLREYhyBxWNivBz
	 uimBjt4QhGtJxALgkMI9bVv0ic0osR2my68V0Z7t6IFws8NPzW8EhbMLOk7jOmrkXBCSU
	 19mLnFO0j50R8MKHFUit6/cvmaHDtGWI7t9dbGdpGzEk88t5vf+eIKYmdRQYprsLbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ovrYmArni5afFiKA7IBDVqToz8I5xJqevLSwfaGIKB8=;
	b=fTzgbxwM2ZOm8sijKD4D46at3Cgvjd5KOS+lqbCbHciyWNKJxl6R99NZqGrtchBsFGPT
	 JbbBB88UhbywwcYR+o9UtNOG0usH0lwhcXjGhQl+anoqJBeI3dImlYEuIkh7OlDBjNeH3
	 0zW6F0bMcDM++wCtPvbN/45d1d10oBmowCkFIRTfdNV0u9v2qT5mg4K5TSCCuEW6kJHhX
	 IZ9/Z8aVLZkfexsx2/Rjbo9AT+LUhxqPedLcDOH54kNohsUIfGu9/b+k42hIN2pcL7VeS
	 265cotU6hWQ13PFFPumqkdE9jR07ILRYMfYFJFlH8KDd2NeVvH5L7D8KfYBvUMCVb4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atN+A6uN;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51135606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 15:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51135606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atN+A6uN
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso6798763eec.1
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 07:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880734; x=1796485534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ovrYmArni5afFiKA7IBDVqToz8I5xJqevLSwfaGIKB8=;
        b=atN+A6uN26H46Jbl33sRMs9DJBmC5xQ4PImaGEXOCKBuji8I3ahq7DdBBAdrICvGPs
         gEghSDvN9GPRSP1VuQCwnLjSnBF3+H6TyYGUSUNb1ctxg846hC9eeaDSKrMSVstKV8We
         EdfGtvQQNMVBbba36S1v9lBJNh3LZpaLUt+qidFXuZwzOObt5XSsXa+pId7HlF1hJutq
         j9nYqYmc0B2Dz2cTsQK/11GhvR+y4WNpdHxGxRp1MqOmbk3lr+jS0CG6Wx3MnVF5uEkF
         ZXPgNe1myzju67FHcgrjKoi+y6VzVQYr9yhBc/BsyFUKnydYlhQENy+e3/JmSyHVAvF6
         PPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880734; x=1796485534;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ovrYmArni5afFiKA7IBDVqToz8I5xJqevLSwfaGIKB8=;
        b=lcWStQEy4IOY8WJZkZBnTTfrLjp22gnwho0RV/4krvYPkZ14zaoHNdE7UEJPLxU/bz
         uLCBeVcTb7mTk1Z/416Bl4I/5Xy/NJvHCygjlzvGFUzPPSyhYVZ6XpDPsX9XtAVgBjrH
         LcQdBF6WBN6yaf9M8HMPe8th7O1arqkGvAGzHq26jNIco8eLd9cxi1VieO0dk9fopObb
         9MLWLFacvAcVUGLXETQZ4RT/TwIDPY0ScYjcr/DBlz7dPYLDoBwmO51PZHwcYD+TeoJJ
         ysjIsWA5399/VSt3KJfGlXLOdXQp7XKY4CVKjroqtQqgd5LBp1cAhdt52JXMJqWQg7w+
         GoZw==
X-Forwarded-Encrypted: i=1; AL+hErHcWpftCaUay8WHEbQpfZoL10ewGmU9Siylh3QuP5umaNrSD935DQR+1nt4O0d39ynxQfmnSiAVbYzhTx4RBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8IyaPP24laWMbcZXBPwyBzKZzPaU+C3UdqnGpFoLB0b3ELUHQ8
	ysJ1VCVQFWff5mht4wj8OHm5cfcgdoLWQhnhddfhRLDncqSANOFpXUU9L3hQ0OR7ZAI=
X-Gm-Gg: AZFdTZe6TFnhy8Wf0lyBj9cZxjZydcJyz0zsIE518OcmAlBJBN2oF/ER7LjTN8VK2v9
	IIxKRPHHmIDfzPwZJGsXziMIyp6ndgTBUHoGIMkhUqeIenXQnhx9iDXY4+LR4ohjj3z0pZTwkCr
	xLkNVFhxwDSgicIuJZbzhRK6YCb0VeA72ej7inC7NKJgugq/8EA5a4QKzsL/JhrNerAVEFEbEiI
	g1rTNxitU/5Q1m0zjmE8b0exHOtIsA3hI7flxSAlkutYROukzqQH4DJpNqa83Kdh2O3bwrmmupI
	jb31v/JL51VpGvloLMNQ3bKpEk5EKm0A72Sw/P/ZKskgOOdY/y+UiSdT3Kdwx/nSofzDx8y4X8i
	6HCZetiaOx05z0Ve7HE0c7VXmDW2dWekwl0AixVUu3X8xFwJzhhPKCVnChw6uMuErMcfyrOqaWV
	1yX0aY7/KsHwplI/PNNK+yZLliIRltQRB1Z5ucOLKawp+kjPEdBuLfvSKVVHs4CsuM37wJxhEXI
	QurwxUvbg2Fd812bc/9vvwjzybO8p9144bmrcPNkAmF1EpFlJ/blRVU3tRxxu9vvFha86G8JCJh
	Z/tDmj9tmKYFYogG+vV+A48kU/VTtsAHCWAjXYk=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr30782051eec.35.1795880734286;
        Sat, 28 Nov 2026 07:45:34 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm1077385eec.22.2026.11.28.07.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:45:33 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH] rust_binder: rollback delivered_deaths and requeue on death notification write failure
Date: Sat, 28 Nov 2026 21:15:28 +0530
Message-ID: <20261128154528.145825-1-adhyanshverma2010@gmail.com>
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

In NodeDeath::do_work(), when delivering a death notification (cmd ==
BR_DEAD_BINDER), the death item is inserted into the process's
delivered_deaths list via death_delivered() before writing the command
and cookie to the userspace buffer.

If writer.write_code() or writer.write_payload() subsequently fails
(e.g., due to -EFAULT on an invalid user buffer), the error was
propagated immediately via '?'. This causes multiple issues:
1. The death item was already placed in delivered_deaths, but userspace
   never received the BR_DEAD_BINDER notification. Userspace will never
   send BC_DEAD_BINDER_DONE to clear it, leaving the item permanently
   wedged in delivered_deaths and leaking kernel memory.
2. If userspace later attempts to unregister the death notification via
   BC_CLEAR_DEATH_NOTIFICATION, the driver checks inner.notification_done,
   which remains false because BC_DEAD_BINDER_DONE was never received.
   Consequently, the driver skips queueing
   BR_CLEAR_DEATH_NOTIFICATION_DONE, leaving userspace waiting
   indefinitely.
3. Because the item was popped from the work list prior to do_work(),
   returning an error caused it to be dropped, preventing the death
   notification from ever being delivered even if userspace retries with
   a valid buffer.

Fix this by catching write errors in NodeDeath::do_work(). If writing
fails:
- If cmd == BR_DEAD_BINDER, remove the item from delivered_deaths.
- Re-queue the work item via thread.push_work_if_looper() so it can be
  retried on the next read.
- Propagate the error back to the caller.

Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
 drivers/android/binder/node.rs | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/node.rs b/drivers/android/binder/node.rs
index efdafc202e2..139ac263ac3 100644
--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -1097,7 +1097,7 @@ impl ListItem<2> for DTRWrap<NodeDeath> {
 impl DeliverToRead for NodeDeath {
     fn do_work(
         self: DArc<Self>,
-        _thread: &Thread,
+        thread: &Thread,
         writer: &mut BinderReturnWriter<'_>,
     ) -> Result<bool> {
         let done = {
@@ -1129,8 +1129,23 @@ fn do_work(
             BR_DEAD_BINDER
         };
 
-        writer.write_code(cmd)?;
-        writer.write_payload(&cookie)?;
+        let res = (|| -> Result {
+            writer.write_code(cmd)?;
+            writer.write_payload(&cookie)?;
+            Ok(())
+        })();
+
+        if res.is_err() {
+            if cmd == BR_DEAD_BINDER {
+                self.process.remove_from_delivered_deaths(&self);
+            }
+            if let Some(death) = ListArc::try_from_arc_or_drop(self) {
+                let _ = thread.push_work_if_looper(death);
+            }
+        }
+
+        res?;
+
         // DEAD_BINDER notifications can cause transactions, so stop processing work items when we
         // get to a death notification.
         Ok(cmd != BR_DEAD_BINDER)
-- 
2.56.1

