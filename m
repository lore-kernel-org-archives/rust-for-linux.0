Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798072182;
	b=DRQXFQweW7Whbl5fyaywDr+3vNlh38k24IiaKaIUjBHiMdaCWwLe1FaTu2E4/a9Bfn0F
	 a9UnYsgjubg9ixYU+/MwRK1vGP/49In3IW6xf6Ezk7tVgPIsjnypadJ8zAAvQDRuh55X+
	 paZ8BcY5EPMN+As+Buo0iaGjOec9dq9GB2KdTmqLJu3we9zxgMAgjkSEp2idMBLhrzqwD
	 ByLYMtM0+40ZK5j6lD8cKq7rRR3CCyED1w6zXvZY7praPRhDKTqam162Y5LRr8hPg08Wd
	 dcZ6nr3sa3hXNnxgQB96lYGRzXIHzLLV62VSSYnF0ln73wEAEU4UK87CSF4Iqy3GTxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072182;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XEAzdSKhiNTq+cmdKmJRO+qZ7yMcO85K4iL4QOkHt/o=;
	b=DxhXy0E7yK1b3+Ul9AxYaV+Wp5A9GA3N0wJ4QsuNZ7CQ9EKh2IwPtkJ1TeupOfqIQ/k1
	 PUYW6nMxP3NIephXA8+Oaub7IC7a3tjvPOUZIJAXqOdO+5PZd/J+Lovbynh3JAIJf8rCu
	 c79KvZ7UJT4fyvebvl8pzJvvwo7B0kuEDp//5CPGuCxw3CU2F9Upv3uQZ1FhI7TXoT/tk
	 rP9hXctzQ2kG9Dx1V4vUmELzGow0qETeFigXWAdQnagM/UordBv8aKRFx1uTk1Ww5o+71
	 ZVxpWQv0jP1lV4t2ni0LxFzxXaBYV8R6uhtdoY3jSMoPcZKnFnvbMwrrL9h/ESp6w7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="j31/BdkQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49953606A33D;
	Thu, 24 Dec 2026 00:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49953606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=j31/BdkQ
ARC-Seal: i=1; a=rsa-sha256; t=1798072144; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=JSYE8AKygnMJTntDghIAFw8tLVXw2ARX4SofeVPYxkxVccquuGCE+65E+tz77D3e9YrgDUIGOyycD+kkYIO+AI7cr2AmcWv9KbYGdCC4GhJXq2eNyqYBCy/nGn3p7IVBB65NKa2FpQsueyzs4Bt687GTCXHu/wzLRtcvn46LKNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798072144; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XEAzdSKhiNTq+cmdKmJRO+qZ7yMcO85K4iL4QOkHt/o=; 
	b=msN7T7n3cSFp1xbs9Gk9NtKfzfPOLUXz3fTRLFdOyp9RDd/DeEwomQiWcMSTiyhrWAAXabbAU2RtIu/NXfwmCorwL1RX2/kXYhHFMCmS64lFemgSITJM62OCJjExXAT1wVGvakKKkckFl9yoB/LrZEcyNliDgHgpkjG5BwpAiT0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=j31/BdkQt+yzOgmwj0sWNrbHmqxVBoAxZZFUAr1vev9zG08DKYrpYpNj1MMc6hRnNhZL3Wh6gOOYXZbvKjYAO+D7FF38LpF3ScJMmafRjAnVVcithZ9l3LtlCIozHP4ZenxgNlp1Uxz7NTLnSTp/K/3iklwac3gEXmnOc/SWbLc=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=XEAzdSKhiNTq+cmdKmJRO+qZ7yMcO85K4iL4QOkHt/o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179807214243958.55732240643101;
	Wed, 23 Dec 2026 16:29:02 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Wed, 23 Dec 2026 17:28:48 -0700
Subject: [PATCH 1/3] rust: drm: gem: add mmap() to DriverObject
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
Message-Id: <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
In-Reply-To: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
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
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=991;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=xCUK3fqoPaWTXB/q0bE03K4/qzxb2KPJgby/o9LPdBk=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNk66d7GGvnfliSxzI6bm2iTKM0sWC+jftwuri+28H16a
 14/Q31HKQuDGBeDrJgiy1l7ox7xqvdGuvP/N8PMYWUCGcLAxSkAE2nmYfjF9IsrMSh58zLLlYmK
 LBvaLonZ9P0+PPm3gNHdfPP5/guyGf5wc/wRWSWnXOT3hO2M7Tz2zWIa4q/3HtsRu0p/iZYe/2N
 WAA==
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

Currently Rust DRM drivers have no GEM object mmap() hook.

Provide an associated function mmap() with a default implementation in the
DriverObject trait to allow drivers to create an mmap() hook.

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 rust/kernel/drm/gem/mod.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 00e38e10e58d..fc28b7de73ae 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -114,6 +114,11 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
 
     /// Close a handle to an existing object, associated with a File.
     fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
+
+    /// Called before a GEM object is mapped into userspace.
+    fn mmap(_obj: &DriverAllocImpl<Self>) -> Result {
+        Ok(())
+    }
 }
 
 /// Trait that represents a GEM object subtype

-- 
2.56.0

