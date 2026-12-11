Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994426;
	b=BQtuOWKYlbbT+1dQWJruqKLYG4KGsop1hNXSSFiTZUG3jsCyfvjbDAGy2Nw6oFpG+NDy
	 Zgs4ztMuQlpn6RKOg+hXw0/SpJirWskPNvLD+WNTL0zuTU9mLaJWZe8+CaPsrCadGt1hw
	 aTg7yB8viEzzBUoGhZn4Li0lyQyYUudAYcyZSYtvmtDrrUNHebv3C5HY7lky8QQNHDlT0
	 Ub2O+1AGi9LmLL3W2G7ppsJF/McYwlRtQA7YpljnczMSbDPrumjJJ5nj1GV67xGTgfZ3N
	 jdMJ8lBE5Pfbjrnv7/OLB/VoK/0F8tAhsS4fuh2iaTrr9NiVAwLsLqaQPz3o17Tdmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
	b=3seU0XnWDuwNSOhn2sIb0EFuMXkfrjI96hddwjKg5vJu92uhZolOBTMIRcGSkbUkXB1J
	 oARWXbzmJr0Txh6rcK2c2VvMTv5YlHKeCrOvRUhGznejRmU+MkpDeOnwrJAjTYN77HJkf
	 FEEf5/GFBnqt8Uox++VWRl1LphcXoKa24CaWI/3RnkejMqAySjwlLuVaD7Cqns5Z+DsDg
	 VSPV+3f29kMlOAHr6U2LjUOA7/WYZF2iKji1F4oZRO3WnblFLekVFgoahuuqQk1IQXDRC
	 5NhIECl82ahj3LGAuQrvTfVf3nZNUeyn+4sMo9FPGXQlSNh03eQKaXx+TmVa6WxRFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D8OkrBR/";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D11606A329
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D11606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8OkrBR/
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so487365a12.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994425; x=1797599225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
        b=D8OkrBR/oLr75Z/Pehj28c9A9DScrM8EMnjKHCozSbj4knXQeod6sKrRjVFpUdJ1ba
         fWgpjwM6CRpt1z0wHS3So1QDFyoG3DG7GxaCJYGgjhvHyLo0jXVzQqokSb5opJV+5wMp
         WguU1sc7UUJ5bOzKzjlZO3KF9WG64/j4EG+vVXW3srH+CX5QFbv4O7QWamr4T+CegdMl
         0lqOKZKOPA+fw/ltDTkVP675QooGVCDuXicFwJ9Gx4pahR+BkfBwsUcpu8C4Oloz6JQv
         Buh4g+9a1ubg7mXrnVGVrQzgJK/yiSmU3ZF3A0g4Qw1Zvf/mnIg/U+02nGQDX7eNKGbE
         MJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994425; x=1797599225;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
        b=XPkmoXWqtNX42e+pRD4JUBt5C8TTAbIiZAIiPvD7hxavatLe/gpU+TEhO93ODzFMch
         fR079Zee4q9MwtfJ2mYe6+3mx1+GzyV+jcFzLQRqVn47ui2ghslAQWFwAQgxYy/QzcS6
         dq6L6hg092FTI/zCNqsKXeT8Uu6wu3oZgnJ+azPXsdwHj8OJpFb5o82hmMI6CNBOVw4g
         Akzm4Fc3cUwYPw2lHRjqtCM/HUDFoOFbVyR7dlahFepbaL7smTNx2QabMRt108thSZ7e
         w1mwOrmAXLsxHnwGyJ5RjCWlQaAhLfX/+3PqqtZCawUj9CvB+nwuMunDGS89YlLMHI/L
         zdcQ==
X-Forwarded-Encrypted: i=1; AL+hErHcWZldDRZwA7WcV5KcTBxKeYwXro1M87CCvoWF2e8o5MiE7MKLGFDEnSrqsYShmaQXhaAIGHHCSVGJe/9Xbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPvgNDHADCUdeHcR+ujajDUETJQqPSgYSYIrkOuAWcr+d9QTtH
	vqMa+qzVCuKxKWSU8Q6DKOpM/ZLcyul4pzZx5XXWK6WjFGEGe7Rf3KK8
X-Gm-Gg: AZFdTZfh54YPwD9y8QBujU8hArm0YvBmzXRmhncRxVaVo/jcl+XqtP6k9s3LVvbvnOL
	fviY1uZZKGO9M5HWxwE28+2MO+XQtNfwVlECU9p/Jl8shNfUdSenkmuOlco/bk6VaKiPjm3hY9Q
	AsHTiuoMI8iIFv3Vtmsnr0ilc/YTtVVtjtVYzzXmjqmyfNuxWoVuHfM15cyAG6751sR6qE07UvN
	gfV02rJ9bUf/UXOQb8UDICQ4pX8fGSykewwATJ1oDH5jHkbqmFeeI8KbfP58a43FH1efsgFgaqf
	CHCAqpbYlDm1MqBKe6GBAsl0r9PxOXeO3dKtcsu0zcYmShiETqOStxEEFrlmqazjnfntQOWMgBn
	Bt3dHRXo5hYQN57dz0u7sIZpUxFhUSEmmQxZC7alDFczmxXbYKaK9K4ZjFe1lbj2EIyt44dObif
	HB+urpXXiImQZHgGzWJs/og9FyKfB/KNVmMqpD5q8ea1PlU+X62IuHY63OIFYlo+O/E9T1yMptu
	MpFsGGHQ/0fZfy/8bKbnLvs7f5/edPz7csvAo/s6udUnHBGKSyvGdK74z4pLTlLxrQ96W4ywfBT
	5E0fxZoHmdEUkB8ZBhbGaQ2HdCdvBOJ+B26m5Y+GHwtMw3ZVDbNVYkpZ3JcsEIl8IoyYgGm3dog
	oDI6SZ97/X+PgPZiH6puHHCrIFhKBRGZdE2kcoRC6DHZ7z0Q=
X-Received: by 2002:a17:90b:4acc:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b8ba8b3b9dmr2207265a91.58.1796994425536;
        Fri, 11 Dec 2026 05:07:05 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f206dd2fsm1774546b3a.31.2026.12.11.05.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:05 -0800 (PST)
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
Subject: [PATCH] rust_binder: do not send a freeze-state notification for a dead node
Date: Fri, 11 Dec 2026 21:06:53 +0800
Message-ID: <20261211-binder-review-20-v1-1-d39397be938b@gmail.com>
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
X-Change-ID: 20261211-binder-review-20-6f6f77c25a76
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

A freeze listener can be registered after the node's owning process has
died. Rust Binder queues the initial FreezeMessage and reports the dead
process as unfrozen, while C Binder accepts the registration and skips
the initial state notification.

Check the target owner's is_dead flag when delivering a state
notification. Use the same owner lock as the freeze-state read so that
a message queued before the owner died also observes the current state.
Clear notifications and duplicate-listener accounting continue through
their existing paths.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Link: https://lore.kernel.org/r/20240926233632.821189-7-cmllamas@google.com/

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0020
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/freeze.rs | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d818..4a866eedf382 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -120,7 +120,12 @@ fn do_work(
             writer.write_payload(&self.cookie.0)?;
             Ok(true)
         } else {
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
+            let owner_inner = freeze.node.owner.inner.lock();
+            if owner_inner.is_dead {
+                return Ok(true);
+            }
+            let is_frozen = owner_inner.is_frozen.is_fully_frozen();
+            drop(owner_inner);
             if freeze.last_is_frozen == Some(is_frozen) {
                 return Ok(true);
             }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-20-6f6f77c25a76

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

