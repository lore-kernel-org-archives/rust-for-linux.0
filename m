Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019046;
	b=ZM+wvySSiR/E8JRwvZAxlghVoE+EUEtHWM+WkplXARBjFjOhGv3u6JdkzacYiLB4qRts
	 Mg60PCRTM2RbPNd6vKNK4X3s+0DYzsA6hzHZeVNtZFHp+2Z/DyCWCke1h0XaFw2lGIrC8
	 JXmJKjuMwuZhiQWc9NNy/fsxDTvB9JNXjdJSate3Q2yDkURzgPUaOy7UZX0qCi+SZjMLD
	 s2f4HYmOrxlxDbQjFj2/R0VRnHToK5w39R0aee+KdY6TI6/KmiCNi3Jz2Vf0Temlz1azI
	 19rdFtbFWIWo+oqwfUYJw1DgHTltNFld6kgaN/Eg0/EH4uaUgB8F7ReRNe4bJLRkzug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019046;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=L4TEb82OuCfAneeJ+ymD1OJD8gydx3wSD7Gb/+eVIGU=;
	b=28Sn8ANvfanRZjTQvrE7bKVaf6fR28djFOICnXkoEzGhx1QFUFpoL3dvaIoQxkMc2dlf
	 I+DWrTREa+9VazyicHl43fk6py9B/iBvAHG8+ssU7KOUrITEr9P4E6P+gjFwZI7cyJB7G
	 nAVhKylhT5n4QgDoCNHFXPuyjkf3jUJJuAVCgZ6g3zaqjDHkh0BMyOovUQyhtuinWXYz+
	 4AstWunM8WA5RuEC0ypclkBCslDGi6uQhJHU/NCMMGKyXqS1Gdi6rnz+VGZFf2RBUc3Fp
	 rs4O0MCq02WLosNeXga6GzwMt4vnWAHhKPqvk2GUOlY0OrK1/kgU+olFRiBUUKXXjbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qo4XeNiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C4D606A31D;
	Fri, 11 Dec 2026 19:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qo4XeNiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC131F01563;
	Fri, 11 Dec 2026 19:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019045;
	bh=L4TEb82OuCfAneeJ+ymD1OJD8gydx3wSD7Gb/+eVIGU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Qo4XeNiEkNFGO58BwhHYH3k+9kz8+RsPcuZCvs4w6Er9eNVjCcP4btxzaePwa2n0M
	 MbZwDHuVGYdmOG9XRFa3IxCgDb9ATzIyP3Q23DjuK/a9Eea8kTBvLxUFjs8ukQA2jY
	 am6sNXNEbH2nH8mM4YiT6/HeSxMLC8Cl4N7wn4DZw0UteshfSvJa9eKqSla7GdEnUO
	 OJDuM9JqYTXIsS56pn60DsOBJWogRiztEeFB4XB0bUehG1p+yy5wc8J8upfnAgrhAS
	 mm5x+iRhfo95Z9MfU6jPGtiuuAo0tmmm48xuIwC+om4qyWTBMs7wZGVjdXmSx21ikW
	 EUO0u5PYGzmVA==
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
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
Date: Fri, 11 Dec 2026 16:57:03 -0300
Message-Id: <179701902339.637975.14248796053452664942.b4-review@b4>
X-Mailer: b4 0.15.2

On Fri, 11 Dec 2026 13:09:09 +0100, Andreas Hindborg <a.hindborg@kernel.org> wrote:
> rust: impl_flags: add convenience functions
> 
> Add a few convenience functions that make it easier to work with the
> `impl_flags` module and C APIs.
> 
> These conversion functions are useful when assigning flags to C structs in
> Rust abstractions:
> 
> [...]

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

