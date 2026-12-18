Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582736;
	b=HLsJCLyGz53kE3M9vTvKyQhxd3qDBBRJhSuA+fvRX+dPjkqENOnfx9W+wKyvqaBPVCyB
	 fQA5lfUXpHd9wX/W9/F+MjR8MGdy5YP5HCAa4ZzEXU0qhSodTv+uvvY+Df5weOwlFJWEn
	 8Vd6+Wbhdyfu6jOBry08HUd6s5EZeCmFlnvyzw1uc0yeqhvAjHC9rt/jjVI9z3f/lmMMv
	 rxsR2Bl5HbmctQ6T5nzw/Rv4ALOW5EguRLoun5ksWc0cRjKJTQBBgVEqVJp2slvKLtML2
	 da0elggtYzEw5Eh0VMgm2JA/h8Mdl/FlAzVOkSuEQdaC//y6NFt7rMTZqI1gFf1aT5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
	b=x+eYdMCqFGJuFEhSfdOloPFy/Z64CcPdVQajEbWJ8xJZT6o011Rl2XAZ9tX7Bv4triBi
	 CeUyk/sA+nId9Oh1MgwgOLkANL831Zb9d5m+I1ZVpS4FRyZ4eRfMvWX+uqhH2JkxewhnO
	 AM7aQP+UOrCl/2zBpHqrbXR2PwtqzqSFX45/Ei0MLy/oQDrMG0cBqTbNp4/9h6aC6mF9h
	 mV/IP2+9cZ52MkEODsCPKVpFeqARcJ37jOQx/Wf5DoJef8hEyspRoIDUpqS8ks7rdGY84
	 PjayTV2EtNPuPXut0KxKK2UQXf8cJrj+mDWLX/VS0SmVmHOAL4CMKhIKeTbOHNVoRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaoPSyw3;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB48E606A331
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 08:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB48E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaoPSyw3
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1219410a12.2
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 00:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582735; x=1798187535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
        b=XaoPSyw3fioIwsF9rMTQqJ6+a8dwCQsnngjuFtibRi/mFCkzxT3eRh0FHZk/tIncq8
         2SuM72Tl+zWnHo5MsRy9XzDkvF4M37n+fLLYcL98AJTZebftawc0FEN2uVLoXJNgFo/q
         2VnNr1L+wcAnQWY2NLByfF6idyuKe9RWa6eSvOdtlzPvubKUM42guZobBZifwA3kl9RV
         o+GFVvoza5oOQiXpC2vjKKQ4kTH7ibwFpaAo9p9MUoQ7C65b8rCd5D3AqtcQuaw8CFKI
         ZBzwoz+TFhBWAvPsf+yqMdNgc7p+d/tI0k6s/L9YNT5IulrDsZDAppRPKpO9kfD3o7Gl
         ecKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582735; x=1798187535;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tn3FVqKe/yKIhv5/FqLZTILdsmjosLVe5Z0M3qQD2pc=;
        b=rPLM/5OSOTdRlJGTE6Vb32li94d/Ot4waAddyDtJehpolY4MPDByGAVHTq9AjdYjCg
         sTl6lgjRkcBH7RkOenDtspTZGEI1BCgvWPt8dRGeIds00xwniqwNsAIT7FCNH30bO1Gu
         lNPuwCuVi1iuROdt9tJObcqSRk4/Q6WLfVkR3rM9rrxwAbsZV/dcAS8AimK3KhBkXrVF
         RTRytz2+xXOQSPUjMmOgrCyreX2wZlu3T+eN12g3PKf8taZ2McToqvdgscmc28ej48fQ
         geSOWSQyPiZ1DbEAWGVwhIE1+DgFBfrAsRr81jl2x5gXrRD277I/RNnnIu0tU6MpFfXC
         dsnA==
X-Forwarded-Encrypted: i=1; AL+hErFXT/Bi9e+8LcxHeBU1AnFrqoYCl5+SJ1guKx467yT1RWj7aZJtm0pTT9J6ITdlFbqQIXETxLms0cBIkse9TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQUJOBBUqvQnBKhnmW1S4kr2bUk68qIrNjNZA10JTgPwFLQ1vk
	WdfxM78bmfaY72osZBgp9Q/0QbgFvzsQ5+vLv6B03jHEB8blirELHJGa
