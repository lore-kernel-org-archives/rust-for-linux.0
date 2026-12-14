Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259428;
	b=bQhlE0uBtfUKMhBIJM1h7ZvJRAVyrC5L+QnFzxQ/LaXFlqontthpNwPSG0YsHHF8lKHL
	 F0nMtFUGzxt4bY6wvZJYqbUG3oQxPF36wwTFBlE/WAelNlHGxWJH+O1y8JClL2IknnKCN
	 teoXcZT+4krEV1xpktLbS8RtLverJPOdqmd6yBFXN9xrO2GhPIF4RMOF2mksC4XQ2i4LB
	 TpUT7ZnFDsr8Gjy3+9tqJVrKAet3AopuWvr7YSANlsOmDQrRK9qvw1obLtjt9n35RRFl7
	 bYC30YTIhglGzTHbKLPcz2BgA/DvIu7/UavF5SyZx7Pztj97C4+lGTPbbjEcEa7wJkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
	b=FVJqjxjFN2s7Q5FZGWYreOuhs+qBe/0BouRv1qX0gu45xN8bQgfYPdlMm99aSA4YbbsJ
	 0dgRmyqpVXcLejiqJQqG7j2nsDfX/r5eSvV+kWXz710WPA9mvHx9z3caKZ0nqEL2xrTxd
	 8R2aSwla2JKcfqHCQyElhrpDLSEE9iepbbKNT+zzG6EkZaTzBFhTC4HO12veO3h5T+hpQ
	 x/W8BiMPuC1XCplNXxlE/qkjQP1tXMLrH6c9+au8sCpagyoQwOFsKmSNZJKD6FYC7hfBV
	 0/NS27qCr1vpJ/ennUqYTgUmZLCWJ90hszH2WQ6Pu4PtS2LhDSB1M4KJVM+SbCLU/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UDk50i8/";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36556606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36556606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDk50i8/
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9052c9fb9so787781a91.3
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259428; x=1797864228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
        b=UDk50i8/sIuKEMrBF5l2avZF/RbNLAnJKFIXaZrQ2Uwm07oTJlnXOVsVSaLmU2hGN2
         e43LMxmEwOaQIYSHIMkhKUK7rCvSJNiNmJWTdMjbnk7Ol/E2nDVyb/ww2Qw08MGGJFbS
         kuc/TTQ3osY94odljPcKBs1lusDKVBnt23tkbEViYHyC8OPcBxobv/7N0X8I6YV9s8g4
         SbjNtCLZZa4cYLrICONAjCf5cxK79o7slsGvQ0cRg5CHU7CXzlMEmJpmTE/zXKK+i0zP
         93rMVbQwBSYeuBRQToDvLihzyYHKpPy6HEGGjlDcYbhnL/7I8XFKQYD2/97seMDdRaZV
         rOgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259428; x=1797864228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uooghs8jJErgWQINRi84ym5Z/hpSXOaw6C3nJVOfJwk=;
        b=uDUTywpyvRW0YJ+aKd0SfrRLawLQ+DIf+xqAskXyio15NioETPPdT7S/1AcLdTuP4v
         Cx7eT69ErHAqpZFdxZMiEGpnDkUbs9/+vM7mgSpK31S4N6VeSEeRCkW2Jp20feYEf2DP
         ++GwH/wzTcz1s8gghLT1JnB8+IG/sAmQs5aaOO3y72F4LbvcXMd1EI+dEZrIzhNt6vwz
         OB/ttMEGXGcmLTV8bUTlCTEt6LKI7gAdlqEQZpDIEy/R+ursWV8u5Z2pqw+ZusozJnoN
         k8gNLlJBrR9kRtQpcCHfQXnHZy4f3g0r4dFskdRl22Hh7iGm8kV9G4hG1DQFnzqYlJM+
         fFzQ==
X-Forwarded-Encrypted: i=1; AL+hErFjFZEL2mwm/M9V8jC119qklpwxIRAziSUMJnYisL/UeRAeRCqsbFuI4RZmgDsPoae4W/9QVKPFEw4ncm66ZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkM4z8sF+h239OHqaSwBb0guqqA2xyvAxlju0NtU8iH1Q+vc49
	Q9k+PnsMLyME7RxAdoFSN/GRS4kYbim/NZxOITEUrIKI/RxxOK8lA4JI
X-Gm-Gg: AZFdTZcP6HZuboKXej8kW7mHTFlJ/VQ98EYy3LX3ZY5kzs0FhMCRniNPs+3EbE1+4s7
	gfN63whUnZNC1ivEKVDe8yAnToIjN9TzN1iZWRNFpyU3e/uVj2UnvYypwixA9crttCgS2HKH3aa
	PWfWHUwVAcv+6V/4P/mvJJXRFozC5enmaMFVYorRAt0OjGynV1whwic6tPiik05WBpdrpISyTkn
	70u7/JmmFk6fJU1+Jjb83nHePvLf4Xvr3k4LqgVIRUM2/HRMHlOAG3t36ZVAGWeftJ++5Zq7cxb
	0kcS4noIOXkevLy7WZXFTTXfh5WkGqztMtyTckT6P8LEtUSOUYT7Ni82V2Vh73o+gg17dRuD5Hz
	y7L7FZVMtFEAWkQCojgpmsFBsiyfTI3IetX7TSdZHHWJRI3PSXWVLP6qqXDefkcF2AYZdhuURUf
	A9yOGz7aFT84la76sv3J7Y6xACM971FTQrJovYRXgNdyXEwMRlwchlJj2lqfa+AvDCQ1GoeUNSO
	OlHK9iq+R7uwBZBGjF3dQ3BQWyPGai4Wzo4pnCeBr4YXxmD7XVzAyHf5H7irhtuBu7FkYzipAvE
	zU/cCDZ4pv8L7IC5aIkBvrmii0xRtYWgl9PteeXAvZwNabAXV3AGE3cAXJYRFg2VMcuadb6OTsp
	3PPfSM+Nu9zJLZwgFY8gDcEYv7g==
X-Received: by 2002:a17:90a:f945:b0:3ab:be66:ddbe with SMTP id 98e67ed59e1d1-3b8e0628a75mr5478509a91.28.1797259427498;
        Mon, 14 Dec 2026 06:43:47 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:47 -0800 (PST)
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
Subject: [PATCH 4/4] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Mon, 14 Dec 2026 22:42:31 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-4-e9727a54c222@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

