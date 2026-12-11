Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995655;
	b=g//g+y3gKahDiFQaLseb4L20pAZDGhSWhZ81gAvgrb9CslFLD1jmYszPBTLY1TiOSPww
	 OrK5tfYsuvWWdZaOzYje1wOXWQk1Pk0XdW4DWWPZheW2QxRv+bT832FbVkZzVF2dPsTiG
	 8fQn3Vv0mneCKUBdw2lN+Lnw9LBzSVk3jyvuRZAuDOIeHBf6VpRbxj/bUqsetfR5TRjCC
	 IoQMPKqhNOYNswn5Wgq7vXhe/1t1ctJbCxSRxuP9+s/cD2GnjtwExbOaDnWcOKk78iRXH
	 CatnYEpYa95a10UWbOkh40+adnCtIuFLscqNOntbm6wyTHAVClniisyGNLiZzbTeItQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
	b=UQk0qGz6qOnkLHeWLor9VCZrmP1opWDJXpdR2i4XUOgEaPdcGFxpwOVmyl0LnzF+aEMV
	 sY2eZ3ljk3GIUGx29H6YjdfHfPdrcKSfDQU4vpdZhjphBQMM18vgIIXdTl3qRBUm01mWP
	 zN+34itC1JUJMmrYTUCIHHl1sbc00dt4xPwy/AQPUFaRbZL9BCz29Fn83qqkRQXmI9GMm
	 qLN6MCAhh4Ddqo1K1owF5Pjpug87M8mst1pZBGP2ZFpU3zjdZajeyaZ8Z7QtU+YewRAF9
	 +OrVyjabBYg4vJ62zgdBG0BG5bf4/+aRSUOpgmWvmgltlY7qxA95u+UurHFWJt3LgNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBijz6Qy;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ED7606A32E
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ED7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBijz6Qy
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4915ba023d4so497045f8f.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995654; x=1797600454; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
        b=BBijz6QyQTa8EVTrCro+5z5CMEo3MWNiqrVwgmPPTDwYlfRVLV5SN7tpnnW3a4nGSj
         326bmDjzDmml9qyPKY8zJPBCKpbh7J9+GuNnOU5TuaLnqNm49vpkrdbDSqPEHM8HA0Su
         fFcmFXku6ilQ3iGqKwlr8QTIbdYgsk4wpif7lm/fKolWgN7gWUO+sInUyjRNt6WlrPPe
         m1XaEse7C9VY2Yb1YbXNqEyqhKxzGIMAykOHP4cM5J+de0x5zYaXr6aOeJ1xTdI5op8w
         dG+PScxTQmkNY6cDx9tr13tgiK8wELj+1qfYunnTydqWqX7JufaKggczfVb99C1VLja1
         Nz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995654; x=1797600454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
        b=e2ktSO6ZvjcyBfB42cn6pHb088O854w4mxbMdaYm1DIqrbl2Cd1lWF2j/tkCVbBP8S
         lmXrj9v9z1deOABwhw/CY/luh2XLNo03kqYc4Eq9m9mr8BPYKh6wBfeqP2V5+t6vUSma
         FLBOqmY86M8doMilopg2S++9dgttSNXHj6oaapeGRD5Lkf3CdVcz0oiQc0985J9iEL6H
         4AJCp6PBamAVcHinqHJsOd16/wuXZKGPlS3SYZgOYj5YTANqUVjxmcuILY7ORszUlGlz
         NtX+f4wZoXFxcyNp2cwBn7t3pF7nH9hR81AnsdNhEkMfVGd1myWaxfjHQm0GsG4L0HR0
         t6OA==
X-Forwarded-Encrypted: i=1; AL+hErHVHxs39jqEwTwqgIhUX0kTIGBlJt7zGTI8i5EQik3G1TZJduOFFjyNMjJZHgs9yANjc6UL8PWNpCjM/UUYhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyCJb065HWDWgC5jk3wPi6SPHAxKdxJTLugb4QbyvKj6slp/NF
	4bCSRHVBjh3L2hWukx0IqTr4PYJqgQ9uBoV1kK9BMi+V+0Uxg3xZmX62wKyd/nfTdMnzSy+27qJ
	NGvJkrM/XIkDiXqzxXA==
