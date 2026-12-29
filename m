Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554146;
	b=uC39gnEZEHoUrE444z433ScLa2BBK2/JaLAF50195csdPzSV3T7q83v6eV1z0yr1DaWH
	 8xRIfJt/Vf0q0LX9K1I1XuO5c0DrJDovz1xSVkohQJpGxDdghvxJpWaV+0ofSoK3xMaPc
	 MLRjDVB66+NsenuqwpxVdHzaVZXZ6vGW9sCmd52oFcOiOnX1yYoxAVS4iC1xzah8+bZqi
	 wK+9rLHARNj9ZQLeNtdbrXeOfNtdxf2NNNFWMSO8jhwoHnGk1vIEWpOIyc1ijc5OZkjTK
	 giINZPhu3CRd9hdRkHuwa095qi9KPSzJBfTszRADRwFFhcQ+zUsgJ2x1fhlOs0s8iCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554146;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=aWEysYIz1aPiLcfnSsw8m/K9loKGPOcToHvh9RMT9OU=;
	b=f1wkRrGP8av7LFIYNLF7xPsfIBkp6cGgGW2bliJtPb+OOvqL0CduUlxKH1riwP/wq7T7
	 PmKMK4MwW/GZdqvFWQj9Gbh0Wv6MEmGnkrPzrdxxBeUKhgGrwqwwXKy3z3KO5mh6UdOOq
	 hQAHebVhiTA86cKsdW+gw5blmcgD9XMhKAcskjXpqTgyu7dYZfqXjuDwzkZvjuYoC06J+
	 MJ3xz/lOByQUaHxbK4SLDA+5Hvbm5TRIpmTxdRXNh3H8EQhpdVrmoB50eoDmtXcCTyEbL
	 qPYxMN/GP5Sr0cPNtZuwh+K97RauYuGKuNzD2wQEsMih3UZANmRrvAPfKZ48xYy4kmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6AggXUp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EAA606A683;
	Tue, 29 Dec 2026 14:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6AggXUp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAEA41F000DA;
	Tue, 29 Dec 2026 14:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554146;
	bh=aWEysYIz1aPiLcfnSsw8m/K9loKGPOcToHvh9RMT9OU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=f6AggXUpOFyERhkTPdztipWUq1RutKvPwcyGsr1bpjhYR3FiVtCW7v62fT44rxU55
	 94NsC3ghbpTTIxQsDga0ifICo8WKkxEMAIjU2mOzHaLE0/mNlcJkEb74PuwzaI3DcK
	 QpQvIYqYGHLpZzlJzEPXBKLAKhwSyuICWnLgbwdXzJ/lhwj/LW2gDVnGMds7WLA73z
	 dlTsiWi02UmTwD1yT725d+zi0xJdmVaX3RhqfTAhfkwsAvfBHTA8j4KeZ0elkpgqek
	 AaAyEebd+aH3HwCpsFUqsvQuGJGKDGJYnhulJSG0xYK0pbzxT0N+RrfBzxvPFm5EoW
	 6DJzE/ev6IywA==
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
Subject: Re: [PATCH 1/3] rust: drm: gem: add mmap() to DriverObject
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>
In-Reply-To: <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
 <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
Date: Tue, 29 Dec 2026 11:21:55 -0300
Message-Id: <179855411591.399687.3202809901021684809.b4-review@b4>
X-Mailer: b4 0.15.2

On Wed, 23 Dec 2026 17:28:48 -0700, Deborah Brouwer <deborah.brouwer@collabora.com> wrote:
> diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
> index 00e38e10e58d..fc28b7de73ae 100644
> --- a/rust/kernel/drm/gem/mod.rs
> +++ b/rust/kernel/drm/gem/mod.rs
> @@ -114,6 +114,11 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
>  
>      /// Close a handle to an existing object, associated with a File.
>      fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
> +
> +    /// Called before a GEM object is mapped into userspace.

Can you add this? 

-> If this returns an error, the `mmap` system call fails with that error.

Or something along these lines.

-- 
Best,
Daniel

