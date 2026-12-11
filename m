Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995657;
	b=x1FsuVRORNew+rxRatNOICyEmGMBaadUOzr01NVR+GD9J+5Z+TfdMyUhi0RghrVuwlyj
	 zMYQCYAq2Aq/hzOWdgbv1Y6pJuiArHKjVRvhq0vG7JgJ2xDWKMAFpWVgWvSfmOKDgq/uW
	 bIig/gNHjB+yzNFkOG/BMSb+b/djhAcuS/zi7pAk9czAYVDCLv7UH0NABtHTlyTYeUSXO
	 P2K4z6GBFJmf/2WJpF+p1L8TmVy5l/lnw64Yy2WVrf2ZuAKlN3JNG0OC3JE1Eg9Pm6dC6
	 tcmCIsrH0qOQKN5wzTZRKGI+62w6Kt6bv0NLoO++ukG/Cs85Esf2VhYs/CVrs9mhA5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3WIR5YBXbPqxsqPrjsl9owkYobPoqo08hzorquGfPgY=;
	b=l7zArWfC3CjOMZ+TNr03nsz5q/Uue1IHjpehH+RMpCdaaQyoistrZUcYxodP/S5VyVs0
	 y5W7KCkzd8YZDtCAJ2YAXYPbr/p1KkU1qgh0gBxlNdYH+Ac4L/0dhALhbdpIvxxsMC0Oc
	 5TIdnDiJmkNd4RbDxC+uenusXtnp7ucgjywfj58evOV8mfv8a2q1BqK8cGxwjGb2GJt+p
	 YKkpygE5jmy/XzdYHn5+mNybzYc6NyYgJWDRbzT7ak2E8lh0XNW8tTGVWd+JHwdnAFznm
	 fILZ0xLITkEQ7qmBbz7zkEfTPnMr3dSnZYv9Z+Xc5eM/WFxAv9Gr9PTKV/fggFQOC2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LckEwSdg;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B25606A6BB
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B25606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LckEwSdg
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso536474f8f.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995655; x=1797600455; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WIR5YBXbPqxsqPrjsl9owkYobPoqo08hzorquGfPgY=;
        b=LckEwSdgwgv57dBa5gNX1HlIl1al9exvw//9vZCagm5rRR3S/ZZmq+NNmkDNqE69cq
         nnOYmGjB5OBABnUMFjAOmqvFQCZEbNUzAwlREOvrIDLYElquaSoGoXdZo4v2d1XF5LRG
         LPu5FPGMscrEFGOxgCdizKKY/gmDb8x+AgrBfvlbbbLple7kNdNT9cF7D6ciH/yn+gRK
         BIlUq0JM4WudDSAvbI33Fm2UOp7kPKWTVI0i89so5T3oh6tKrxkQAy7z4ad/2Br6+t1u
         l5sOw8GfHwoUOr3mMf17aN0MqTTnxOnN6IY7tvfzQePgsEEnJwwXWO9kDw7+3TFVdGAS
         QnSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995655; x=1797600455;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WIR5YBXbPqxsqPrjsl9owkYobPoqo08hzorquGfPgY=;
        b=WcJ06U3G5XqL1qA6y3MoWBbcHa2KUckFowuNDtqg0r+D9MqnKwDc7c2EH+fdUzvojr
         ExCgFrqlz8sy3Ep4cpRCcNIUZdqCe3gPNgWu6qOCIsrFSMjP0woL+gNdW8RIZKUzicAF
         27gpDhzVfzBUnKVSfZC6FsFSQzoppwyZzmQjGVyQYvc2uq+CzyX4UOKweE3WOfScRmNU
         O1lWc+hkEJHWevbLVFKRZvEFuNPfzF7UwQPv5sG8c64D31XD8K6+kx+hB5LwoGAe/zbq
         An18iJywmziax6p2rLHaokmVmFGzmjKOOpYNgSjAkPumoQcGse2zYrRelhIvyH+DMG/R
         0niA==