X-Received: from wrxp17.prod.google.com ([2002:a05:6000:191:b0:48f:bf6b:c658])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:45d3:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4e33fcb9ea8mr2977098f8f.31.1796995653307;
 Fri, 11 Dec 2026 05:27:33 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:20 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1874; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=W6DCCgyJv10U2MSr8Lezm8L1RaoLDcj9ER5gqvIJX0M=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/pA2+HwpHKGx3BCrJSR5HcOXMs1GXIek8S/B
 a9jQeZjoUeJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6QAAKCRAEWL7uWMY5
 RqABD/0SJn2dkApFEHiYhhheive2CUqhVMAa8BSiupkBGuzTVg+q000LrTaVjm/FNF/b7j76qfr
 dPabCqPi5G/LmeGwJTN3ZdrkjPLkWzIiInTO1Q5AvIlJ4kNO+lHN261pcOfrb542JLNygqWVwfq
 03D69NH4P1N/5sDJvpvSQswGENScezx43ifTmgEnpRMXdjz//Sg2mrghotJrMVM3MhvZo41yK0H
 iDaC2vLt9v23cdr9q7zbDHdCkUjVsODDFwQHiVJZOvRW9Mv9bf3q2JlByMgACPLG7sIYEzAhy2L
 sJTZIobCqw/mkuPVFypDGpa5c4e/2r0zN1k/Uo/Y7oJv7IoEFka4z/V6vI+qTwtgf6EUQ2KxgnJ
 99K03KPT7n/1AtTrs2RORaNThQndinvM+RQwh0/cMGOmXqyXhIbupibCeZuXHBYxeENUSCfFrju
 ZDZAUFvYnoZPvYuoFewJ+arXmEQgF6admT9VIzRW8TGZileKY8b70eUxd7DXZ2m5Zos1UAjxwfB
 BsigcBwk7MKrCKUcuAgrwb4pKfvsTEwVtePiiYf3y+LrkuyuhOW+wG/DrxyTTlbeIk1NthISWsC
 9arUhvW7qCnZ+KorMe6lObIpZc62k1w19QHDn7IE6IPzDwHXg239Ju8x6wxFaRk8/Sy1KCf3Ge9 k6WbpD4NOrCNXAw==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-2-c9f03cb01d5b@google.com>
Subject: [PATCH v5 2/5] rust: workqueue: restrict delayed work to global wqs
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

When a workqueue is shut down, delayed work that is pending but not
scheduled does not get properly cleaned up, so it's not safe to use
`enqueue_delayed` on a workqueue that might be destroyed. To fix this,
restricted `enqueue_delayed` to static queues.

This may be fixed in the future by an approach along the lines of [1].

Cc: stable@vger.kernel.org
Fixes: 7c098cd5eaae ("workqueue: rust: add delayed work items")
Reviewed-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Link: https://lore.kernel.org/r/20250423-destroy-workqueue-flush-v1-1-3d74820780a5@google.com [1]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/workqueue.rs | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index f7072dbbdf81..9baa28de87cd 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -302,8 +302,15 @@ pub fn enqueue<W, const ID: u64>(&self, w: W) -> W::EnqueueOutput
     ///
     /// This may fail if the work item is already enqueued in a workqueue.
     ///
+    /// This is only valid for global workqueues (with static lifetimes) because those are the only
+    /// ones that outlive all possible delayed work items.
+    ///
     /// The work item will be submitted using `WORK_CPU_UNBOUND`.
-    pub fn enqueue_delayed<W, const ID: u64>(&self, w: W, delay: Jiffies) -> W::EnqueueOutput
+    pub fn enqueue_delayed<W, const ID: u64>(
+        &'static self,
+        w: W,
+        delay: Jiffies,
+    ) -> W::EnqueueOutput
     where
         W: RawDelayedWorkItem<ID> + Send + 'static,
     {

-- 
2.56.1.987.g2ec0ab4260-goog

