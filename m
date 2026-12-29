Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798580421;
	b=uXbs4lZK1hLMVbCmdHa5kpTsvK28XAbcBSkqc/f3hEquDgiHChfhR1Fy0MHlird+p0vr
	 6MKQD6SUSJOlSPG3raWQmPA370vJz4AlkuykR1Ti/TXaPy4GtKb+O+wc4vWGeQ9Xxiuhp
	 jLn0CBW25QNBvsA9UXYzQK5d3kj6KfaPS+LrrmkvokGblqKMEuBmB1zxiQ0BHzABkyIH8
	 nCRhKuDJc45SDzYekSFnEUUdkkM0AGT3s8cYIg8oBhTupQ71kKL//lPnegdJFueumzxRt
	 evGoK1fmLDnY4Hk2yXVUV+hfD/STZJDEEkiyUCOZs1gxCW/16jRM2lxgtuLAo0d4dug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580421;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+2Q3fbfLQXn6c4fkanqQVh0Ln5/Cm8kzECWSVaEgrVw=;
	b=iu2/hoiYPHJ7fMM6mN/MrzU997blDFdBkNdn0EGHGyYsqjw6RZmB13ogGfy1+elcnUdw
	 CZQsuly+sPdcJib+ZRp7Rw08DSerp1fLPRtX3EKlw7yrM3En64srQ2qlZmNbSqo0+8FDU
	 2lm4i3Bc8COXgp5kcVlUqE5DWG9vZqusQ4SNRyo8xi+Tc4O3NSUhWJbJBqO/stdHzStdE
	 i+U0tDHuPl5KXSDzPLf8Pp9muldkzFKDQfFIGK466lR4L4JAlO1rt5gj5xTV8bnVWaI5c
	 wjwnEqSb2ZPztb/i4s51z/iyozYeVzphpZpSl8UIoVboUyDtwrrMikAbGJOH7gTZ60Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZKWjXBth;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55666606A684;
	Tue, 29 Dec 2026 21:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55666606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZKWjXBth
ARC-Seal: i=1; a=rsa-sha256; t=1798580379; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=oK7DjKCj2B56EOKRd0U0tj5OPadRv4bIwT0LLpllWxkkNOheLUW8wl2XgKhXvGC7JtMr/AtMfEt6umrQ1FrMQqJLo09I5Rx4Mo/jKhVxXMQZr8HOBsksyFAzCwou3i7bJtUF/gEQRO+EsI5Erx/oqyh8t4l8EZNF2rtQ0hKHX1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798580379; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+2Q3fbfLQXn6c4fkanqQVh0Ln5/Cm8kzECWSVaEgrVw=; 
	b=ZvCMafCzluyserQ5muI+/NLyiw77QvPyhfnKO/PxsJEbxwWgdsPwp5iLWjJEoz/mC8ylLtTHmCLvtygjXMqbxyGbDZcQiT3U+BiA1OnNwkKPyXC5AK+d/MdPKS6w+iQbeFCW/imQ6IICunC7RRkCYEDVun8ZKno7B5Rsi+PoZ0c=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=ZKWjXBthOXBv8NVDFBpNDJjcAin+56V0V0BWK7ZZ5hRKHv3+16K5B8tyAdkoIXl/Ci5N5PG3FQKjuYCckA2NkTCIsdQpjCmmGRT390i4Q/iX1I2U808v6SW+enFtgges4BymEUmmtWp1ITILyWeMTIdrqhv/bc0uxmwgEsUOSAA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=+2Q3fbfLQXn6c4fkanqQVh0Ln5/Cm8kzECWSVaEgrVw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798580376370478.5593957852509;
	Tue, 29 Dec 2026 13:39:36 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Tue, 29 Dec 2026 14:39:27 -0700
Subject: [PATCH v2 1/3] rust: drm: gem: add mmap() to DriverObject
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-b4-mmap_callback-v2-1-cd95df2112e7@collabora.com>
References: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
In-Reply-To: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 Daniel Almeida <daniel.almeida@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1142;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=GQZuAeZDRM181Zae/HKfVWclCajrirUcl9NoLhue9BE=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNkmGlNVVVREneUcjsql+b9scDMLvpjfXnH85OL3327fd
 pLX95LtKGVhEONikBVTZDlrb9QjXvXeSHf+/2aYOaxMIEMYuDgFYCLTlzH8r5775eTZGwtb0vbe
 fFFWN9nY6XH/x+SZLg+4W+e1lDjX3mFk2LmyJEqcVU+0Y+XGz8ca/q9smzvn2SsGvuqTs85K8S4
 u4AUA
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

Currently Rust DRM drivers have no GEM object mmap() hook.

Provide an associated function mmap() with a default implementation in the
DriverObject trait to allow drivers to create an mmap() hook.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 rust/kernel/drm/gem/mod.rs | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 00e38e10e58d..9c799482c4bf 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -114,6 +114,13 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
 
     /// Close a handle to an existing object, associated with a File.
     fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
+
+    /// Called before a GEM object is mapped into userspace.
+    ///
+    /// If this returns an error, the `mmap` system call fails with that error.
+    fn mmap(_obj: &DriverAllocImpl<Self>) -> Result {
+        Ok(())
+    }
 }
 
 /// Trait that represents a GEM object subtype

-- 
2.98.0

