Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880684;
	b=SFIe1KFdygjJcQG9ZS8XDz15UdSXHmBILm6lL7VNU17STGg3Sr9w0f8mhFfTTr+AJhpP
	 fdpstrabemf1rGWbqSx1z0WR7bekgQYxqB38Vo/QmPU75Vt6zspfPXDhjxkC/PDsrKO7W
	 pMKCSrIYSDxZd7YUIsHmMpkfQTkOhXt/7FMp+L5dIlIGDEh+MjITh+g1KS4bHZWj/zKT1
	 wP+VCN2vAUb83yuEi25/Pr9UQj2aHg1BSUXHsS1wIp/jgUNLZ6GYexn6WQazDDkoReExh
	 Qo2cpVO/SVlGpuC8LlHdHsrvvHXSnD499zEWaSbGgW4vs/C3stUl3cj38VYFsVu7QQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2WKWL3eAg3Jv/3udINt4E3NMoowLmjIx/bdqF99cwnU=;
	b=XJda9BIWTSlfYT/FynIwMeSWHV7UjFcbmQsUVhrQWhkEkR3E91HQkxELadesjNX5u7o5
	 hzg/GETYgITfyxwCg/GY7yZlXTeWB46cU40IqXPESAeNPjj2m3KtXIM4Dr2A6+NGf0KOb
	 vNuhgSF4mFSSjqK0nb8OlqO7Aqy56ZENPLQUPndse8AiY4T+yy/lzd+5UPDTiiWuHyYOb
	 OHgpEJhWU0JJT6VgGJjmF/aBBut/CO0C8wMPDZdivtBSE1uCCQjwK+SwNyri9Vz2zGnj+
	 J7T+tXX47cqE1F4GhVxhsu2sDZDe6Lr2ZtBRu063gxh0X1CRQpJWwO2lKkkVLMP87sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pQNpBBD/";
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D9D606A32A
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 15:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D9D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQNpBBD/
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-36f2f262b19so3103723eec.1
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 07:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880683; x=1796485483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WKWL3eAg3Jv/3udINt4E3NMoowLmjIx/bdqF99cwnU=;
        b=pQNpBBD/LIqUpbcyJsm5Z/79vIuhxG8k/AMCuIwf3Qnpw4+7vDTRT6XZZjrdFF6wmi
         1SgNnVqijHrShRPg+WT4OKdUtsonYWEO2cuOBxpD0QH44ROIRWfAGvNt+KmKFcyiwA5M
         +QWSnpbcnq1AdGOq406XyeAYL9CgglwEFCN4xrf4CNDm9YM27vErXsmF89ZjZMFfF4Ek
         Lh6hkCi/DuFYZM7BwH0oSzGLuTBZv+nEkfzb+JDRMnghz51WI9pxaV0islNDUdocDOsm
         dE1PUtDBDVjrHpioywqK+gw8PACac9++3lhnz26jo4HfO/4DTkBg8jrpbcE1BgxndHLg
         s/ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880683; x=1796485483;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WKWL3eAg3Jv/3udINt4E3NMoowLmjIx/bdqF99cwnU=;
        b=W8VYX5e9qPYxxNv9156n2HzMvL+WkgLxKqozaRMIO0d0RnoBY2ysOhyhdmMgVxG1AG
         /4opsE5SiGS/l5sLPRx8dgLEU2aIgyBwmC7PPW5xAawfRnjOPsF3xFLuZ6qifcS66E+1
         peZ7fpxEQX8S3+d9A/UBaYai6RE5jtcTpM4OSk8rE4h6AfNLKeX5q/UOPKs4ynu3j/HC
         7E6BswEenJlRrotBiohcx1YqxCINiAsq02JTyXabroARctgkm1AhW751DUEn4N0aff3L
         lL0QNgM3KOgwHNnONWi/QygJpV/+iHVV0HKihIRum5dO26erFEG7GuEvylvKU78xRIM5
         RWzQ==
