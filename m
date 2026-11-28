Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888588;
	b=QgCtYdMoom9QzhORQoRyqH7BGZbf/SZRFTaYFz0kWv9cDZ8t5Bu4F84e7dADKt1kj35N
	 ahMnOJFbubztBJbrjJ+CsFMzPB/bEG3ivfb3FjAFLDNYfiIiOE367QTdRqvsLsI595rH8
	 /G2IRIENZ2ORzAlQsjBC4bZYN7siA5Aoc1/aUhmyM8gSwSy1KBWWwPlWu/oeVt4Lp9Txg
	 CRTRQXM4AKidES2H9GiSWZoUdxKtE7iiBuelH4l92agxsMOxOm1jUrvxSadm9myIaOX6E
	 2ZYcsOQrLbIy0LYSUzgGU+uFeuVv2uTuSBnJOj8DJJ+ptknAj5s1lpAf+bIHpBwoS7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbfJJ64m2uYcIbUqAna92sxHB0qmYhOHZLzHP5ee04k=;
	b=NoEeNaJ7bxa6z8/d9eOAllpl5XWdZu8YdhJIcwHMRtsb09S1+PeMHfpI2FKKvvY12Z1p
	 NriuCosBTRqXx0W5JN1oxkhlxCGI10iEokbing2Bc/M/WFRL6DqdOM7kiZtXcW83WkbFX
	 v91kJXI3b38XuZllej+8+wMfmOM0zrP055VpTt8UjO9LsmG93Ap2EL8Q9OFJEF7wpXXyP
	 8UfcTrkw27iRzIx9wLtGkTwhPdw4WewqQqCS0+pGjTgxFrtOfmYHVvzDF4cZJLVcvdWzp
	 e2cbB/fTS8x89bsdOdIGL/y4AvXN6l0GLMPnerS1vWHVqrgWkOGFKcKZ30IWW0MXrmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr0u999r;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA33606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 17:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA33606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr0u999r
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3ae93a86008so4560850a91.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 09:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888587; x=1796493387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GbfJJ64m2uYcIbUqAna92sxHB0qmYhOHZLzHP5ee04k=;
        b=Zr0u999rFZ3u0VFFusvrXi3Mnu8q004jyEscz2Gnf3JmtOhzkzoVLCBk34JihX44uG
         mo/FaxEcw31trBiskLdDFIXysBjP013SGfeAMFYLWRGZQV2pZj0AVjG50zC362EFxi/M
         /XPMFyuAj2eQexXFKionPgA3XNOhWK/09LGGdVW6ylITOfXaVIx65gh9qOSdRwnQIgWa
         aC0nUHBcW3dDVU7kr5u6VKpIfHxerbrWfA7TxwZgN3DUIS0KHOzj17gRZRn6U2Dw+8f6
         Cu7zqyfpdjDZJtlMzlL8zNq8IGfKLC8cTf7FLzlQENT7ZvV87+36WCaBDAiYC3MGqOQu
         6qSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888587; x=1796493387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GbfJJ64m2uYcIbUqAna92sxHB0qmYhOHZLzHP5ee04k=;
        b=B+GAiBoAuMjbcB+9pRmeUWpuUyOwnVWdmly1LQgWttHc26HOZXqfsMPGzXGrt1RrR2
         8+7UQXhpISv7mp/e66om5Dpx8DkPdIIN0dp+q0C6gumfTB7tYpqWkYrOjHq6YrV/Ra1R
         rT2HtRlQKUlD0oPbYJjspAY+GCeTC0OTxyAu0xUSk9C1hZR/oqMWU8SAARGRNe54XBre
         zIU4H1RgyTcBwP/t+zIgWkgfmrSZ0ZsVKUtUhXbSkBLA20nNA+o7+MOYa10YtjyA7l5L
         ebIMvSS0Cx0FbolXrtuwn2dTA+6YXozLtnmPELk4K6iWxOmmGpePCoHa+S5DyOsAkZn5
         YPvA==
X-Forwarded-Encrypted: i=1; AL+hErH+/nlHLWsOmpF/FRIYkzaGt6UIyNuNDrOHcYmFIJg/DVNNjFeG/0FngnCBPgbvZ9nHSdO/oq+mucdQJ8Pxpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4MDVAFNDtiyUFY+PfqVEgWeG9LM55vk4UD46wfJ4DRgPJKhTt
	CqaBYBRqKN2yUPFoBnqQIDHss4zmXPa9C6PdSX9VmTfVYgt+YqeH1f54
