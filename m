Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994438;
	b=xVHQhnjDOs3i4zeRZFWX9K8MW0Whp5GvwCsoivFf3SPs9EtBbpxQ20Wt2Suv2aCNdihB
	 qoUIZbqAXoA9W4poR/ovpfG5yCtBEYQvFlj1tri2jeHOVV9y7D58HfbT89oeBTnxBBKKB
	 leuGcP53fJKuYOkpHTquo35s2onXPn2V5534xwD1t2XueBdFdSFrCeQpbKqpo7mGI04hx
	 QcMHI9ybVuM7CPR4wJ38qmVjGA5I9akFRm3qBtMRMNRQKYEuPxJyUzSsUEQ/NWl+imgfP
	 EPxE1O+VR8vh7JZlXg4eHb1C5xaGcZRNXrzgKQ38sJe1EN3kvZ62O2xCGpTtJY8xyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
	b=ApVJs8nJPUe/HpCa+olsmeoDhxDFrY/fGCctU2utnvJMF2PslRHzwm+jGyS3akjo9VCO
	 j9lEAwYxia3SdNV3PAh2g+hj33T56NH7+2nB/JsW4OmYw/UjnDZox4MyKtcFSloo2v8AM
	 Q0vey9orPxKLJeV4TRZ54aOt/tnQOZDRNoBP/bVX9+fyzO7ZIM5YtEIwQB7LnulxOs7X8
	 jJn1GOPawWfZ05+4cLhSZblXa1eTYYrVENFLHLHwrXdyJJWHQgTHVAFVg/SctcY2ww9K6
	 hxEgVhvt4L5tp7xArNmL7ss0fmjJdoNlv+bCWK85basqLdNmRL+5/0wSW6NCYfJj2IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g+ErV/9V";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C0F606A32D
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C0F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+ErV/9V
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so313627a12.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994437; x=1797599237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
        b=g+ErV/9VVYSeNdFXSoeQE9I0/cOrGTWXOmghP8o+dHVPHZwt8rcp2mJ+GZOhvaX+nF
         Y0UunMVAcoVGtA6h0lFPXc7816pma1vhRRY6BbIkEQcAO2w0cy0BYdrAC06Ejn+9GD00
         mwVEINP4jnrCiqk+pApg8sZXw1vUtysewqlm4vNP8X6aPDTp+UwuRiNZm4QEHKSO3Ke4
         r1Ut3I8+t2BmEqk8vweteglXUTLytr2t9IVFwTNs8/ewUOPAKEO7TQ8Ugm6g1KNkCXiU
         Gsv+BI9DwzR2zt0++IZcDsVIzxjLcbfTZnDgDrcYhdkJ9wLEUWFFUenFlFAWopAnkj7y
         50dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994437; x=1797599237;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
        b=O4uIKZ3fP/my1RIw4uJLy7IySonWRGmlQBQxC6B/o3Au5EbTGcT+cY0kYx8piNMtvX
         92q2Eaod6/T5Bvlqj7ZbmfOCK3VIXysKPebynmi3fTr3jqaHzV4RyNoxKgh10iE9oE7J
         SP5fO2FKnTYBGH8dcJYq2dQ3nUspf0Y2RSXh3LVjueLSUTGYr5yz360Mett1WTWUDQec
         NYC5adiSz0pxWO1T5zwPkgcrquq8Ife+Uu78cJnB/cbbxcWEPHibKOBou1c/5mYTDcGs
         uD8v1ezylWnrD0c1iBO+1Ui6dhhFpqVeQZ15866Hx2/RfcwX+9P7gwFuhGvVd1Mk2B1o
         Tdgg==
X-Forwarded-Encrypted: i=1; AL+hErE6O/cOVrv0a70M9wcjmtdyGHAwA3v2V5PZc7vitn8+3TEN2o6AQLgO2Gvt9Qs9mLNc19sUBe2hPYg6MQgTHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8XrYTaBOh7bRv3X4WGMkKEqelddNFR8ozrtY3p/B3hWWODXOS
	A4v4SRHjHcWxwPz+7xW4g4gVtTZwyyRPAzOfvztcxv1hT66gcpY8ppWt
X-Gm-Gg: AZFdTZcIbA/WzeACaZF57OrSlnqPldaDq49me4wvgQ7QXExB7GUPGcQimN+19OGJFQI
	odD8PN+/lSs3mJBOY9N0/Bx6o+X/78MorAQSpijG0TG0ZPyxeRCIAJ9mec1UVWKNjMV80NnqSJg
	75Qius9/U8D45M84PQmnpfy0LVVqa/20ZedkRnIVaBA1bSD8JSK1o9fjdXlRF1ImJJsYddGy8Zf
	MJIjiHPQDurjG3WVK7OoQrrxVlemw03ifbGDz1wIRyJ8AK4IDY2R6P6krAoOoUIg1yrhItIM6tW
	82jEHShRQE0bVIdH6sibEovBass5Ol5RwFGn7AEjh3WIxFdkKIYpkLv/7KPurySx9M/cUOAPfV8
	UXaOp26/ZBOuA1p8DVuO+nkE299sWYjbJQZezMWWqctO0y1U4NTPnH8GgAlTF8bGNhpVoOeO4Au
	ngnnM1yPvk3spmqevnHfp/SmOj7qs1gt1s+yzGqvYDtNp5xrcr2uhpJAeh7oSA6VUhL/fK0SfSz
	UsZPCo17hY2bNXMJo6pvkQ0++QU+KPRBi5Y4fuZf79pmEzC983/SYMHyL4g5DWPZFCwDnLZpKmv
	0BpqOi4DyHyfEGcpJRhXIMo7Ky1qTDPI+OeQAkvzKCPJPlpcU15Exp3YdiRZElyRtpdiZZwc7fo
	KvsrafLcKDob9A1TFUIMQPiWpoQ==
X-Received: by 2002:a17:90b:1c83:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b8c3008323mr989019a91.35.1796994437090;
        Fri, 11 Dec 2026 05:07:17 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm3673020a91.13.2026.12.11.05.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:16 -0800 (PST)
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
Subject: [PATCH] rust_binder: record extended error for failures without errno
Date: Fri, 11 Dec 2026 21:07:06 +0800
Message-ID: <20261211-binder-review-21-v1-1-5249b6dc8b4a@gmail.com>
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
X-Change-ID: 20261211-binder-review-21-c300045993e5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Thread::transaction() updates extended_error only when BinderError has
an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
transaction despite returning a failure to the caller.

Record these failures with param set to zero, matching C Binder and
the existing reply error handling. Leave the extended error at BR_OK
for BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0021
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..5f60bbaff681 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
             self.push_return_work(err.reply);
             info.reply = err.reply;
             info.error_line = Some(err.line);
+            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
             if let Some(source) = err.source {
                 info.errno = Some(source);
+            }
 
+            // A queued frozen oneway transaction leaves the extended error at BR_OK.
+            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
                 self.inner.lock().extended_error =
-                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
+                    ExtendedError::new(info.debug_id as u32, err.reply, param);
             }
         }
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-21-c300045993e5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