X-Gm-Gg: AZFdTZf3RUCROPX6rnaImhkGcH6Nihc1szwp2ij48BkjuKxYH1fEXDD57E6adfBD1YO
	MIF2KZDEggVf/CpKilyrWWNbQlXFAnZOcP0NG54iYRUZHUkYuBmUZhbjCjZCRnCuQSRqlrIvuhL
	m9x0MMS4fvMLAIZZGM+VIs1tlKHiUbiaVOzpQvRGm0hK8gvy6Hw8xa9Pxa1TJM7rtSaSBnt/YMT
	fhOEo6/kA7AqD7zOBqLSvoAhbRrz/z8dnXRb6yhxigpPKjt5iwP2LLn1kaT3GMkFaxXzRSK7Be5
	rHT/rGye54T6rtr4clvmr7pgDzzZg4pRWXTRqp8iqyge7PF8EhsFjUSXxTa+oQ937+dK5L+RDxD
	9xn96VY2noGUFKAFUf6S41RAUs9C5/Y9igZpxYEEX2i3BlwIGahYparEWKJkDiMEW1CqgxNHRza
	KiiFWzoeVW0jZ3u8H2AI1ZWp/Os+NIpGBmQGAk6YSJY+zr2qIF3lumbnYoT8mbbNwzacm64g3+r
	+zUfn3PtuKOpnqYgoe3VWi+oCrGZo78xdY8TszhUIwTL+aT+cGTvCUXT+FqIxKhWLqnWn5R+xsL
	gff5kXjcxOjkoLbsdSLlrHb/KwOINrsS+Z2H5DemkB9SDaxXQOPyt6gzO2vKbFK4xL+y0pVtXot
	c+vyMdt10diY2LRBIM4Yq9Km8+33HUttkwayIUnE4LBF2G3g=
X-Received: by 2002:a17:90a:f16:b0:3b9:85c5:9ad9 with SMTP id 98e67ed59e1d1-3b985c59b2bmr1736510a91.25.1797582734710;
        Fri, 18 Dec 2026 00:32:14 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Fri, 18 Dec 2026 16:29:36 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-3-512a2b726c6b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
References: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder reports EINVAL when a reply has no matching transaction or
when a synchronous transaction encounters an inconsistent transaction
stack. C Binder reports EPROTO for these protocol violations, which is
visible through BINDER_GET_EXTENDED_ERROR.

Use EPROTO for the corresponding stack checks in
pop_transaction_to_reply(), top_of_transaction_stack(),
transaction_inner() and reply_inner().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 71cad241acb4..141a65a11856 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -367,10 +367,10 @@ fn push_work_deferred(&mut self, work: DLArc<dyn DeliverToRead>) {
     ///
     /// The `thread` parameter should be the thread containing this `ThreadInner`.
     fn pop_transaction_to_reply(&mut self, thread: &Thread) -> Result<DArc<Transaction>> {
-        let transaction = self.current_transaction.take().ok_or(EINVAL)?;
+        let transaction = self.current_transaction.take().ok_or(EPROTO)?;
         if core::ptr::eq(thread, transaction.from.as_ref()) {
             self.current_transaction = Some(transaction);
-            return Err(EINVAL);
+            return Err(EPROTO);
         }
         // Find a new current transaction for this thread.
         self.current_transaction = transaction.find_from(thread).cloned();
@@ -1271,7 +1271,7 @@ fn top_of_transaction_stack(&self) -> Result<Option<DArc<Transaction>>> {
         if let Some(cur) = &inner.current_transaction {
             if core::ptr::eq(self, cur.from.as_ref()) {
                 pr_warn_ratelimited!("got new transaction with bad transaction stack\n");
-                return Err(EINVAL);
+                return Err(EPROTO);
             }
             Ok(Some(cur.clone()))
         } else {
@@ -1405,7 +1405,7 @@ fn transaction_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResu
             let mut inner = self.inner.lock();
             if !transaction.is_stacked_on(&inner.current_transaction) {
                 binder_debug!(UserError, "got new transaction with bad transaction stack");
-                return Err(EINVAL.into());
+                return Err(EPROTO.into());
             }
             inner.current_transaction = Some(transaction.clone_arc());
             // We push the completion as a deferred work so that we wait for the reply before
@@ -1439,7 +1439,7 @@ fn reply_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResult {
                 UserError,
                 "got reply transaction with bad transaction stack"
             );
-            return Err(EINVAL.into());
+            return Err(EPROTO.into());
         }
 
         info.to_tid = orig.from.id;

-- 
2.43.0

