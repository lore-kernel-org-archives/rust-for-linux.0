Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880622;
	b=kUVr6Ujdq6Aom+lmc0siZaDOutAvmAd3XR7mb50TmSEBoH8J4qvFyCu5AjkeO3XFEiy7
	 YYoJLZbjeqALrckGWLSqlqYDnJhX9YbQN67l019Ym5YCl6rSXe7sqDrAo1kp2OXRhWVgi
	 7lxoSLFiy884iUtO3LQ1FZUbhIaVKDW1eTmXpCeii7g7ZFF7WmcYNx2CCgenxrHYi6bhS
	 eAhqSVvEEC772/uiKiNcW+iKqTjiIZpXm68bL418ULQDI0KyuP9I3funPNJNW5pwuxwrJ
	 BAXL42LKiCLPm3WZ/XXDXtnvFv4O12/ZL3dYe/tA/ennoKdPZAiYu3qzxynHRA0PVGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WRACSl0oqaQ9SdzaN6maBwnh60htkHLXpsfl3SNHBhE=;
	b=aMNxiNhiSFZYFmE/+9F9Tj4uIsBmCTOBhkU9CppeJdGfCnxWW2gerXOykQPYL0E6JAR8
	 /3S/5LScmf+wnBTUzhi9j+oY7Ufa3x3Hv/wSddvM0TdDSoMWZdS/Vox4z9NUfdnQMlbef
	 Mg4KAy4PeRM9pPWMJDlaMECt2vQGe3MLltt1nDPVNogGdsoV7DTrr3nzKbuvuRl4Jag3j
	 rf4FPxLjQHQa5973Pt/aUZYYZjQVWXi50HypYXcfVsWCtmbaoJKRUB99Ugs3+/ELLu2Xh
	 XtyQ7RaQKSwkLeymYXN/BogXW2O+A715ZjuM/uZP7+6Mm3Oan2OUV7qJLgetcqEnLuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yk/jk0CT";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A390606A31F
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 15:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A390606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk/jk0CT
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so438337a91.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 07:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880621; x=1796485421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WRACSl0oqaQ9SdzaN6maBwnh60htkHLXpsfl3SNHBhE=;
        b=yk/jk0CTdpBMsYuFp0iIxFYYwd6YZw2HbZifACaG3Wzj34FBEX7j0Zz0ZwrRwRCGVW
         b9iX7OLOWYz1Ohi4ht+F0jWgWKFduw2NQacwVIvRLTFZSpcIcfuqo8yvIrYVDK9jbGu0
         5QZ2BfBlQFFNLTr2YzRX0SBSy9vhLpzI/uAsusebXMCz+wr9z8QRZss/2FpujksyfIYe
         vJYuGv1aEIF0qBfOIm4w8E3mwipQZ9CM93xUWzQIE/eUou5859ur+EoQcq2XKk6rLKdZ
         Wm5AunF5NlSQ02omCkHII62gkQTdZnXyzdKAqnlsTncVBpCwnUOHVTc3QQnCJaMOu5MT
         oOnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880621; x=1796485421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WRACSl0oqaQ9SdzaN6maBwnh60htkHLXpsfl3SNHBhE=;
        b=dyDljsC+kGKi46IGsfUciRegLNDJRHzO6jemi93fsCwzn3mGjnyBNoimPsjzIwFwuU
         tYG7bfwGTuo+tV33qrakTucekZq1ACwMDEhdasOBGUdbPsA5sjk8A+ikQa870Ruaj91Y
         t7TfY6hCrin80N9cmmYIJC7oqMBjFIik45dWEaYRPbrNQlaGAZob8lmbt8EzD+HVc+ZN
         EYDrOdNfNW6D/jch22s65j21oym8kQThx5gC2ri8ixprdQscDI0KmDt42VdbMitgK6CG
         qx7qCZN49kuEZYuthNAsPhDRcZYAYg+UDsNYbNv+YvVAH7uzQVRKoMAMfQPkE7RfX+8F
         BNAQ==
X-Forwarded-Encrypted: i=1; AL+hErGTbQj0+P5EocxeqqeLbJ3Ye6SXEPvEdtOUCCHjGj+mP85JFlV6jSrouSmu9WPuLzH1QN9rcn7Tnwz0oUMNMA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8qsZupkkGblx7v8VPcU+JVyo3mt3CAFmWi9VCSEl8YLVIxI8g2
	PrgBmr17pqMjgjlgbH9lgDIJS9/tZbG5/MmAaf809P8i/vUh7mIbnf3W