X-Gm-Gg: AZFdTZeAyOMXwDLAGQxfB6iISxsUjyQCSwLQoNzpOHR97whrJ65TQhzty5/Jez2rJ4D
	FZZ3Zq/15JlQjbXRp54Qk0zQpJrbPiJhAV3Fd5dUqax+fdfC9kIb2wswD4AzMYuCfq2rKZqvOXl
	fAO4YevDUsOH6QREjaLgIFUbKj6FTx1IUBJWColAHTiBE4XCEYBZD/1gW4nDcH3Hq31ruPceDPI
	u57mvKx1QryfIIEFNwTvIK1eij40OTcgWQQeh51iLDZ7P3G+bANRIKqDb6bO096xe+CPGBe6K8b
	JF3AVZGZLJOK7q9aX6uD3LUuxcdanJJVKH9VGYyivb3Jmff7R4fxEanLwg7gBZ6Z04fsQWxdMMP
	p0Dxc2UXeDwzJtowLbGsxt0OQwiHfLX+uMWI8Z6R1ER0hWGIZqdflmH1JSk1AC7X+GExj5uhARh
	bBRwCL9nLKJsRqSLHoAnTuzjiWFdREFyBWVqdBtfXIMlZvB4DMe4SmEEgr8WStqiEbuCsIXMuQ1
	Glz8W+6S235f5Skf+bJYzdjT6M+IV39PnKWqgcqHamZc3v/i1UiELSuRHDRZMmVh2YfuOvawCSg
	IC5hu/zq0yqUobizzdaslidruCS4l++xBx613lCQzLwBicW3hd0h+199MFzS
X-Received: by 2002:a17:90b:288e:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b41c85284amr27814271a91.3.1795888586715;
        Sat, 28 Nov 2026 09:56:26 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm47020780a91.12.2026.11.28.09.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:56:26 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v2] rust_binder: rollback freeze listener state on BR_FROZEN_BINDER write failure
Date: Sat, 28 Nov 2026 23:26:08 +0530
Message-ID: <20261128175608.27768-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128154334.145399-1-adhyanshverma2010@gmail.com>
References: <20261128154334.145399-1-adhyanshverma2010@gmail.com>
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
propagated to the caller. However, is_pending was left set to true and
last_is_frozen was left updated.

Because userspace never received BR_FROZEN_BINDER, it will never send
BC_FREEZE_NOTIFICATION_DONE (which is the command that clears
is_pending). As a consequence, is_pending remains permanently true,
causing all future freeze state notifications for this listener to be
silently dropped in do_work(). Furthermore, clearing the listener via
BC_CLEAR_FREEZE_NOTIFICATION also requires !listener.is_pending to send
the clear completion message, permanently wedging the listener.

Fix this by handling write errors in FreezeMessage::do_work():
- Reset freeze.is_pending to false under lock.
- If the listener was not concurrently marked as is_clearing, roll back
  freeze.last_is_frozen to its previous value.
- Re-queue the FreezeMessage work item to thread.process.push_work() so
  that the notification or pending clear can be retried on the next read.
- Propagate the error back to the caller.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
v1 -> v2:
- Re-queue failed FreezeMessage to process work queue via push_work()
- Avoid race with concurrent BC_CLEAR_FREEZE_NOTIFICATION: only revert
  last_is_frozen if !freeze.is_clearing, while resetting is_pending to
  false so that requeued do_work() can deliver pending clear completion

 drivers/android/binder/freeze.rs | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d81..b725c58ccd8 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -128,12 +128,37 @@ fn do_work(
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
+                let should_requeue = {
+                    let mut node_refs = thread.process.node_refs.lock();
+                    if let Some(mut freeze_entry) =
+                        node_refs.freeze_listeners.find_mut(&self.cookie)
+                    {
+                        let freeze = freeze_entry.get_mut();
+                        freeze.is_pending = false;
+                        if !freeze.is_clearing {
+                            freeze.last_is_frozen = prev_is_frozen;
+                        }
+                        true
+                    } else {
+                        false
+                    }
+                };
+                if should_requeue {
+                    if let Some(msg) = Arc::into_unique_or_drop(self).map(ListArc::from) {
+                        let _ = thread.process.push_work(msg);
+                    }
+                }
+                return Err(err);
+            }
             // BR_FROZEN_BINDER notifications can cause transactions
             Ok(false)
         }
-- 
2.56.1
