Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144275;
	b=vxZ91FnV19/QwFQ482tK/XuB/VaDqkGfxwSMcSdY1EuPFsHVaA3mscuRB89U7jJE68HR
	 jg4bbxZAn0H74wH8GHIVaDF9CNtp8haO7a9t99CLJ4/Ruq0U+7BIeCwWODMu9XghqhRo7
	 yKbQSTkmymfXSprae7bVT9JS7sw3r2vtJUDx26roR4w1q9gVf8Dst1LhQR41U0S0WHj7h
	 jxE1TGSHPA1gLlv9A/9zcJF++4USlBmyUeVxOe8c0kvnbzJUpn+8p+WuVDTVMsL4dpi9z
	 dan4XyPVZ6mSUgDGdKfelduv81suX2XOgC5m/ristG5kjJhCJVHY2NgHvkKk6LN22ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=qJMGrqCsnKHwmkFRVVKAoBs+jC4wVRiOzY/Fl7acM+KHRlx755Iow+ZZcSSntKURVg7u
	 xV2JCwq3wQRET/68RxhH2gsPbqSjgvlzesU5OoaT2OR/NX4Ep4ensa/MCvZNrnSRoa+hI
	 2CxSzZAvZeDlCE/rumDWGOpUZq9EUalvvFwmvz59TyJsJX5QpDFjITt3D10R9auqrJjVi
	 uH4l8JhoUgb18T5A/vw3vjCVFvPL5VHRihK6uH0IDQXLpfyi+2mDSIHsbd2FWPZDGlC1e
	 FDzdl5JK1tU7x/gSLp6Na/HXJ6DQw1wVCZm5BRwT/ShKh3OsAgECLvhJW6WNZ8tHqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSPB58xw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C561606A31A;
	Thu, 24 Dec 2026 20:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSPB58xw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFEB11F000D9;
	Thu, 24 Dec 2026 20:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144274;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kSPB58xwsKfsaEaYqojyrU+XUU6lQksY35RYPRfMTy0LWSwD78XROc8t/HFbgFmgt
	 5Xl0Zr53PFbbeuvTg2dOGPTIhLCXl2GYBHgbQuHmHzke5CYumN0LLh6oUonBSya0yQ
	 5Eg0LhFVMjMuVfnqg+s0Rnagnkj63VlsBaLInZJF1JY1QTPmFf8V4EP/mHFUHz9M++
	 vM4L/QShMN1GHk31NQUNxKym+QUiVaNr0GfF2+/iTECJCWAfMAojiOMvHBm9zgeN2m
	 94lshlPBHXJs2lsr/6Ilwx18/wWomKnr8xHl/LTvT6dGjsaCUDYxEWGwD4ZSrF073i
	 qOT9HICIXwi2g==
From: netdev-bot+sinfo@kernel.org
To: Kyle Stanfield <kylesonfon@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Miguel Ojeda <ojeda@kernel.org>, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org, Simon Horman <horms@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] rust: net: netlink: handle error return in
 Family::has_listeners()
Date: Thu, 24 Dec 2026 20:31:13 +0000
Message-ID: <179814427320.3287.692676958423647093@kernel.org>
In-Reply-To: <20261224202427.61403-1-kylesonfon@gmail.com>
References: <20261224202427.61403-1-kylesonfon@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
