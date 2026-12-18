Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582660;
	b=zcdUdPR/y7ILHwRFt41w8ndmJXOjEIu9JjQTsgIh7ulkKCFxUuFhDVTjQv2A9tLflAvI
	 BeuVPiSDM+dLEi5DgTukXE26AicqJkLrEwgRtww7+enocTNCORtLkFmBTdHWyg7bMI8Ep
	 6uzzJSNoeUlF/dOJ/wQ+ddhdUlJkFzTBQop0rUswHpELbNIh6VDref11udVQI5rq+gPjN
	 0moaZcrCaJ2saZ69s7Ed8bq9MULm/k0SLwyzlwYnR7RONQXy9GORcsDNn+mquFzofjU7R
	 p43E8sM4x/ApdhDWq1gqNb92Pj4V/fIbqsR/oZeTjhHsPtWAZdTfjVc9yr0+XQN+bdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
	b=Yot4kVE4A5L0aZkXSe5gGQLN23Ayu3KgZOCr8A51BvPjp7gXoe29qTQuLpIxUboPm1x0
	 IkxWqpUxcsa1ZH/ciADFVCkQyp37o6KdnNOG3vLV68tyxr1GDpT2rfPKCk8mhp5ulEx3l
	 8bZjepGPz7GDGRPPEn0GmqM8B9yhXRhQ2DgM4Q16eTWT9/tekOoHVYtoEupPs6CxDZw0T
	 BLn8VowgQrZyM2QpmCxw8H7AlGcyhYYr0Whta3vAfhI/kBdcDI7ogzUcHIjAbnT69P/P2
	 TmYHtePlGt1slRbQ2grREwcS3u18JYr/2wbifseuFk7tiacmdHdAkbJHMFlvErAqj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfOQfvwM;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77985606A331
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 08:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77985606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfOQfvwM
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so738530a12.0
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 00:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582659; x=1798187459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
        b=UfOQfvwMKNqBW+ljlhdqISuquA6qoKiO3a1xWx+FywM1uQG/HoeR1SJV5RYinE+ZNy
         zrlgmEcL5/jvsUaustkMcblymHG2O8fX4IV8f10UhYuvXsdrmku/LQePc4JgRpAqQ9va
         Dy3qo026IqUaDxcoyjPjKXzHpwWny1j50hQqMmDJXYd55ra/3R5HU835BYbEsYygbzPz
         LZluWbTrw5HQkYdwZIwJH37soj22Y4uP4RaUhAah4GpqWeZHZvQDM28oFnoZWuGUMakG
         fJ/vhngl9twfoXoP4ID5kTE/DXY1YU9J8JnI1I6/ouRDuU9wnN3diKA0FdaCF0D2oSyP
         YGLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582659; x=1798187459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
        b=aWU99nk2cj6JnxDCFU75d06pmGaXvdVMmR2w9LrZX9+cHEmxo766dhQHANoManT4Ta
         Q9u23NdKxM3pj47WxwIGKvuE6yH5g8j9zDiz60RrVWATf9u4skDtCX5vV/otmU6kTyi4
         +r5rcSOC6IAeIUFyoGHe2viSC8BSIWXxbS+Y4fGOyxdm77SI/dV6QpUZJj0bF1fxNyRq
         F1ChRS70TTCwhletgzsgBCeTEUWqevxhFTvFojFltxyIp4d39Sk+QjIh+rWRhrf2MjJ4
         2QG0n2Y4XceHbOqhVZrswvLEK1xyBAITZRwHiHyEItK8NL8xqxlxwGxoLaqKWbBeEs77
         dREQ==
X-Forwarded-Encrypted: i=1; AL+hErEm1RZaftnCJM57HRLHSln12oDpvJkVlV/jHzre4wxxc5njBx1TNIFuwlT+tJOkTZIKo9FQo6q+BLvVLElNWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGi6BwYcQoLe3n3PvUvhIsocPmM6Uc0FPlrTbh5iDOWi/1JPyqV
	LNdOHnV4zh9Mtn/M8LpA66rkjlQN9mmo7h2Cs6o9aZkzAlUKwEP4hvIX
X-Gm-Gg: AZFdTZffZR2f/tlkUYhoqecTUo23p/mFujk9lChNqiKKC6o5IceC18qSCnQewu2y9ch
	DrpU2BDHk5ulpH130DMoqNrix4qMg3085/oYdszFmQXU6d8ccTnAvfRCv+WHrAjinh4n1TGgh9B
	koKN+lCvwWV36NtXrOOeLSIZ++/gE5xZNhylblnxCNwP1JPCb7yiaV5qfKWLk6ITy+elL1ihAzy
	kfIfPJRQFEmqwMohGJggZDAK5GRYbwcMk0hTwi15eX9jCLuYG8SvH5+b+gTkVbZabKaJkOc/F+6
	vx+zulY89z66bk4Puxnyo4ccKGx74MFuC3zCqs6vi5op7Vmz6a0Awctb6Xae1lrwO3jdgbg/TE4
	6Dva0DawmlxmtJyVUlEMt0tuVcsN7N6wkpgM4crta/cKIPIR+GIFakQUs5c8qAE4FJHcHgKho3w
	0H+izxUcJXALDwJuUEjeMszlGovv6WOIt/fvAWpitL7EV4dcrhioIRwqpfyHATQO9nMdbAbK0NS
	TCuDlYgraGLCbRv+1yUsYjHmX3m6oUA0XqJCxI/lZ9okXgSMQNc4NmY/2tMwm/jon0pq7gNOXSa
	HLq3drjZFP+8+zN0LJ+2O5aO7PizfhKlxAAJOX4nDDgl7pTm+AIjJ3dFnqls93ldsgEwo4T00dd
	Z4Q1LxBZ40gtpfRsurPjG8THQenw5APPLSiBArZ6voIvJ7tM=
X-Received: by 2002:a17:90b:4984:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b98f6f4dabmr1310442a91.64.1797582659319;
        Fri, 18 Dec 2026 00:30:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:58 -0800 (PST)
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
Subject: [PATCH v3 1/3] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Fri, 18 Dec 2026 16:29:34 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-1-512a2b726c6b@gmail.com>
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

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

-- 
2.43.0