X-Forwarded-Encrypted: i=1; AL+hErFgMaKWzpFNEDuCwyV4752Zv0f8o8XIHEoqkpfGcHb3SvVb5CxBWcii5YCTT/qiVbIHwN2hnwGffCx2EhtbMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGK5oAwUDph5ip5pklWjQ1pwfEmhQsnQDrlwyiGpMX06xhALioB
	Vaa1FwDyw36+oGe2/cfueRfxI041kLL/Ep2In07Ss7qVqGRInPuIYjN/Bj2xCml1MRa3aqfXNfK
	o2I/OIxQQTV9K63eAVA==
X-Received: from wrvb3.prod.google.com ([2002:a5d:5503:0:b0:4be:e4fb:cf53])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5958:0:b0:4e0:876e:fa18 with SMTP id ffacd0b85a97d-4e33f314ba3mr3249573f8f.19.1796995654561;
 Fri, 11 Dec 2026 05:27:34 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1099; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=AyID5rOi+9DvnCjT+kskW3htI4TIkmooZuVg9KsNw1M=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/pAnzJ1DtrovaUdTF7BNPBkwe+SV4hmjic2h
 nAvG8UraumJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6QAAKCRAEWL7uWMY5
 Rl4/EACgXb7xEL+dLYuBYPNitO+qPg/yzC9P8cp5ZbY5/AZQa0rGRA+iR3fcl/zDBGSwfc5vAI0
 xnrsBmXJocyfd6gKyuw9H+Uk2qjB+2ziJ+/7iX9IlZ6Fd3JjZHN+4vc8zeShkazZpfpJa04U9VR
 CuTTXFl+GuzeDCy/eNTxQ78y8ahMrr9Nns9/AqfwZqm4L/yRRKKg486bhi4T2M7CF55+MMtb5il
 +ehd6aoVuS2rsdOgk8ZSFzpssbrNZE7ib/BD+nxNdLtoekzRFsU/AvSc50esxM1E78ksl9tFSlM
 HUTwQMEjcZhYgly5rSeVIpw9lh1ZNkiumzNgAd35kbxDVEMWxic9YlaB17gUb7mrMenDqPx+5UE
 sNBpct8szKcnI0DxJygFIFKKgbMDMM2tfuFtQEbTQRHc6/3VwPsc1Rey9KXuVpz8IYZgSUrVz10
 m186f4PdqYquz5jfiHjwgArzBjH6qHu2flIKgq6kIiDJy/qJ9SkcObdWFNGC7uCAuoCYo5ZkL7a
 1bd43fTRlZ0OkpqDRO8evFsBWIFusvOHDA9C0mgs0/SFBa/3YfQmiKinLAnOeyF2OfzvXswcFzA
 WlVOtvd3uMZHc4ANu5JKL96nVSZprtPT6tbr8zpdT2CGqChkvh+w6ayHW76O11BKPPw67YuyF2s dgBAsbryq8ED+Fw==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-3-c9f03cb01d5b@google.com>
Subject: [PATCH v5 3/5] rust: workqueue: create workqueue subdirectory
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
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

The following patch will implement a workqueue builder in a separate
file. To prepare for that, create a rust/kernel/workqueue subdirectory
and move the existing file.

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 MAINTAINERS                                    | 1 +
 rust/kernel/{workqueue.rs => workqueue/mod.rs} | 0
 2 files changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..13c0ef4301e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30271,6 +30271,7 @@ F:	Documentation/core-api/workqueue.rst
 F:	include/linux/workqueue.h
 F:	kernel/workqueue.c
 F:	kernel/workqueue_internal.h
+F:	rust/kernel/workqueue/
 
 WWAN DRIVERS
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue/mod.rs
similarity index 100%
rename from rust/kernel/workqueue.rs
rename to rust/kernel/workqueue/mod.rs

-- 
2.56.1.987.g2ec0ab4260-goog

