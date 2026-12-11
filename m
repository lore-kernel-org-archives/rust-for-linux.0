Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994388;
	b=5Pics8vDingmtoglVxUcm4K1zrgdrt7eULFQ/I+9A3Bqg8aVJDOLZ/g8uX6oN4+vqtmu
	 BfA42+0dqwmV+cnmpVXqbGdDjnFcXnbi89AuarZUPHpE0Re4y1+W/Gv9EcYIYkCppH6ib
	 WBWYeJp2vu2gxItFYy1z/B0r3BcEP0RYmk091VrI+5XVUeXdvrzkEME6DXxU7z/NnpnLV
	 Po9S2ATQpKSiCVpjfrGpDfVpgTaxSFbTvnAOJFb9mdlgI4esZf7zbNHkVOcCf6XHXyxnd
	 8UGCLy7PS+moZJVrRfq7gcghnpIkbXMfwXdYd1Xisxe/K843NqSGRL8V61M2n44tvxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
	b=Agv19pO8TXZtA1m+qF/AnmL8WpZ+9wIGs+GhlJnRUmzjdnz3/UIjQOPZ9NaRdYP5WUPL
	 bdIMKQp1/ueBZJBJWbmFoN/L+Tg1k7Cuk0v+oFsmzYlro0AdXzMKuHSRmHAnYxouiJio6
	 ehDr4T1HJF9YisD+wYq8YhFhoMxuDngaH1AtU6SZ+z1ygilCSzNNGj1zMO/Ay7LutCYB0
	 a2JK0bDnRiPW2JNd1DdU9QgS+44Jma/MvloGXUz+P/ZOzSoYcEL1P7M+qay2wgo6tHXoG
	 XUsqDoAZm3ANbJmcdTTQFHg8MijaqQYOGPHrdsaCGtSRvss92f+n5GArC9bYw9ztqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iLn8SEb/";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673C4606A334
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673C4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLn8SEb/
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so331532b3a.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994388; x=1797599188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=iLn8SEb/M5C9mA2rAzXZK8IU7CI/80v8cWY8GDTK3+x5rhtlPsCz0meTPZiMQJ/D5c
         nAYU4OA0zcdX4sz3HY8+e4q3NK49Q2ORnBfKbhQ+yfhEZEM7b7jre+mGputVByl02kJ3
         4QIBX8l7f9aFgBGysslQBcjXD5tVm3nDY1CDeEJWiEa6jN4m4snbGgQ0jmxwHP9kGxYX
         WXwT9dv38yw41ln2eOwfwysoyjqFPDlPEfnswuR10Y0Si2o2CUpiP9mgIUrN1FGIqDfL
         nOTmfizCUv3blk84L1EyvTGLXVqmOd71HJ3VjlsEN+qcxH0il73a0vaI1kWSaCv4w2Ft
         fCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994388; x=1797599188;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=eIYDYnjLw0bxJB28WoEAZGl1EWNEenknufAoJ51SbIxOxcnGAUWbNWY+5xPg+33aMU
         I6rql2GP4O1bBlvYIO2BMk9NXZmc3LftLDjNw6ehB/p6VOwodbPWxphHX9rRGfrshj10
         qaekAa24VPgBg3GL3+Bp+ir3N1fchnmckwNud9scd+7kgm3+X33YMOBu3+qIPs1Yehz6
         b5RvMpC+HHeKrL/mX6G/n++awUyLtJ7Ivs841ys3g9G9lHOJqcKTvZSGyGyfZ31D60tT
         TakGKFkyg+eKsSDXB4vmmgvhvtmgYrjnW8xZelW6PR80n8kpfrHyhOU+ea4E3xgbBNP0
         F5jg==
X-Forwarded-Encrypted: i=1; AL+hErFPMO8SUbIWR/pZRVcsSf0pXRsGeqxSZvK1RwRvabOklRZnTa4ZdvCtM9tp5S97of6hrg1tfCMqzBNtyTfPxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcl8O1+qWT75Lij+gsbnXQkbBxk43OMU7mnaaFn+AOqw58WBgD
	EyyLRTjf2lQaCgKJp271AWoDNOz/gdGEKsFsnqeMx2cSEOvM3SF2ueir
X-Gm-Gg: AZFdTZdd27dvaH0y8EcTNp02CAsiC/yLFt94eGriBY8Nwm+wl1NzME6SKpBFDDfKXvd
	ZknXB/LzIoatDE6bMIhaXtzuvsLq6xHPXnMZdHc+svqraWgxH80PH4zYmBCozezRcfWRfbtlCUb
	M3A9C50EUF0U/NC95pfPABvHDw01sFqmiO4VY8zWKrb12ms1oszLOcDBN1zfyFGHvKtEOfqIkhB
	+uYJAZAbc6t8QkPHFeM2/+j5mme2k6KPkcXMk7FjIgntC6ePNU7oDBg/GeQeZAiXq+6MCv3FPH8
	2RT14R7qmfv9H8f3Lezhsa0z9I77DtFZu1hmvax1TW73mh0yMfab9MJTH/xUUYm0zPQQXg5FYMx
	vCxPQxLsH2i8vnW1fno2bkamoDlYMvSnAFQgrM69FNMQ6yYP+QUhc0yqYJXK1JHxew2pL7KE9eL
	AoKKeC8U31Pag/C5yyT85Ad4gFxgsedyArKcTiP8qR5KPduDq0pO5I/OmeIH1nFlP9Ry68E/ZK+
	v6o8xeY4+cRjAxG+ThjTJiHFihN3RLwp14d8G6zdD4fo+YfGTCA5PHohru7f6qZgzza95a+V1vQ
	KJuuP+SyzGavhwy1dR0JeKoDP63Ffz3JRS0ZvAfvWWCKCRQp++H2IFaHXlQd2blw0/nzWLWF9C3
	osCF8DDfRrMWLJ7g/RUnRfsBE4g==
X-Received: by 2002:a17:90b:3c0d:b0:3b7:e55d:1fc7 with SMTP id 98e67ed59e1d1-3b8ba7fcdf3mr2175098a91.32.1796994387649;
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm3815610a91.6.2026.12.11.05.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report death notification allocation failure via BR_ERROR
Date: Fri, 11 Dec 2026 21:06:15 +0800
Message-ID: <20261211-binder-review-17-v1-1-37f9d1db3ae7@gmail.com>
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
X-Change-ID: 20261211-binder-review-17-c30d8ca0ced4
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

request_death() queues BR_ERROR if allocating the death notification
fails, then propagates the allocation error to BINDER_WRITE_READ. This
reports the same failure through both the Binder protocol and the
ioctl return value, and prevents the read phase from delivering the
queued error in that call.

Return success after queuing BR_ERROR so the error is delivered through
the Binder protocol, matching the C driver's command handling. Failures
to read the command arguments still return their user access error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0017
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..15f829d4ddb6 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1278,13 +1278,15 @@ pub(crate) fn request_death(
         let cookie: u64 = reader.read()?;
 
         // Queue BR_ERROR if we can't allocate memory for the death notification.
-        let death = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
+        let Ok(death) = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
             thread.push_return_work(BR_ERROR);
             binder_debug!(
                 DeathNotification,
                 "BC_REQUEST_DEATH_NOTIFICATION failed due to memory allocation failure"
             );
-        })?;
+        }) else {
+            return Ok(());
+        };
         let mut refs = self.node_refs.lock();
         let Some(info) = refs.by_handle.get_mut(&handle) else {
             binder_debug!(

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-17-c30d8ca0ced4

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

