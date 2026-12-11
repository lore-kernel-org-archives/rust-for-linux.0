Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994376;
	b=gQ3MpTp2NAPG7x2sNQ0BxjhLk4wEiLj0PfOnL3AD/pDJ+UgYscFVcB4SIEjUFtmgqEfE
	 xl0joxHFBPmDqTn2LqClJOBqqIcmSShL54IfHuOzC2tSUAyxVvqOUYWFy59Hzwr+gNeZt
	 3rKq6jTHqGox6zlLdSDiK6c36yVQ6dKKYuKKjvHZl6Jd//XuUgpBq3r4mpSEbRXw10QgV
	 Sx+VQ8VgoVPmyukGvLp74WzVg5/1T5MGzXkKapwq8/uKV5wB1FUs20/t7vIaji+gwNR2o
	 2pvVTTF7/9TvQxZKZpa4wUZCJY4B+X0r2d6gPSTs6y+YHrLnsfoRhnRrw14e6A/jGwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
	b=GSrpFTTWCCoUxhRsDnVIIq6ofPDPn5aErvWrFASkUJCs6ndypH+T77ws5g/3DoVy9K0e
	 cx4zOuJjcw85smu+EgGjPn5vvUL/Vun+lS6mZT1a4yolI9wCqJJj64KcML5Yg88vX7BEo
	 /V5lsKcGKiZ1zX0kudvqg7A1z+dZ1zYu9kM5tKtd+kuGRBHNwlGolpjAgvHzByThcfKP9
	 FZA7H8Z0c5HcYhWD+saEF3/qnveWP4xSpE41r4Yv58IWasSIieoBvhtSBqF0NZc8aw/Xl
	 WTlkieFdx5x25g2qWMmmjuXtmd9vlZt+yHVPwZ1hFJ9SbIIjNTUF/O2pVqkzKCm5fwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFASb2h3;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BC8606A31D
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFASb2h3
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so446165b3a.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994375; x=1797599175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=IFASb2h3nr5ER2nkpVcVnFoE6aanAfjVYYupQjRXOsuRUiWDcpcUgDZ4ljkm4sANZ6
         Auo8rbJtndV5sZfwvV2ofOREl2bR+Vuy7/cWVyt1vITI+R3wdU0WAIvDFF09CU6mfytW
         dusC7JVKqRmi257vtuOZoRxUrLcWAQlMsw68FIdP+qk9LJt0WyG9tOhJ7/czK2frF+Dg
         3p6i0idx6D61BG2srWC0JjAFw44su6ZiXEemxT2kjmJPgEKdN2coCnZ7GtThLYDzfK+m
         E/Nw7Xf/oxgSyMPeHpba32w9q5N2ATiY6TR71AZaiZRW9C2fYRrtjTFX76WkCR9BtMXg
         Rjuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994375; x=1797599175;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=R4c7QkW8sV0pN2yIxqTyQJRt9xavnBOB+YxBBuaK7iE6xYm4jNScARknqxm3xWxR/g
         7tgxA/4+41gvt4VmZ9Pkixi5wXUB9Ii0Ha+QvHis2KqRjifQqUFNIdVz4Ov9rAbVkhha
         1OX2ZK1gTRdybrmFb72x3wq0ZpYw8TrejQh2GEcvrnRPoeMCVG4g6SbtVUlu+dC9Pgdd
         D8aAWx+V68NoVNBoF6Vv4tNnnA+3Xx2OBsrjjV1n6s8n+44sUN2ui3rMAHk5AiwbYPtm
         7fYy4jITLagD34CtM6/IAWB8P7Ebi9UzAydXF3vXvuhwxR+7JrkKIw5EhSOKDPJ/I8Q7
         wM4A==
X-Forwarded-Encrypted: i=1; AL+hErFNrgysH65z9OG3GO+D9SEJHramiiR5RBTmnBFK84mcMdUBiOEoPALVLaHT8Y6g4zSBdDqOCCfstG8aA7iI3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcw3rG8zMiVIpSIzPDIpnIkqQU46y/V14zhW3Rl+T1QnWw8iTd
	x2lperXRrSQUc3JhDn0BRfHMtyOxvU/CLf/Gm+iQajX3HEKgp3S46ENupPJpTA==
