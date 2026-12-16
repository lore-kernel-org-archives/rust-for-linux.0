Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797415790;
	b=aY4EHCpP/3fQ1G4izc1DJ3TnZCowQeZwTWLWCD6a4WKs3i+OLF3csRTz4XZ/856+g3Kq
	 3a92QlgAkLh7xIRBQquA2DitAiwTgyH65oLpo8A1+mX4KR90rm22uAasuD52hq8EBciew
	 eR10AVOvnwW5aHSxg7iRL7CZolIsaDzSST1RqwA4hgsAnO0sU1L0VWL+x5polcNBMRQ5m
	 krrAJmBCY9woUoV2sj6W4MTZQ0M2/30kIGmButVDKEI6JajlGsDCZBlcBxv9UUjrcuAZv
	 mcwY/IQ1l6+sk6ETuhRDn7k1qj4qxpheraZ78e86t7sp1FJ0qVBwSxhpd6HHin/lBhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
	b=31ieRYVd5wz0wZeUsiEh2glXLQvJrC9HhO5SkW+IhnaPPyUNOYE2QbnOwYMpeQx4AGLN
	 PK264hp732GsAL32LPMJj1UuiaDXdBBj9Txg8wV34fYsuorVJfja/QTIUHwGtNrsKIgeq
	 L6gfd+7UirefUHuAeMOoOd9XiU6/PEkDd9PME7B7qsi+0FXRknasF1kBxbNg17KM4UEu7
	 hGtHY47k9kIFnimgnPojVBFrspkHyh+VaQADg/jLeWaJBwz7+JgcJx1biQByb188Pj1fe
	 BucKukLhVs9oezl568CW1L9dWvFtGpwiYngetwS917gmEYXVajpyeqONM1bZVS3uVVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="f/+Zi5cu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4137A606A322
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 10:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4137A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f/+Zi5cu
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so620336f8f.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 02:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415789; cv=none;
        d=google.com; s=arc-20260327;
        b=AsolMVRgCm9qFVshtmobv1eW0wmL7sTJPzlqyNU+8LNFmxvQJAVZ+NVxW7ekP67lYu
         mRxx5nKIfes5XyUlArHngg5ouV9qhXKLzYn6fDPJfw72LrbD7WkqssQfdI+vkCblcTUK
         /vgsW+XgPLJZWOHbkPyGep/zRw2QoGa2vOK1aAbc+mBJco0IGkTqWUp5dQ8J0agO0s4r
         BR3Fgb+YOY6H8Q29ntbkzk4kdpUs7QaA6W5I7n8TX0Kh/b3VzhCCQcxmETSx4BWtMuMz
         A7teYeePw6lGxrdDGgA1OTJTVcJhA0r1nn+URj0TWe3KWj/nn1yxNSjQtMmqat7FlLfj
         zU/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        fh=6IeKUg+0nKjW9XoM2RYva8Vj7S+lP0qqsfICGpCLHyY=;
        b=nbfF4PIi3YYeT23f/PpUUj+/0QK3r7YddhsEUQBk0oNbUnpuPvzhJjJbg1RygrATFR
         IWf9bIx1Z5190IqeUypmuC4azwZapnrDYT9yYdYRQA4LaIAhsDeuHBevuQE5o03D0EsI
         G58zOlX+EULtTqQSGP255UjhSOVfJJJtOYUP+1vyhItHRLf8DwUDMW7xvTsBWBGO3Zlu
         Xw0qFbWn4YpxJA/yHo6Hjx0WxtWhsWOKHiqswtQ4/68dbRLhpItvdwbcQXlWaCTEeBdA
         TgS44dEL97FYELjEYTS7TTkQC141OPMIw7sy0uqOIwX2KMNJIYWQzHYrrbsoKA+QDjFU
         varA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797415789; x=1798020589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        b=f/+Zi5cuq4+F9rtXhLdFcUapk6vg57SCQM0W5ROsfKtAuxtWovfo/4GTt+tBEU8uRG
         MoHtOzXxsj2WbhFcMlY09323WywPK9Ol6NCVQkBZhEVCJTCnMTyNAO2G5vB8TPy8YC+3
         djNq6yBjWCS58Ffv8xkMMh+07krHTzfX7NS7lbf0lYqd6TGvFcrsJ0T3+4/9sNSQJGdx
         svQ3nghuEURC+ejrkmUq37oKBPzVNwu1DugxWAUuLVLuksqqm05V178sF/GIP4Dg3lkK
         9PoALF3E7Pr803HFtO6fhjgdn33V3q73XPdwGyurcWwUVia/lZKaNTGX5yOV/xVXLnzG
         RBMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415789; x=1798020589;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        b=mOSSXlKnS8CfqD4/zRt97crwk4ZlObdUPgyibBStBePPlpv479itTlHq4S9HZkaUoZ
         Z9T69+5LkMc2pxiUsJLmrYajNVs7uK0H0cakxZA0wM8OPQf0QNHDBKSbida8IqwMzpGR
         Xs/lv8KvwHggG5CpxT9cjz4OiuS21FI41/H95z1mPOjvWVnVYTISawZelcRzzmJGngr9
         TJBwbqtX5+K9d06fbevem2MDZnAgZgY7gZvdlpy27HT3AnfQ4cAdj1JvF6KHSuITccam
         u05b8zmcZlIMt/+g3qr68f8UhJkbpDcg+CDDuSGBjB5r2XK8vV0CkM+YTz+RcHw41dIL
         PD6w==
