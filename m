Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474140;
	b=v+HkgvoAM5mC/Gro+hiUwaJQXdub6+iVlCAFNvn9HwX8yBBhGddKibXYVzqhdz8h2Tzi
	 Kr44r0RfQq8O1KSQIjrEnoFmcldIMBEZmkEZBzuHWmpzNIvyTXVhI6tMWlv5xcKnJoI/I
	 MX3XlIk5JAeDYBIuq2q3qNqaYfYLErGClEr71jCXeB5ucityrTpC4iSvjHUl40qUaztjd
	 B/pD74Xg8J3NuR7LfG/EWxs+B4AwxCZ7QSUMtF/Q8RzHrPx8s4YqplA/utEKPL7Iybas7
	 +ldelGkEGARETOM4PHls4x1IElLCWJfgYrgPM3Y1Us/7dg0lTGAP858ktW9JoWVhJAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
	b=lMGdSvzB5YyDWRVqOLhd1WGMX3AT5SGI1S4n/PuAH61AVFrgTM7oNDRuRP9zGmd+kDaW
	 qiMqN8hazvmQDDuItrob9o9E6DutatP/hyLrH5AnvoAzRk11m7v/SKhwDv+6I4amYyo0R
	 FVF/znV041dObd+918DKzFeDcJ7IalGwJdlIj+krdk8l+LTct9y0lgEqufjfOxiPMA6Bw
	 k7lwUP1y9REk+pi1y+AiiI5ZWAymJ64L3bB64unEBfVyrwr73GnmkIJGM3vxV110YHq9k
	 kc7bEoaiygh5Yxdu1WyRO1o+uQ5MIlUTQFoGoWhSOCaspyBSlWuLii2j9BDhoq+Hw4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h63rolaS;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716D5606A320
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 02:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h63rolaS
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so69955a12.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 18:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474140; x=1798078940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
        b=h63rolaSijLaLFR4kvPzlMFbqBk3RVX5qbgRRO04xbOddNJpejwbIW9WrFn7hcWFpW
         uv8eOcy3GEOubnhx9Z46nfdWrAl86dS+FUHEgvVx46A2E2spdJ1Nk7gFDE+Yd7eGVkBR
         RubuSrvvSiFe1cU+YzBGxNJo4rSfUmKSZ9/pYi0uKo824HAJCROrNECtCBbtJ1WJDtO0
         FM5yi59XV08AdywZi4ADYPIokX40hojLqqrl1qp2/c3pEYF+H+SdyUlLCkBdLx9e0RWZ
         lejMGprJ7Z/GbJFitQBGNZ51Y9fa5gLCG/tbM2339HCLR9eDFKsdqOmcuBKLD0YzK2fc
         QHbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474140; x=1798078940;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7d2b/Wsw4K3uX7S5E1M+ywLkLw+sS4jEQiittJn+eA=;
        b=OHiy684Oolt19Nxr3G22VrmwMrZJqYh/p1yh04Y64eId2Pyt2S7PTTIUTnRSsQ6aLR
         KvVRdrbQ3akqh9kcWrJ7mAn/7P/m7cEmSHBsw6LbmyjbCManLFpXlY5/dmUxzDurJtdz
         NzCAhLoMP3bowZWd5SSfOERsCsIrzpSgUtH1uCgG6vGXiX73bENbqh+FXsA2WXIbevJ2
         INu77yxU3d7ZKq1b0XS1ZorhbYYChMfNQQxgFfmCBCMt1yJmTdLiumsAnliXd69mygh/
         DbZ61fzFopmxeyWEQd0HGS/TQcWmTFur49nW4dX7gYPxDTF1KUTPIHKBg8tlOrQjV6zU
         +aWw==
X-Forwarded-Encrypted: i=1; AL+hErFBlVCijQnFLTV0FM+w8xd+nPf0HV+RmfZZZaUtmmOaJ6IrhrhwiiWSRnUL9CHSIDbYoHAJK1V+6JFqhtIGnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJoc2DHK4INNcUaitQ3ta7Bx0ZUAUKBP1DrzzAsDbrftJZjPm3
	p+9QEcGdefCJfqDwsOlagGofHu1ZwGpBuwM2YXCCgcfU3pZ+PoHv3fxs
X-Gm-Gg: AZFdTZfgl5+eMSW1omoDlY7W8lbRxWkj+tejUxfvx7Sy87WUzb/N07KmpEp7SxjMPFt
	88CBfAIbvwuyGPqUcggkXmP0imeP27Tgc/lQ/IBQ8pFmKy7MsWJvM9yQkjah0/j9bUJkOU/s+TP
	YP2eaj9cvCQDijJS7y7NGiWq/CYH+2pRLzUvLZ0Rde4q+1OGVc3kGdHHg1exOsn2ljvQhlDgIS5
	CEPrAQbNT0uoKsu7sTtvHHdAwLmCDnPgURTuWq1EL5kRnH7MbheRl5h5amCn3bOlI0ENMsjRnmd
	NpaZchnSeu69kOCn6cp4pO0h8b94cxzwuZbtVdpmzQVjyQdLjgSCxmou5oWuCZ2W4n9+PPmuagY
	a6doR9xPyTSbKC3pt6R3yr0kIY79VBfesmKSfvZx/kr9jtrj0NrIAvlAolgLPnzP+/t1pNhm+/S
	ZMV+sEFxmaDB45g+nApGGAiheiAppDWS0HFWRKC9DJoGwCu/uMt9aq6eZ4+S94he4sF9GHGSyY7
	gjUgF1+ivr7VlWtuinrpQWnXjUtAnUgt1Wiy8CcksXLb0JIpv6Zy67wJzqr8IXweXwzKpvcAnte
	qQ+bGpl8fiNkcT3ItVdV33MkJPZZ6FTzitwp1mBURk+TB+kbTIFVZCv7O1Ra/DS64mN/yBn9nmR
	qg4clDwmps6dbsz+E5RbpFzjS99l133Ks1RgqHXr87WJ7VsE=
X-Received: by 2002:a05:6a21:ed0d:b0:3f9:b55e:10bb with SMTP id adf61e73a8af0-429eb5984ecmr452354637.87.1797474139725;
        Wed, 16 Dec 2026 18:22:19 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:22:19 -0800 (PST)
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
Subject: [PATCH v2 4/4] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Thu, 17 Dec 2026 10:20:16 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