X-Gm-Gg: AZFdTZcpOE7pZ0oq4C1hZdRY5thH7uEFiPajATy0Jaem+Cr5d+WMIoLYqB7XvcNwhEf
	GDGMDx2+7xRD4OP4lQNEtfqrQJenp4qsNXk2T3CL4FJyFLRn8R0/hGt/0r9VBr2Vc1MXLkPcWXK
	OwnXPI3o+6S8jwg2HDeTnYvE5LUQ+XHJK8l95hQwfl5l9Y+f8nQtLqrmJz8m7TyZ9qXQAwKSdjy
	ey8Ej8h81dPZUXJZfGW3xxRLg9x+IMFxDPypOevzTc7/Hwirxsv+obbQ4DOPW2DKVtHS6XEwzcM
	D1wFmMyYPSwUtLXy+ShGpj07qgSNfAICiT0Et6jmcvcLRtMhA1A1xZYa9nhKsljir+dH/3mMQKc
	GL16/5QflAF99EcIkB7i/kK1YgRp90GUPUrXerugDrF4rgKLjwZW9nY+nJ4ZC/6IfW6Qm20yCs0
	LknlvjaX3rxyvhqLX8StxI1genS1sQjyAJsDrWIIWPV1FKkKvBdVWYvmQQXEfNICEo2gWU2QArs
	nY+D6XDMOlrVO7dtRPDjRoxfjQVhfHg8XLIAKDXvhzJhiwu62713pmsD9gZc9mmrDQ11LivbgXe
	9gb4SaLIXtszMu3/j1/MSis4VauW3AvIIaoyb+Y=
X-Received: by 2002:a17:90b:4a48:b0:3b1:2d60:66cc with SMTP id 98e67ed59e1d1-3b41c7b56bemr25782457a91.8.1795880620890;
        Sat, 28 Nov 2026 07:43:40 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm27964710a91.10.2026.11.28.07.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:43:40 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH] rust_binder: rollback freeze listener state on BR_FROZEN_BINDER write failure
Date: Sat, 28 Nov 2026 21:13:34 +0530
Message-ID: <20261128154334.145399-1-adhyanshverma2010@gmail.com>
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

In FreezeMessage::do_work(), when delivering a BR_FROZEN_BINDER
notification to userspace, freeze.is_pending is set to true and
freeze.last_is_frozen is updated to Some(is_frozen) before dropping
node_refs and writing the command and payload to userspace via writer.

If writing BR_FROZEN_BINDER or BinderFrozenStateInfo fails (e.g. if
userspace provided an invalid or unmapped buffer), the error is
propagated to the caller. However, is_pending is left set to true and
last_is_frozen is left updated.

Because userspace never received BR_FROZEN_BINDER, it will never send
BC_FREEZE_NOTIFICATION_DONE (which is the command that clears
is_pending). As a consequence, is_pending remains permanently true,
causing all future freeze state notifications for this listener to be
silently dropped in do_work(). Furthermore, clearing the listener via
BC_CLEAR_FREEZE_NOTIFICATION also requires !listener.is_pending to send
the clear completion message, permanently wedging the listener.

Fix this by rolling back freeze.is_pending and freeze.last_is_frozen to
their previous values if writing to userspace fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
 drivers/android/binder/freeze.rs | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d81..6224a971d7e 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -128,12 +128,23 @@ fn do_work(
             let mut state_info = BinderFrozenStateInfo::default();
             state_info.is_frozen = u32::from(is_frozen);
             state_info.cookie = freeze.cookie.0;
+            let prev_is_frozen = freeze.last_is_frozen;
             freeze.is_pending = true;
             freeze.last_is_frozen = Some(is_frozen);
             drop(node_refs);
 
-            writer.write_code(BR_FROZEN_BINDER)?;
-            writer.write_payload(&state_info)?;
+            let res = writer
+                .write_code(BR_FROZEN_BINDER)
+                .and_then(|()| writer.write_payload(&state_info));
+            if let Err(err) = res {
+                let mut node_refs = thread.process.node_refs.lock();
+                if let Some(mut freeze_entry) = node_refs.freeze_listeners.find_mut(&self.cookie) {
+                    let freeze = freeze_entry.get_mut();
+                    freeze.is_pending = false;
+                    freeze.last_is_frozen = prev_is_frozen;
+                }
+                return Err(err);
+            }
             // BR_FROZEN_BINDER notifications can cause transactions
             Ok(false)
         }
-- 
2.56.1