X-Gm-Gg: AZFdTZe1xLCTvlJBYZ8LJm0iwXj62xnCVdhLAPt1ZYeXkW6k7WVJ1CP4t0/pdHM6GgX
	LFqWxHAGvAy5PgfFRAQEes+Z2RuKclB1ArPhuXldiXqvvH8MkmCluY1yiGZa+CYd08Q/ABWHsLo
	UvU5lo6+fDLJCpmmzamu3pYpDP6TtT3RYqB5b2zoKJtFxjAo5YCrPNGuzBKunA8aaRFRaVk5B2T
	dRxMy8HKrQEFQXvVfE3ZbOthO9YxMO/9VyXdCuYMzxGk/RXniyOptWHnL1XcPiZpfyfz3NfIijK
	vtdGfZ1sAtZx/cadaPrjGMaCb/M4v4VneqEsfX6Hu4jahxqWUy1kEuIOwtfoJmtL21Ms0Rd4qfH
	1QNV+ifpKHcStjKmOaDHfrRNGFcylO0n8qmLGmHkiwjWgFFEEnEGARlY7FAYokXTtHflJZWCNCe
	LP4oMKSOIBhnyd272OcR75hmuIg0VQXNwpInJakdvwy30t64WgYJFmrXhU0wH5lGWtsBYv78Gj5
	KqvWltG/amQGM2HHqpZ/v+FqpyP6HXG48lvfvoy7QD46ouHO1Fj9wu8hFWYCgdPRmQjJotnyaCj
	CgB/e2JSUjUQwUh9URLOZAqmZ/h1JrRVLLhlgFbvUOkabctyuuGkukIjHj8YRZ6um2TarUWTY5Q
	5Df1FGf+CLPoYeFUrTOqhgZkb2A==
X-Received: by 2002:a17:90b:5628:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b8ba6e272dmr2376988a91.41.1796994375411;
        Fri, 11 Dec 2026 05:06:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm3712074a91.17.2026.12.11.05.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:14 -0800 (PST)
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
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: return EINVAL for failed ioctl argument copies
Date: Fri, 11 Dec 2026 21:06:03 +0800
Message-ID: <20261211-binder-review-16-v1-1-109e10664c99@gmail.com>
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
X-Change-ID: 20261211-binder-review-16-9eb67bc915d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
to userspace fails, or when the BINDER_SET_MAX_THREADS and
BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
EFAULT from the user access helpers for these cases.

Map copy errors to EINVAL at those three call sites to preserve the
existing ioctl behaviour. Validation errors from set_max_threads() and
set_as_manager() continue to propagate directly.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0016
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..13bf93c8da57 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1185,7 +1185,9 @@ fn create_mapping(&self, vma: &mm::virt::VmaNew) -> Result {
     }
 
     fn version(&self, data: UserSlice) -> Result {
-        data.writer().write(&BinderVersion::current())
+        data.writer()
+            .write(&BinderVersion::current())
+            .map_err(|_| EINVAL)
     }
 
     pub(crate) fn register_thread(&self) -> bool {
@@ -1671,11 +1673,13 @@ fn ioctl_write_only(
 
         let thread = this.get_current_thread()?;
         match cmd {
-            uapi::BINDER_SET_MAX_THREADS => this.set_max_threads(reader.read()?),
+            uapi::BINDER_SET_MAX_THREADS => {
+                this.set_max_threads(reader.read().map_err(|_| EINVAL)?)
+            }
             uapi::BINDER_THREAD_EXIT => this.remove_thread(thread),
             uapi::BINDER_SET_CONTEXT_MGR => this.set_as_manager(None, &thread)?,
             uapi::BINDER_SET_CONTEXT_MGR_EXT => {
-                this.set_as_manager(Some(reader.read()?), &thread)?
+                this.set_as_manager(Some(reader.read().map_err(|_| EINVAL)?), &thread)?
             }
             uapi::BINDER_ENABLE_ONEWAY_SPAM_DETECTION => {
                 this.set_oneway_spam_detection_enabled(reader.read()?)

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-16-9eb67bc915d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

