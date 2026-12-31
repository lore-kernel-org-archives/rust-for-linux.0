Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721978;
	b=XrBFcQAP3rek6MbtOjqA0+Xs5AXDqI8/tTabtGI9Pp+ybBjal0HnAP+ILoqSD8z6hQau
	 YSV2V2FlDa5ZLrQC7IZO3gAGJjY6nwFLRsqkXgPoqQW82Y2SJvYCzjqYNtBthQtHG5Gt3
	 3pJoW39rTdPmNKWijmQIxIyY69AvzPt7twvtJvjre20WEBsS0xkxxaG9EnD8381sbDMBI
	 0cfCS/BRZMap6fweTocm9kaxCfv63WPLqHBfFPNTEKbvP6oLJQfGxm/uh5iM9PEUj5HS8
	 Dz7zZdjJxJHcA9w1uYh6ILocn+Efof53UwOoFyR4ZXnsjNnHfcO2iroPwl3I66FOMlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lhyk/u/pKoLRvZHrkAwtpb0kesCiUVbl+2CWNCwl/+Y=;
	b=VKd4OPnSfefFVk0rWsFPAA/+f9EgVwCv6AgdD1FmzHal6g86b4DgFgo95XOPrH2/xmX+
	 +GxOIGDgzDjKpdayeW99kf7hCQOfhfQlnkFpFuQzN5s+YdzEUz2WYb9tO8w9ocqeQx3MS
	 nzyGd0fciLGkN7j/jv/fM5NE7ynCYZv7bpYm9sXr0kpTXrDM4siwc1MoNA4SS/UdXrwoT
	 Yv1xtw117uj/OAfmwu/13Y2DA4Nii8dRngxAa4BLmosYY7XvO8Z9hFUn3XafcOrS5MxaE
	 aPtNvu7/EcaS2OMxkf/zSnOd+6gf2PJ2ExTX6350vuk7RC7yKOtiClafG/QNk3SDWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZGompin/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDA7606A31F
	for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 12:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGompin/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2971319f8f.1
        for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 04:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721976; x=1799326776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lhyk/u/pKoLRvZHrkAwtpb0kesCiUVbl+2CWNCwl/+Y=;
        b=ZGompin/TIqdjbKySgtwPpyzF3Nq5Thb44gohKQbQ5LiXIQh/LB08igP3NY3sVR/eP
         oPbiLWt0PRt4AzjcYdsUJXUCiHqmFqkAwdYQp5C6+SIRQNxefXRSUYG+SaE1dP0PF46P
         QEpan5CdeoVusotjmsSnOf2nutbgsOkQIGbr6b8R67jQGQ+g+k0Ikf72oLKs/JTGUtbv
         qnjFh5JLHJx2dB93wN3y5uIhu+a6p3nfCV3zAiolhjRgfXgkm0x+y+0r7hebOf71gRiF
         SD6kZD6sb1xX1bQUQO9C2RGQpkqo/qaM9OfyoDzxiShbIVzzt3vGGFrlZ/jpaHnnEUVq
         tjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721976; x=1799326776;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhyk/u/pKoLRvZHrkAwtpb0kesCiUVbl+2CWNCwl/+Y=;
        b=riCSFcept8rEiNbPyv1ozfmGal5awKmTKzV6uRvfv25XnVkikcnEOmDiuBQAV2hhEB
         d67p1bGmZRNAQ0nyO6jzx0gWQC3FslA5k75XXiUQXnpnHeS3/LYsdyiCmiZxZHXlATTV
         Bep1RVZaMq+/wZHYfdtkegWx7UdiXpl8VqedWhJMwjvATb8xHUzg7GFjRXHk7qTL8EOI
         hBgonDGmyE4zvxkP4UbOjma7APgectt3yDStxP8qTgKgdF59vjH9T5POdf3ufaVNtnLm
         CWXVzp2GXbEJHOoilT0tPhxLtbjXKC9WAkh1Kxv949v1Izi5kTGYMdLmPKt1tcruddxV
         jkpA==
X-Forwarded-Encrypted: i=1; AL+hErFDlHQZZPqRbtoiWU3pX/MxwlDODHdMr9rCzTbmfVmYu/pL/esSv5q6uRDovxGPE4z7Rhdh+a0Hjb/3rQqtJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6fjUQ4IW0nfeNH8z1NDmibBqry12AL3jxLRa6D/crUZhsZ1et
	Wc9BxCQ4l86oeFVhf6vOm2ldDEEmp87TJkFD8HFE6CjzkbHG/3Md4eq4WE2J7V2g
