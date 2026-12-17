Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474071;
	b=dy230G72YDEoNnD4lJedo1KWjdA27x4MVQwk94tXGkKC4CW/IGf29XmsmLNESNDX2IAW
	 am9s1BTsXlAMI+htMtl94s86X5G/k632YyKG48nZSDWVN39Ru8T4ESyEe6k87cOvCKfdM
	 ckia8urHo1bmLcnAHzl7mxxDmOnycVbRnpsedsG/bDv2vedAJgubkdwupCKqn/WISY9Mt
	 I3D9DKX4EMT2YV8rHViyIquaUer9gYseR8z47LknoFkth2HnkN/5XyGOe1JFh8vS9Z5+m
	 SfRllcawRAtXffP1ciAdllgqDZwgCZEEPRbFhCq5a6ExliFb2FnsrbE490oA2HRVqBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
	b=EPGIv1WbWS4VbujdEKWmZqlxDlk5ZeOq1gL8TjPywZLe1nALt2/biWtzIS86zl6pufKY
	 1197hAPc2j44B9JZxSP+UdzKKB1n2MlrnK8i6DnR4/ysoCmaYlg6CnFzzN//qc7c9gCzH
	 WSTFD3ayXeHdkUkiMv58HmHpW8e9wQs5TinI1grFzjgNAf+cWl5q5rt2ZHwMOtki78Svq
	 csqP2AdwHZCayPyVJ/7Fez8TOenwrfAnCZqc1hd/enEv1+g+2rk3gGFEWQ00prTlHNWoX
	 6nTfvrpnJNG+ByKLgkWEpEz6+gtzu7B1S5ffUxqgDTjDwvHfVnMdMdKMAfXZ9j3bASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTL7Ki3D;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391D4606A322
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 02:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTL7Ki3D
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so225868a12.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 18:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474070; x=1798078870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=HTL7Ki3DAjnr3L67aMqBJq+7By1YeD9NR/g4xIM3Oogw0z9CXK8OkFBq0btiS79MsJ
         gEnhAfCUeiMcrp4AgXWF44UUxynx2vDYw9PBpelP4xJyQ8BSQ9zpHjX1ZIzUCb1hpmO4
         UfTjcfwj/oMxoGmBdYUTZrIgjtbFsE3z92fWFdZ+Qlrt9gjCdPnyHrMxbCuShAeg9Ue6
         dOXHx3yCEVdMZoBMSmBlRewgmE1miPiotG/SfUJ1pIpqwRVDXhHrsYoUzSRuXRVpdaF/
         nWHjuvT2UXZvHWbWZQhduLSP5jJApUiVz/N7f1y5zem9ED4qVaUPeOe1eRlEdE3EFzqk
         gLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474070; x=1798078870;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=pk6XIjCKhVal1RSflLjon9acVjYqMD2jO3Grw1K3t0nnqT4dV97KrfZqgkYkcdERja
         cLQrYmFW0fvWjE3FWpzO+Qq8adOw+Tmx0TO/Y5TKk3H81PyYKI2jqKs3GYtCZ5dqvyUt
         SS7E71gALTZIHyBbzufNeMtI1/ZwRYTd6OrDyJZAFM8uth7n5du5fxCVdtzxHNEFRUnE
         FFRwzwbKatvMQeOD6GZOZmMpDNxclbGuLiDpiNjqR/MitLcWWk3JxezXfkaEekanOs+a
         JNrBoKugSH0QZcVk8FKqMwt4nDU3tREKkPl8cx2oq9n492YIyANDbqkAiFqYlBF6OQ4g
         2aRQ==
X-Forwarded-Encrypted: i=1; AL+hErHx4rYECH1hjBQk2bA/8qpleCMRZfBg2wKgO/GAI8gZUSKdA8/wdSD7KKnuTki3jiG87IOlhHN+d2LTx9qJjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlebrVKFYWXiPk8FpGseB9BOgA/zt1L7PeB5gMeF+QuVoSfUxN
	NemkNf90wUnILoc/67FhVRluawMZQ6XZDnyhP6xOPqHD91q5DT6OWdAKIwi9xKkzz6Dyot+s
X-Gm-Gg: AZFdTZekqlCMDydG4Le4x3wIHrr49tzxAn2mSab3iZawYdbjhonn7ISSsffm2sXwUoC
	qt2wNpO4KWt9Msag2ZRJFw4B56NVZEJDAiKh2evZmOtpnLi9Sg62DTBs3NMUruUjlfszaHK5swq
	+ugcyKjRtQonfIRjD8BZFvfhI+KPiI9xfR9i8g/Pm6LdV8yPD7M001B+dPEQaqzR/LoIy0eBHDq
	Ga/kuKVA+xdzFWAEu5nie/DkZinqKkitbiQjrOkogvmw7qUsG8koOHpVMvVisGPDJ2CkHSaK2s1
	CL2ghwjnKpoMd+wETOQVbm6neWrEsQ2zUNIQ+DQBUXDH0JlI6pyYxe1xcqWePyxzX3Tqf2SJGd4
	SPXx1vvoxBwY02ny9YdznIiJO3+A0DEDrGmU8Ab69dho1MmVlpXbh/HbRwP77Tw6tc8H9Uph7GU
	wawOCIeREPrXSLtH0pMacUM1ZobAd5fa8yBusG44ayCmtFYWfZZXLRNY9JfNOvqSvFQ1SLmEcRM
	HQZjwuqTqZ2JiUG74FTtyZxUEJ+wIsYsmZpm9lodqxgIBp6KpinhkX6mB0pME5SgX38O//2+vnE
	IYBwKEgjN2J+wuNDL3RCif4L5ljJT3X4yhBnAXzgD1oB2BXgMNN1vHUFC6Gsa++CPdqvh0mHJxV
	6bhHdXk52MqcHSQPFZZbYvlvNGcM6eyMsRNiGv7RyYM6gAbKtBBf8YyizcenwsE+mDaM1
X-Received: by 2002:a05:6a20:7fa1:b0:424:8d3c:a246 with SMTP id adf61e73a8af0-429e9a9e104mr529877637.62.1797474070388;
        Wed, 16 Dec 2026 18:21:10 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:09 -0800 (PST)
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
Subject: [PATCH v2 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Thu, 17 Dec 2026 10:20:13 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>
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