X-Forwarded-Encrypted: i=1; AL+hErGvqlfHhh0yBJXTEcocQOUfT5dzKUsP77f2yB3UHSfQzWSDUgudFJZferEmu2jjt2SQCQcKa7vjVQqUuJA9UA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XtFwv615Kp8XlPMLgjgiSaFFgKLEd/9DV9VPhNfD2+REMSoS9
	gUTsh0NB6Euj4+akgcVyZAe0IBDQg1cbQmW68zkK+rRb4Gv1CeQw/Bsa
X-Gm-Gg: AZFdTZfa4nBoPkmAwSGEizH68ZltlXDH0YknW4vXjMwdjInpph60wGD99Kmrka18Y1e
	agv52hW7C6sM5wGqjcKXdBe9yApuZj+DP4zqcEQ9IfceLiwgrsBzpEp2PeYjSTKRnYfwNQpjtRe
	i0S2uPd79Kjwgo/UoBaciaNUFI7390cy6HySlYLFkRJyy829sNyuP8AfgumrOmKQIWWLf6hbhKs
	nQdiqs3cLKB9PfC2QL7Nqgt/c+/70HeXOp3O3gO3RBb1/n1qoKp+ecHrxNDZPLuNiiQvM+IyEYw
	1HMQk6kd6xcJsRSbeR5MIgWLJ2q+1nyzdTLWhA+YHGATQS9fWEFIcTxw92WXQ7JavTN3zktvQRe
	HBBzTVE1FkmPnR1516ctiXuVtqT7f0PV8kBfLZG+X02oW7GUxq07hkf500qvcUlsJJM64BiJ9b0
	tdzjgKj5kJLAIBQhlRz+iE8cLENjyf5PCmwoOjdEq+0CwjZsy7Dd6d2zGxrab9kjVrdTJCcRDQW
	LII0YFKLKdv2U5Ze2UHUwimVLfWeD75Pf6KzLAnpWn1vTGjBXvVB1IDR7oyTq36fbuZfchCv20m
	W2vvXSkUzn+LGbOBji+qhrSwvleHokjYkoVrE6s=
X-Received: by 2002:a05:693c:8803:20b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-3869b9cf99amr21597386eec.3.1795880682801;
        Sat, 28 Nov 2026 07:44:42 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm84442240eec.28.2026.11.28.07.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:44:42 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH] rust_binder: unfreeze process before returning on allocation failure
Date: Sat, 28 Nov 2026 21:14:37 +0530
Message-ID: <20261128154437.145585-1-adhyanshverma2010@gmail.com>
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

In Process::ioctl_freeze(), when info.enable == 0 (unfreeze request),
the driver calls self.prepare_freeze_messages()? before acquiring
self.inner.lock() to reset inner.is_frozen = IsFrozen::No.

If prepare_freeze_messages() fails due to memory allocation failure
(AllocError), the ? operator immediately returns Err(ENOMEM).
Consequently, inner.is_frozen is never updated to IsFrozen::No, leaving
the target process permanently frozen.

Unfreezing the process itself is a zero-allocation operation and must
succeed so that incoming transactions are not blocked. In C Binder
(binder_ioctl_freeze), unfreezing a process never fails.

Update ioctl_freeze() to reset inner.is_frozen = IsFrozen::No regardless
of whether notification message allocation succeeds. If
prepare_freeze_messages() fails, return Err(ENOMEM) after ensuring the
process has been unfrozen.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
 drivers/android/binder/process.rs | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de..e4d5be79d9f 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1536,14 +1536,19 @@ pub(crate) fn drop_outstanding_txn(&self) {
     #[export_name = "rust_binder_freeze"]
     pub(crate) fn ioctl_freeze(&self, info: &BinderFreezeInfo) -> Result {
         if info.enable == 0 {
-            let msgs = self.prepare_freeze_messages()?;
+            let msgs = self.prepare_freeze_messages();
             let mut inner = self.inner.lock();
             inner.sync_recv = false;
             inner.async_recv = false;
             inner.is_frozen = IsFrozen::No;
             drop(inner);
-            msgs.send_messages();
-            return Ok(());
+            return match msgs {
+                Ok(msgs) => {
+                    msgs.send_messages();
+                    Ok(())
+                }
+                Err(kernel::alloc::AllocError) => Err(ENOMEM),
+            };
         }
 
         let mut inner = self.inner.lock();
-- 
2.56.1