X-Gm-Gg: AZFdTZcO+31yL+A1FjCY2V7XcWsBTb8QBWcfD18dajJMymufgKfQz+0yIaKUF9oRqYx
	NFzsw+KMkZqBR9XdGMxNGT5ssFAK75ZOFwQJiNoOieOjUh0fr2DAXLqwSOOW8ghLclV4ggTbtfS
	u2QjaTv+0e4fXSPAwQzILlcUhgEb89S8H8nSZkQUKVlDVRy9agchwRVhe82f5oigulNB1Aad3D8
	y3MhkTZatqgzu/XDiU5x6ViwjTF9C2nFvHu3XDQPAec6rKWT310qyjnhJ/xIMsUpwSd53EkhSx/
	rJAn9F25D5DXvFgw3KfN3hzIEL80eADqILotXHPvfnIhNZeEyqlUG53M9GLHwVz3c804WCDA1IQ
	iQFhPGx4kgLbo3E3zdM+F9norfjmjNpl8G1LmGzOYsfGvv8vJAEBl4fUFxwWP6TyatnQmIk/Ag6
	eKFrSVnMqp3KwQWOp1QHvEUk+eBuWFbCl9aSDijcspFqWlq7DaWmeKI3q91Fw+idimMMS4WMWbB
	qcsGoVMtrCZ50gmT7zvQeB+h8oJ7CL+KdK0ekAxqpG7aQVaA9rrAFl63G6oD+QUqdtRyeAf0j8c
	5i3qfNOsbVY0fLe6PKLU70omWg/IrCMIbaLRYxaM41Td00KZKyqL2Js5AOqdEK+ZvY2NErBGamv
	GsOvPPrnWooWSyj895Kfv61ka6JZ2TFuZQZNM5S4=
X-Received: by 2002:a5d:5c81:0:b0:4f1:515f:9a24 with SMTP id ffacd0b85a97d-4f1515f9cb7mr29751082f8f.50.1798721975987;
        Thu, 31 Dec 2026 04:59:35 -0800 (PST)
Received: from piko ([156.203.155.175])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm54177052f8f.45.2026.12.31.04.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:59:35 -0800 (PST)
From: Mostafa Mahmoud <mostafasensei106@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	Mostafa Mahmoud <mostafasensei106@gmail.com>
Subject: [PATCH] rust: print: document SAFETY comments in rust_fmt_argument and call_printk
Date: Thu, 31 Dec 2026 14:57:35 +0200
Message-ID: <20261231125735.237371-1-mostafasensei106@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Replace the placeholder // SAFETY: TODO. comments in rust_fmt_argument
and call_printk with explicit safety justifications describing the %pA
and _printk contracts.

Signed-off-by: Mostafa Mahmoud <mostafasensei106@gmail.com>
---
 rust/kernel/print.rs | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/print.rs b/rust/kernel/print.rs
index 0d62beeed..530d3ded1 100644
--- a/rust/kernel/print.rs
+++ b/rust/kernel/print.rs
@@ -29,7 +29,9 @@
     use fmt::Write;
     // SAFETY: The C contract guarantees that `buf` is valid if it's less than `end`.
     let mut w = unsafe { RawFormatter::from_ptrs(buf.cast(), end.cast()) };
-    // SAFETY: TODO.
+    // SAFETY: The caller (`vsprintf` with `%pA`) must pass a `ptr` pointing to a
+    // valid, aligned `fmt::Arguments<'_>` that remains valid for the duration
+    // of this call.
     let _ = w.write_fmt(unsafe { *ptr.cast::<fmt::Arguments<'_>>() });
     w.pos().cast()
 }
@@ -109,7 +111,11 @@ pub unsafe fn call_printk(
 ) {
     // `_printk` does not seem to fail in any path.
     #[cfg(CONFIG_PRINTK)]
-    // SAFETY: TODO.
+    // SAFETY: By the function's safety contract, `format_string` is one of the
+    // valid, null terminated strings in `format_strings` (expecting a
+    // null terminated module name and a `%pA` argument), and `module_name` is
+    // null terminated. `args` is a valid, aligned `fmt::Arguments<'_>` that
+    // remains alive for the synchronous duration of `_printk`.
     unsafe {
         bindings::_printk(
             format_string.as_ptr(),
-- 
2.98.0

