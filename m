Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133018;
	b=AEChN5SuZqLzl8SuevNjk8dvSL1RXoJOkfIGSrRyCKQvxzyRDWgbiv2IlMWGapl/Z/3Q
	 NIyetQyoAfjGCU2E3APak2w5uuv2nvqLhS0qyA3GZ7Wd3awZEt0hu3vQK8JwFCtI5nTlC
	 /ayHbBubj+7xnytuPBOgfR+M22xkLHjCSyXCOkYm1pefIaPQoXr9RzML7+Ff4Z5c+XZwR
	 25kDqH2YnmHuDMHk/OgtxRioL6Ewf2ZI6TWxCQu+qBWLDJ3EIW54w+BW3PCqaJQ3tnUVb
	 lMXAI51ZUxdomuWa3cQtGw5BtXT8IKgVxqFEXZB/0AIphTUUJx7vdYHogyhwKqwct2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KhN+KiSEJAHBRV9/9E+c8SEFjlKyXeDSFTgyZhb5KNY=;
	b=xyAPo5kqZ0iiOTq0XVQ6NKdZR1nT2465pj0mmROJJmXKoDht/sy/4rjRkBESWggYJuBq
	 9gaIR8TOOhmoMls3g9YVu6gO/6+9tKA1Er6ldrYlzHXR4jVujPOp99OnZibRFP0pV32rm
	 SGSHbg5QYgxSAPCuMaZTABu6VDrz/I1/z3relY9TgkV9Oy6t3oMhzq5N8ljfNjmBnpJjB
	 VDHtp+GBIq4GtYh+Ut12gyfky1Y8sS9oiOZU0wIDQXLP75X7+SsceYZNUmDGifk+QH0zN
	 2PlZg3/E03xX182Q4IKiy4teGy5EtYv7PZcBukrAIeSxhGpLBXhUXvP2xamiikwcViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EXv/r62o";
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24030606A6AD
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 13:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24030606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EXv/r62o
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e00f3929bso6609135f8f.0
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 05:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796133016; x=1796737816; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KhN+KiSEJAHBRV9/9E+c8SEFjlKyXeDSFTgyZhb5KNY=;
        b=EXv/r62ojst6Hb1gLRjpjiFXDVot105RTV1sPgWqV6gwdvNSvJMeysiCVbsTXwn4h2
         gnN+HqglbrgvxkMzqwpmIMW24Du/nKZv/TvpIxfoy8s3hGTTK/+vU7yuC7o3o9J1AYay
         Ra3I6IrD8+bnOhsOlKPXL1WSHxK93NahHhFVwCOO/ZNPHh7NZb+MKUtHeBCyYBqyWVJ0
         wftdKOsARztp47kVE6iUicV5Se8/OtTdsp/JcSxVzGD1Ne8HWGE/Am/+jqCsxw+/QVDc
         M9fpsRfADmt34mmPdQJvQrI5ujbN2JIgt9SdAkpn1bOakLzdDV2fJIpgfquq5S4AAwG8
         v5gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133016; x=1796737816;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhN+KiSEJAHBRV9/9E+c8SEFjlKyXeDSFTgyZhb5KNY=;
        b=nT+yRPPcQij4o68b0/w+dLPU7jm9p+ShkP+HzNQsBh0tdx54coSQ57bRQ2SUJTQBIT
         XYFBaUkL5fAl7EvpNy0Vq/O/YS8U4K8yC8zQUDaYQqrz0zgtXjs3ljzDbxxlVrorsaBb
         ccIqdz2jlMZr8hP+xoJEjIKPJzlNSL/3SN8uKbBxu3IPea2J6RDpzy01PWBgCS9nJBsa
         hdNB6codFcHkh4AfNHqKMQTr8CXtXRg6jERGqYPEF2lPRkW2HoPwkE9fIGXq/K4vRpjl
         JwIxmVE1MpcbUuPDBWVI9TF5Pdy/zwFKZFE6EJ4Dh2lBeYp7VxLHu6uVUg9NOYRrufC9
         p7nw==
X-Forwarded-Encrypted: i=1; AL+hErGtsn4isYYUVB5jVzw4cyyFg5hXRUSmcRiCb2J4d/OWz3sP5FM6U0N4PqLVX4kwbkzMg0OZE9xYgBN6LWIHIg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/GvYpJN94D0u88MtOyFHtwdNkzoTbJZ24rwEUKumdEsxha2BVR
	wvF2IGlR7TBKEEHp28Z5PwQaX/orR8E3OzIbAmLspn5i1w6W7T7VJsRxD8nNMmX0duB1rGcim5U
	EcQihodPDYZ6abzKQAg==
X-Received: from wrvd9.prod.google.com ([2002:a5d:5389:0:b0:4a7:85c3:7bf9])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4aa545e244fmr98725003f8f.7.1796133016291;
 Tue, 01 Dec 2026 05:50:16 -0800 (PST)
Date: Tue,  1 Dec 2026 13:50:15 +0000
In-Reply-To: <20261127120553.1233-1-AeeSec@126.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261127120553.1233-1-AeeSec@126.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201135015.2200077-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: rbtree: call rb_erase() before KBox::from_raw() in remove_current()
From: Alice Ryhl <aliceryhl@google.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 08:05:53PM +0800, Bilal Hashim wrote:
> In CursorMut::remove_current(), KBox::from_raw(this) is currently called
> before bindings::rb_erase(&mut (*this).links, ...). Constructing and
> moving a KBox asserts exclusive (noalias) ownership over the allocation,
> which invalidates the raw pointer `this` and aliases with the subsequent
> bindings::rb_erase() call that mutates the rb_node links in C.
>
> Move bindings::rb_erase() before KBox::from_raw(this), matching the order
> already used in CursorMut::remove_neighbor().
>
> Tested with LLVM=-22 and Rust KUnit doctests in QEMU (372/372 passed,
> including all 11 rbtree doctests).
>
> Signed-off-by: Bilal Hashim <AeeSec@126.com>

Note that `KBox` doesn't actually emit `noalias` today, but it is of
course still semantically wrong.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
