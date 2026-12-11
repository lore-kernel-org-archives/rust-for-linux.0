Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994463;
	b=y02T+GzTRJGWeaB8rU6+ew0JPB+odek88gDF4MJmjof8tjJki5qv+uMhbETk/ZNZQaUs
	 sjwPMjSWKs7FSVFnV74/IhAABagchHlKWkusltlyRVTRpZLlJKGm9Oqm2VOo+fE37e2EX
	 3/2lSSpmxtqUvGPYOF8/CPQ7H6T8WdzwY3S7mP1Nak4K2e6tM0/7sdpfUhlnGaiDlsS2z
	 D/8wbkpYq6Cg/+zLvlkCwG9+As2UGm7+KKaYP8lhO++TFeaP/un1ukjae4cTqGv8nD/xj
	 yXbvDZK6FKdnR9YpIbXAvHRLL+5TzEfpBxMFitaSJicq7DOWuaEMG0ORN5W5smr4LIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
	b=JO+TDaVq2jCewgsrhJv/gUJ+SUpu2U8SGhuaS5xr7N+QMnhjghxbJZ20WVboPeOlQzvl
	 O/a+z+HsYC2R2CD8xxbqPpe84jPItC5K4GQ5shXqZjXqvXf1ouTb5I17b/oMVuq3jyI63
	 J/7pJJi1Qg6p3YIso2/2xQv4DjMFUjci55odA6yT7HvR6IDfacxlQCnVDMP9rSPGPhtRW
	 9EHDdn/YPtgKx5M+5sZv8nnnxQ+0r8DGHkcCHC5Squgc7R+ztEhKBf+WUJ+AAk0nevS+E
	 2h+IlGd6UAQvaI29eBBdSf0YTRuCZAMEQVqtyJxdYpoXWMXvtcC2SHKpmsVl6PIVsew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrrmR4o+;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD83606A325
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD83606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrrmR4o+
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f052ae3c86so4969575ad.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994462; x=1797599262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=jrrmR4o+VGvSsViEVdUXT7lemlfrsYSwmnNmWo5RL3TSGXmy9WQJy3aUaZNNyCFv82
         vtZdk5HY4fK8+KaoMn5reRptIxgNUfz6AmJKt1rvxHiy62kSnO4OlLlR5U2Vs7LLJlHO
         dkPvzoZ+S47eP+s1c6uhWwuevOhtTuTYmkcD6OWEP7ig0b28JK5r9SkyNo761c+/9fDh
         iCINB3J+tbLlXudpeRj7TdunJhAwCU2vxDjXtxk7pYc1i1f8IMJeUlmsQiMKZAqgsP03
         srIkkUPTacQOCHjvJ/SmlQ2ZlnQuVN3OZWRaHmRzd4a30bVaSA9FSL+NuaDadFcPi0vP
         2rkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994462; x=1797599262;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=0VUKswMKZed8C0yuNqRtFM6HjAi99TlyA08207bDVOGnkg4YeDxCga6Eri5J+cEMKN
         sEg3p0ODBVMRV0x/KhiMrBPxzjp+ZxXwYQclrmutWq+HpMGbpX5Fj1t/7z0XJnQj6e0r
         IJPdHEHtbuO73w5tJ5Yw5yZcTU+C54g49OnzS3feS//3S/oIo+37R9YwVeiPY2WYK7Ze
         FIWq6yjm+zs2QBPNfGcF4PbEakBkvAYxl7HDp1VKFjN9EGtx98GoVV6VnEvBTTOqsASi
         6VQmeYHiRuhOB+ggvfe3vkz/E8o7h2mU9FG+CBpRuITqgqeiYq/FQIFfpWxEwNItOLH3
         ydCQ==
X-Forwarded-Encrypted: i=1; AL+hErHK55vV2ru5ysnGHfilePZd2QVqkR95BXu4hw1x0sImtkD/cQTK9s/PSBV5wC3kFKYbF6J/jZuJroHvBQVOyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkDWgIJdSPk7/Lp+49MjxeOjOWzcwLXMxKZncwDgdHpOroeTx8
	4tn0dXl20YOue9ni/nw1NeKIxh8YxMr+z5enAA54BvQEjkRrztkHYKmF
X-Gm-Gg: AZFdTZcjd3edHHxHwCPUcDtXBsg7o1h07PaEvUz0ZbB5XmCbAviBTgMBvWHbFxW3vRB
	UZwoam9vHYuDxgbv3YDl119of38fAIqCbngqigtmhO7iA+ZKk6ODrrg+fmKEmXZPPrjNU1FC3+9
	QIhk88mxFF9gjcWDlg8Cj0KieoQ/2QsfAAPcfVDkIxk0e9Mts/G8mqjqbUyDu/bHSt/D5qas8HN
	43tukeoxDfP9D3cpnor+KxdVFVj0stcOUsCdMzx8O+u61RYCFV6lZquLgw+A4VKOPL1mrZR8BcO
	CJ4IOHp0hEL/OcXFbsQMaSc08McQeuMV9SfEugq1vPVlM5Yv5KS6wvMS1TmSChm+ZKknWwv4iXw
	JOkiyqNoNxNr4508Y9x0gsFw1rzd7IlhtUBtX0XFkiy6zNYddpGnuw1enLmgZFy4fak4IbRvdGO
	ywCzGPZpiSOmU0E6T57CSnuSNw+BHWLYUjWOlyngqxMo8od4Jjl0PCNXvXvzf13oQJIx1at49OM
	ZFSPb0zUPQNcRVz5XHZQFcjlMUyUuIxcyc441+Zg/Fmoh4PnFBoxXdop+G0nvJdrWDYQ+a6fiVJ
	2xFEWG35F5IUYxADfPUI/BPP02ZK9+s+AHdIpgyZjdVVEhOkLp94rnn+7ocFvJSpGqZkZgTJwXf
	j/52f/ANSqldZf1rjDu901kSeVA==
X-Received: by 2002:a17:902:e843:b0:2ea:8265:7320 with SMTP id d9443c01a7336-2f47bb0a78emr31740855ad.56.1796994462278;
        Fri, 11 Dec 2026 05:07:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ad693sm17922815ad.65.2026.12.11.05.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:41 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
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
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Fri, 11 Dec 2026 21:07:31 +0800
Message-ID: <20261211-binder-review-23-v1-1-49dbac49cc3c@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261211-binder-review-23-973632c84ea0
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

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0023
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..e8f93022437b 100644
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

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-23-973632c84ea0

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

