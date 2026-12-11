Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994347;
	b=vCwN+XkGH2HGeqUPuFxHq9vi4m8hF4w43tzIvV4RbjkalWOPoYkWrwTQ56W+LpsJD1+s
	 loN5waY4C+jorfaKvLKUBmhq5IxouUecc2fklKPSUZkzKxEmwgJk46fFpGmJEEISCVfLT
	 rIRA9Wdo7qUloqY45EOuXcCzifo5yub9d3qXYwtYfl4J0cixX8C66It1ZPDFNEFvIs7R8
	 42EAe7ygiat9ugCVXzhJNoC1L6tZW0/jZQNGXb/LrFs8it2ZN9/m8jXWyDklj5toIrvja
	 aEaK+fEtYXG8kdEFlymrqp3VERDbt0PmVCLdKTGDodAgDnhlXA9oW2HkkBXxM2dHwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
	b=0rSYWSuOHB13nLXHtoiQXuXfgh4vHvJLpvERZzU5Y9hWUPsUUcKr1yOBSRcnqxZf87BB
	 3msPE3u/Rc9xtZOLZLEvJ4+W4F+E5e23PNQ89n5uvO4TdPPq8T1IRY1TtxWObS1zFqqKT
	 dMl7zYIKQCwtNvX6HB/kR8tdK1uaZcQBhpN6EbFxUg6Epy7Sn+VnGvSlthk2L5/+uRpc0
	 LiWmcz6aChwwxsIjcD+G+QQBRJ9CRuuhbnkGxqGmlEb0VidKXEI6DkCD2ZxH9vxYk3RMR
	 YfvC4DZqjeQjqrkDAhPZJ98xXuhYhoHLAiqZ4c2/N1VAjPW5tq0d2CMjGUeR0i5nqfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGslucbs;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8548606A31D
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8548606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGslucbs
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so411037a12.2
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994345; x=1797599145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
        b=VGslucbsO9eyaS7/HySXD+8eImGmJhSPYibtYS7BDAED/nwTHoPOjMg1UnrY3G3POt
         SPLQUkCwFG/dGsZ5N5LpUomCIssOs9/dXlxW4HU5zAsuOhSCslNQKJwT5aLwjbMqQXGu
         A4wqGEoHujNHe9MIik0aauIuUEFt+51TBgkfA48PtoMKDOAi0kxizsxbrCIMVUgzIUyg
         xi45q5bY/i6kXjl700b/wKjpXUE0LzMH2vJWE3rB/xA9QmcKrRorYQV50A/0f5AIVy9U
         4AUvo/qTwWT1OIV1mxoTYV3JZ3QGsq9w9wCoxdUfdsviWu0Aq4oh4e58+AdUW0/Tscgd
         bhBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994345; x=1797599145;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
        b=UnfDoCBpJTf/yO6jXAWCY606SNCU4pGjqC2dp4ILSxuXEGhgUaADArpNvg7dJuOMYP
         WsDhAiPA9Bvm4fI/ic7QksvQW7jbLplIAefs9a8pxegIhsvECPCLP+n0Ds2q6qW/0Ytz
         luxXCTy4ifkwUymyC5Hw6/PH0GvVRM/wGLggeUBeqwy0IY40ZlrTQhgJUfqj2WR9DwmN
         3IXyD7i8I2J6KLq3gecWz1hChcyp721Ba8u4MLCThuC8V3rrcbYYgw4JMb/ZEGOONRub
         +7gG5TVwlTfZh85OD2waLv5nDLgn9fPJqIe6qBBcxLHLZ/BrsZFfn0WJSThIWgczjGzT
         bj2w==
X-Forwarded-Encrypted: i=1; AL+hErFn6hRYXEvmJODggfThgKet61JzQ1iWfvQ/YYpadSZykZ+U64+y4SE9shC+qPR8BzfrQp6Hrkxr+HxzGwj6Mg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FsJ3wsehaJ9l0mhFSxSmkG0iwrSt8Spipez//muZCFXjzJwsH
	PoZSMQ/4pcAs+ABcm43gTp/beWWeTX/cCO4Wfs4ZykyyRP5vWfoWwUxd
X-Gm-Gg: AZFdTZf4BwX6Gai9Hx1SP53SgQWldNdFTLf6Zcc7Wz1lMCCW6/d23BvtV7j6YCTZykk
	medT/AGErP5Qpibz0PclviDlyXTN7RnxoZFoKvwcKYFNmf7I61D9NDCtKj//ejT+pQCio2IHAfz
	g5jRiyumlamWE1/qCGbaA1WacagOsCuNYnVv4EddMN8j5mMk0bhcsHoQAvECQYbTFHVMieZlOyg
	1h4qrZXw+YyI7rRSzipf4HEDc6esdZx8ZGhCSGV7FC56h1GU4dyYV2EtQxGaGfWFNI12uzSwYdb
	X78xQrzGBEH58qNb50mX1z/U0PvRKERPGLWyCyGNDRiII9ju7Z6xPo+YzaDI1B5CP9Yv6BQ7vcX
	vCc3jXFq38z+JDXajeB16+FLX9s0jjyQ8wDEoOm2OWkFcvU6rGIpOyUnCLYr7eqsFNFZXBmf3d0
	EAfOOcTzNZseDQ6OT8vLQr+3WdFXtbVmz6JR1Jx1xEwpReckPTCXMRBPmG5pJOKUfCtw1FyBN0k
	aCojemWYC/Im40iUnec6oE2iAuxdD1T4OHDZKl/2Of/u0dvG6T92EU8SGg9knjh9Ayww/Ef/pfp
	vTxkd8ioEEyeAtVCoZ14v+kHa+ryJev8t83MtIMbrc+E53BeVpdnaVPwLbO8c2sYF0ntR0m1pe9
	r9M00EuBQaNDQvBLVyRO0/bTem2PGFe84GC4yzlIPaXbjcOw=
X-Received: by 2002:a05:6a21:610b:b0:3f9:da1e:970b with SMTP id adf61e73a8af0-41f333bdf37mr2692662637.52.1796994345103;
        Fri, 11 Dec 2026 05:05:45 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:44 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 0/2] rust_binder: use stable thread-group membership checks
Date: Fri, 11 Dec 2026 21:05:31 +0800
Message-ID: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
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
X-Change-ID: 20261211-binder-review-14-15-01fca8f588e0
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

The second patch uses Task::same_thread_group() added by the first.

---
Shengqiang Zeng (2):
      rust_binder: use same_thread_group() in mmap authorization
      rust_binder: use same_thread_group() for process membership checks

 drivers/android/binder/allocation.rs | 2 +-
 drivers/android/binder/process.rs    | 4 ++--
 rust/kernel/task.rs                  | 8 ++++++++
 3 files changed, 11 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-14-15-01fca8f588e0

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

