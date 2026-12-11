Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994475;
	b=WItNcNop/rRvXPfEYZ//r+9pz76bED50iWi/xydeUklJHzuqEOZ+crAnlcQuTahFeBzR
	 3EBjTvtLCCddpRI+2l0GVFQWK7XeVWjs45VfOXyJVZWhJq4TjvRCmkScONvCGnwhJ4GxU
	 ZJDNQBAnBPu/uOhw+2vmvaEJviFoWjEb0efEuHszMCYb0OeuzWtxl1elkxNadQCM9et0Q
	 nMfNIuLoEKh7dCeNfAfVRxow/ipTixAn2m6KbPRTQZx/TUN7Am9q5BHgpqgkKD96+HnE8
	 RvxKa0enlXYxD1QpWLONgLlokrEtqxJi465YnQDBTKP1xk1QA5gLtQZFV8GpwcQcdmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
	b=Ja0hibpF2VcLy7/swO9uvjhmidtXtDJutvkVEcumOEq8tZQC6WuiAxY7EHfi2SgJ9owW
	 pGhjH/y9MPl2bNQAsktVELOj97SMn8N0wD6QpfbTlFOddzmYIV/ViBKvDQUa4yohuNcpx
	 WFWjzZOW33PhVJBE+7f88c4ldEB9KOmBU0IRvkGVdoxfLwIAVhqZaro116hwSQRqmi8ps
	 BMOOGJ0l30+VbeYSvBHtR+VCmJTzakJ7jUzbTntFNLwutIeP17yPmjITJdeJtzJ3mwXbR
	 wUDuzUKW5sq0kmNPwDNc069AE+fTdeGdA6yK/izL7Z9Z7zpZDlZqIrKQdtepznVYrzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsKbfncX;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BD5606A329
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BD5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsKbfncX
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e07f81c279so467906b3a.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994474; x=1797599274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=VsKbfncXKZ7/lRcNBi4xS9raMcCvPove4GOplNlSD+4IHDxqy4rosbfYz0CcEDuM4Q
         sNLaFKQX2c8HF9jWDlcWJUH9gnrh4tcEvUU+nwJJpwt1tf42+NOL+KBtKedXoL1iZyXA
         uUUsV+23c49cvTHgHQ2QOVtMN+XTYOC4BRMqX26Ht1pIoVP/9W2ogil72Qu1UXAng/T3
         tvSDVAHjGLDE+WAuDdPXfE9r5qM6fy1/cFY2E0nBqpArrbAi2ACO74xyawpb4JBKg06c
         9ADI6tiqshF6Ia7eI9wp2IFz1aVVEaPC4A1xJrNyDIN4y05hTo0veSv2hZJOpZ/0AsEQ
         6Whg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994474; x=1797599274;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=DTqjOuZnBQA6WS8OtNZnMBq1aodzHBFGThjcrDf6Xs0Qpa5XjO+cxHA5NUaxhAFF7+
         EGDZWnbFXU9U0rhtlVVzK9yIpsUUEvjCYaPS6CAmdn4rYTO12KVBY7v3L/SyR5Dez+V+
         riXQQSVfhB7bmPFCUEC00nejy9c65L3y8o854EqSQmbiN2pW0TFtWN+xX1HlklwRLgNE
         lEXO0LH9NL55tphjOMs7jRObyEf3KRqMiKb2aZv5IAiB0++bxHcVjFi/SxSfGhbGGd0v
         n9BrlgWu6qY7xrhbmWSSXvbQWSP393vG8wErO25v0dTc2crzvtQ1aHS1RIXq/cbfCM5c
         FvnA==
X-Forwarded-Encrypted: i=1; AL+hErH2RzBatgBb61vZ2YolgsdBHGpakvlvokvwVV1vNtcC+IWrRiHJU5Jm4MeLKqp8Rp+YS3rV8H8Slv5+Zo1IjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGatTzKeBN5C3gGrVeNJ4TfHcEkJiDvg/AMULEh/vaN9Ha+Fi/w
	yBlCWOOhpVOqk1hxo7AezsnWWg8wM28PIk9G5FWGAu+MvMc1GBDmuJZ4
X-Gm-Gg: AZFdTZeObkVcxhhj7hrV7ScHrtQDUWPp/DbPU1sGVEg8HtYyAPymd5eevulXUiGioXS
	n2B8BXqilB3PNsqL13UYouguUT+RAJqzSfmCPmkyZQENdeFoRQWUtLVsgedT1rDaxY1XNASJv4S
	K6pwL7uhtZ5/nYF8KNzD9vCi1Ps3DhOTq3G4OTkTI3WnW+mNYxNmM398ZI/462zw4YSrrgiUrG9
	veYT89qy5nCR0oHNhCHNPZ6tC1/OObRKdXg5NQukXlZ7Gk/kBA3icVlP7zoGbf80e7ICqnRqc61
	eM2k//MgGhbvhIId0L9SODxKdis7aS8c7QZpOiItlSuKgqv7JNCTjk04D1d8y7lJIOKKM1+lj3S
	BAyP590x9Zu7z8ny45pClHwf9eF9l2hencAdqeY5p0ZbTo0CnJP+0krm3ZNwdzvkrZcBAos1CAt
	9hQZZDo+/gEKCeyf2mmoirQsyqk0he2sLohMKaEFeJJM7FaqgcNj6Jcee/kxqmMXSrayiqVRHiV
	dVITYx8/5NqO9+14JKkBM9tSpDicFB/H+9c7EviaVkRCVuJE9jYLWYo2obVK1WCkHW/hQWgD35P
	MhlexaOQYwJnwK+kMocqFyCr1Vvo0kQ20KkVevmYKZ4Xzbk3trS9NMqOxGdN4Z6GQL6d75sWovM
	KvEdmPA0q86oFnLvBSQk5eoczNg==
X-Received: by 2002:a05:6a00:10d2:b0:8e1:1016:4835 with SMTP id d2e1a72fcca58-8e7c8c4c363mr2968600b3a.37.1796994473660;
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2550957sm1767001b3a.43.2026.12.11.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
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
Subject: [PATCH] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Fri, 11 Dec 2026 21:07:42 +0800
Message-ID: <20261211-binder-review-24-v1-1-e6503ff49167@gmail.com>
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
X-Change-ID: 20261211-binder-review-24-80f854d97bc7
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

If prepare_file_list() fails while delivering a reply, Transaction's
scope guard cannot notify the waiting thread because reply transactions
have no target node. The reply is discarded and the thread can remain
blocked waiting for a response that will never arrive.

Write BR_FAILED_REPLY to the recipient's read buffer and end the read
when the failed transaction is a reply, matching C Binder. Retain the
existing scope guard handling for incoming synchronous transactions
and the existing cleanup for oneway transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0024
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/transaction.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/android/binder/transaction.rs b/drivers/android/binder/transaction.rs
index 48ac942bb75a..bd93a1393c60 100644
--- a/drivers/android/binder/transaction.rs
+++ b/drivers/android/binder/transaction.rs
@@ -670,6 +670,12 @@ fn do_work(
                 self.data_size,
                 self.offsets_size
             );
+            // Reply transactions have no target node, so the scope guard cannot report
+            // this failure to the waiting thread.
+            if self.target_node.is_none() {
+                writer.write_code(BR_FAILED_REPLY)?;
+                return Ok(false);
+            }
             return Ok(true);
         };
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-24-80f854d97bc7

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