X-Forwarded-Encrypted: i=1; AL+hErH8c6D4dpPADXt94q6esX2qcXiUsttAcfBXbM05ELhlECVFzYXQIDb/bDOfvtRzZoJz6Ght1SVQOPdDycfdzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfNB4CNmceRZK8QOy77O6/rrG9aJ3y77qBNna+UucLYJfyIYBM
	nyOoCZyGBY1UA/BJx1O9dZVI2ouM187KzIC7h0tyS0xfFombxmvlqjrkmBqiXfc6lWG62j/hekx
	b7wPaof9MRj+ev5YSrbfT11NS4++VlwDgW4MdAdAd
X-Gm-Gg: AZFdTZeLmc9FCDZc45XHP19FLJ0J2vapIugfNvTORY7CDd9abyTo+M+5Lc9rz/8rmIg
	MVeXSftJU8Vu5pt4r0V9d42q7+BPZ2Pt5d5Eq0DDOQsCekpfl1S/wAyeE4GwuD9WLzUxdXsoBpW
	jvgXVoju0TOHmW4JI7jA7UuDbOadsYtfmucngIX5fDyCNmSWwTmQaSSf2K1E9W5ORjvd1i3d76x
	NJb+QoM4pGPPOSBvyhwdpsegdg9AXsDtvpyf0/o6wToJIC7hfBeqeBX3pCg1G3Shv1hcJQor6qx
	AV1fgu6aI5VTdvyLRpNEOV6CBM+Fbi01fl3L8BVox+Yv+LesN8w4m+uzwVGY8oXa63U+VckbuVn
	8xLfwIGHEXZoGXej1fzJPpG5sZE5pXPql/h8y7jv8Mw5sGWsgItBIuPCB7cABsnYVWgViADQGHv
	Bm20fhT728Pe53M+ud9rLyMr9ZZhbwGxBFZA==
X-Received: by 2002:a05:6000:388:b0:4d1:41c0:23ad with SMTP id
 ffacd0b85a97d-4ea7f0a83d9mr3199760f8f.24.1797415788047; Wed, 16 Dec 2026
 02:09:48 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Wed, 16 Dec 2026 11:09:35 +0100
X-Gm-Features: Aa3M54qRLRaE2EvLLHI7zqoP6ccuxCIRixyoHljQQq7WjtyLo9X3peZw94RHamA
Message-ID: <CAH5fLggYrSxfXnhf18ujjkD+uxZGZUFwkV0pzQ+fdH1J1RX_Sg@mail.gmail.com>
Subject: Re: [PATCH 0/7] rust: drm: add bridge abstractions
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, mripard@kernel.org, 
	luca.ceresoli@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:44=E2=80=AFAM Albert Esteve <aesteve@redhat.com> =
wrote:
>
> Hi,
>
> This series adds Rust abstractions for DRM bridges, both the consumer
> side (attaching a registered bridge to an encoder chain, reading EDID
> data, filling connector modes) and the producer side (registering a
> bridge driver and its callbacks).
>
> It replaces the panel abstractions series [1]: with every panel now
> embedding a drm_bridge [2], drm_panel_bridge_add() and similar are
> deprecated (see Documentation/gpu/todo.rst), so investing in a separate
> Rust panel API is no longer worthwhile. Thus, the panel series is
> dropped. Panel drivers that need a device-tree handle can use
> bridge::Bridge::from_of_node() once this lands.
>
> Rob Herring's comment in [1] was addressed in patch 1: Rust
> treats struct device_node as opaque from the start, with no safe
> public raw-pointer escape hatch.
>
> Patch 6 derives drm_bridge->ops from the hooks a BridgeFuncs
> implementation provides, so a bridge cannot advertise an operation
> flag without implementing the corresponding hook. The mandatory
> atomic state hooks are always wired to the C helpers, as
> drm_bridge_attach() invokes them unconditionally through
> drm_bridge_priv_state_funcs. The atomic callbacks do not expose the
> struct drm_atomic_state parameter yet; bridges that need to inspect
> the atomic commit state cannot be implemented until bridge state
> support is added.
>
> Every commit compiles standalone and the KUnit suite in patch 7 runs
> green under tools/testing/kunit/kunit.py.
>
> LLM agents were used for reviews and helped in planning and testing,
> but a big part of the coding was first written manually, based on prior
> panel series.
>
> [1] https://lore.kernel.org/all/20260817-drm_panel_bindings-v1-0-1f974508=
a31c@redhat.com/
> [2] https://lore.kernel.org/all/20260916-drm-bridge-every-panel-v3-0-83af=
b4f1a707@bootlin.com/
>
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

What is the intended end-user of these abstractions?

Alice
