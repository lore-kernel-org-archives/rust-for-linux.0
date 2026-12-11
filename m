Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994401;
	b=E9AZngr7kRTCSxYPwmAZZutU+IXPPFdLVFXDSvLWh/qiwZR2ZgqDk1Ng+bOs4U9LPvfx
	 r28xO+MkA1N5dxLSmrXM25aCAXhxuwnFFdiU9GEGZCAwcRD8tyxvZGvd6s7d/TNlcu0n8
	 4j6vo7xysdD/6X1zfuXt2FKnn0wUJcqFHp9VJI99SeZ9cmUBmUjKSRDHtOkFRkDDQeAgg
	 if8fcMOV9L340AzKEiriES/hZIeYAsZdH2bPHzlA2BCdf7aHkGw+QTCdvO8FVI1AK987j
	 G1mAy43pESU0A9ZuQR86g9xOZaUjhHXos4BEE/6A3fmZPdItdoEkZCW1k1w1sDAp2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
	b=PdekHS5lzodHfMLOqyyPA5UNMmmOP4cuAUPKCMAKtRHqPYB+uORet4zpxSUBKafgyTTR
	 eiN0iaAuWRRwSFQJgAEdkPgkLg95KjJBbZXJ9mYVfiiSYVYz3WgPIk+Ij2+aBuF2O4Fgo
	 5+RptHrt6yAB+mhWmLL6quE9sY+4dEyggFcQHfk+HcornxHPIFGCJ4xg6XMIazzsf+yTf
	 vwxl7thG4DGLh1BXwiyTxPDW4Dgge/+0KpBXnBdoM7uZRU/9FWqFwvsksuwpy4zPs1ZYK
	 ZtnfjClJy1QP7qaM0wG/vdUuv3okcTzcuB1Rmy3q3b/P15XcLGV35sXjwKJSenUIUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RotQxGx0;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C40A606A325
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C40A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RotQxGx0
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f045b921caso5349425ad.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994401; x=1797599201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=RotQxGx0TC62T3XtcFhCJJR2dShp6KZpZkaZauWV3zgu0dXqXIM3SOrg4s/rQwUch0
         KQR1lxT9/p/XEyJSUlMa5spw3DHKafr4PB89nTbvbeJoFEbWshhxAu4LnKHreRCfsTnP
         nO76944VsZZCPVsPdmUj51n/kAB68tFrf2maQt+8d7TEIqrNdGf/VJ/ZGDOSvjI3d3z3
         hYQHVE498o20M2bmQ9nbpjpbMruC5TZ/cr0FAu64YTeMHmt+oHBjYieqTVqIzlLQ11mG
         0f+nTVwSEIEDv8FWA5WeK6D3pP5+uKXRhF98BNu6DEvjHTr34v/pon9eC+kjKFrx+lC0
         UhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994401; x=1797599201;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=Wjo07R2U2APOkJEAVswBRmarp3j6lzmGONeSTW6Puw5H36vdxhNdXAC8Mc30Lc6g8V
         pDamCYYyatmOaxEzScsTsx/0LTj5dVlme7dIg467xFonUTOibpPXYjFtxinguiaCLre1
         MdmuJfGoe6Jbp2Sz+yt5r4CKAiDbP+bTrsTnRlsAfld9xg5ZHETLR9+fodc706GohS1c
         NBB0oxoI7L/7zyauDYfe+O2dE5ro7piHAcEnDdFnVPlYRN4yqd/i+dRpniUghyagJbOa
         xrP9lfWxiz1oS1UCZVxa64UuENUxRzweR+Hyj6wHDINkKs6yN/PkdfLlk8o4Fj3sinaG
         Yb5Q==
X-Forwarded-Encrypted: i=1; AL+hErHBCch9U+FK+N343j4bGbrghuVl8ZoOOb1pukC6b0mVMa5c+x5ZHN+eXbiOcbSIRbNhGt8OEDWjAy6rfxxgjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaiIi8Jwwj97hD/gCyFXJkMbi5CvyclLdnVPiwKj7fEhJugzm2
	rhSL4sykBBwjN0F6wvdjEpHCKn++QSFUfHq5yZj6sORI72R2pcy+zE6v
X-Gm-Gg: AZFdTZe+sRFQNtzgiaf4HCWGqSmldiIaib9NrLPs/EftbDe+xCZ237b2SQEcELO6tVY
	bomYOjtbgW+X18MWqCF3vlaEZ8G7pkwEmE6kOSuK39UNe18H0srlSfbCvr/dz59GHjd/Y4QB4ok
	FRWixQSCGo2zAv361V4qxweT4LmgkcgaHlSfEPnyv3oF7PL5YB+Fd+VgEf0fVtZA9t5VDguhXnr
	d8kqkjN9ojFoSV+uEwDI/uN6SE6UxmqKXJ8zrFKAsmopsXfkrufh8dP2Mcmd8pSXby4ZvKLxRxq
	hpNxRFSkWHVkdnTFhBKE9R/zKjpCpTIWTParjXo9idRnf76smJl3Za/qcRg5e/ufp67YP6w8xAN
	dh2tnK6Id3A0lN+9WzV7RmsSoQ0jZrJAMMYfVCn2ioN4kzfOPfe+IusgRFE0dfRzzcIMpdbOSn4
	iV/uZCVU3MFKZ8G8T1ghHNq8z+2YQoAug8IqbYu43v15lZboT9FJp4N1ZHNcYAZybED4ixSubo+
	x0tGTzMnhQlrYwSzM9wU8892XOGiz/o9yOTcEwobN5hACP7w37az5h8lUoodKUiVs9DctEfHpZ8
	xjsDuyILnIWc4HjS+FLPMQeCKIEYTJ8lfwEjv5VSPW87WjXKqd5iPw11xEl7CCNo7cexBhWsvWm
	jibcwjgXojWWlnHWQxh9eRt4KRg==
X-Received: by 2002:a17:902:e5c6:b0:2ef:d82e:87ba with SMTP id d9443c01a7336-2f47b58e69cmr26132775ad.3.1796994400761;
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d597csm17892535ad.4.2026.12.11.05.06.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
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
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: return EINVAL for overflowing transaction sizes
Date: Fri, 11 Dec 2026 21:06:28 +0800
Message-ID: <20261211-binder-review-18-v1-1-63377603b071@gmail.com>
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
X-Change-ID: 20261211-binder-review-18-595a645ddfa3
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no
allocation was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0018
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..71cad241acb4 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1075,7 +1075,7 @@ pub(crate) fn copy_transaction_data(
                 .checked_add(offsets_size)
                 .and_then(|sum| sum.checked_add(buffers_size))
                 .and_then(|sum| sum.checked_add(aligned_secctx_size))
-                .ok_or(ENOMEM)?,
+                .ok_or(EINVAL)?,
             size_of::<u64>(),
         );
         let secctx_off = aligned_data_size + offsets_size + buffers_size;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-18-595a645ddfa3

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

