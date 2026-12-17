Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525984;
	b=Vnlylte+QbyNYSy6czkQyznvKdvMPgUekUR6sx4mqDm1dYxRol+T5B7x5avnl1OtN+be
	 yuZQ60gzzRFwTXKEmpoft93cZZKNVNim6De66FE+5RtC7F9fUDMi+ybzOaQ2AfJ/EkbzL
	 Om9TDBhytZO58g8Qljy9fl2seI0w0yafOh+fZ5NK2EnyGWHPCV/VO+47swNpQef/+g2ym
	 s2waY0QeiMuiZifSEzoW/wf8uiaM2n4uE6/QPX1sSPOj0sn4/lnVmCh5IwBVXQK4IWpBb
	 +ZZZ7TVkOX4mMigORA/CX09reS4NJfrvZZbmEOIPdzSWm09mDjOlH8BCNCtR9ESCQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Opz8P2d1dOZgb4vRoTcFT8QB0wyMxC0WZUITwqH8Usc=;
	b=j/ZhpplrhICUxo6TZQhGfxuJ7K+tpTvCGCxSmwMc1dsz8IBRgYQAwlhDeFky//qRNlOk
	 V4xFmhHfCcEx9ix3Xe6KXrHp/eZ+B5gBya9PqFX/trLqciZ4+Fhkvji8ZEuiQFTbmJGGT
	 vKF9whZhxZU+XacENAFTecbWZAT1xjn3Hug8beX6vUW9bGSMPbydfPHFP+yLU9+nYkR+L
	 Qxiy1tV6/D9HgUbtJhghFkH2hnRVDOLSSub6mA0nAXWaijI1t7ViChDXxf2Sr//7+Ob7Y
	 3Z9xtSxeG0pyt5fMAq9wQx0yfaqp4zSKYgvCeIk1qFvAnhR/GRsutF8daQbbjY7a/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EDtyv6DC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F7B606A323
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 16:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F7B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EDtyv6DC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so7554945e9.3
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 08:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797525983; x=1798130783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Opz8P2d1dOZgb4vRoTcFT8QB0wyMxC0WZUITwqH8Usc=;
        b=EDtyv6DCT5aTQutvhHOhbTc1G57HS0a6/U4Ftgp7xkA1EuqWfZDnSi3T/b9uJX2FZy
         q99VesrWandyA+9lHulgx68+8bNOt9+oFMY2BKRUOme3Dk0qjIsfHAiaDmfnD+s7bdkF
         dFGxLgBzVJ0sNEmX6fQdZlhQk4q2oNkU8vhwJWRavcr+gtlAU5FeLSWbukoLqm/y3SZK
         VuG/TpVmIC5z3GxeiiGJAUgRSeV9TKfLrHgn9vROnuOVOBYQS//Y/6VqK592nawUPOju
         llNHKXvXTnECGM6+1uGcbvoVuaU+ggIU6Z7zzkNMeVUiFts+fkM02ftlkozJnP5V7aN9
         jejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525983; x=1798130783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Opz8P2d1dOZgb4vRoTcFT8QB0wyMxC0WZUITwqH8Usc=;
        b=EIhXtCMP80Z1LxqTT75ur6p9pawx1t1Xpwr4JaAkxQ9wQY/eU2Wj1pAwEk7KaDF/lJ
         Xvv4pCltkVjynEYMcNFVBexVgLhBv0zvQtQG90NzrPYjDrhlwEouUrerh1gDNlu0ZXrk
         QPn9Y/bhzHkAYrN+s071sWAPSNKVVJi/vcZ0IXlq6eXxBrSgsL2sSBTfkhIhaxO4sk2u
         zT1lV9pZDCxuzrv6Txi2EFVIAS6/oKipKyWmFB8EfW/3mMSU8JJwPxAuJN6LQgVlNJqO
         rTOWUFxg11LtEEW4sykEDDlXpe47UtBT9dSRl/kNMCZanDLvQZYoDdvjNgWRB5qwe0lr
         gYKg==
X-Forwarded-Encrypted: i=1; AL+hErFvZ4tQ04BWuGfCYc7DegSiBRqBLRBeqZYyxmaiXrm5Wnak1htt0K6TesiYKgnBaN0NrGmG3ASrLuiry6PPCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7/NMVqEZUFwNwLn+fK0SxbaEQChe+YkmWycGG0xK08BED3U1j
	IyekJgGnPwVJI7LId1l/Ei2ILczQwIMCCN6c2e9GiOLth00kBQzMR9YiUdOffHfz4r4=
X-Gm-Gg: AZFdTZe+Sdttd3KVJSrkpAicl3ydDmawHAnUQHsYJoOFR5xuvjGQZS4hyiYRsMBQKrJ
	cAwR0pfD3Jn6b7xHS/sUWNJH625a0NA5NS4ewr27hmze8vbAJCyrAtU/oGgrEJuqG88nmBuzM0E
	08rTCKJZJWnxjUFV3U3oXqLvy0nOzs5BhATeILoDOMz//9XYfdDYEICVmVJ0M6oKwMvqRIRhELc
	4JSP+IZBFm5D4HlgzlmxSkHUDPDtByb2rmG+oBH1W8B7cG/BS4aqJVTLAs7N9aw/npBkqbjoNp8
	o9iUNUwO+I5Vhxe6+NpSaecorv+r4dWTg9490drqi9C6pacrOuHio9gYqcxNK4mymDSlUiq4P0f
	iAQ/n4C2Eyius9qTjVv2EO0kOz1HIKqHxXy2WbV2WQr7ELe+tJ26I03a79WZy0AbGm+NJBhX6EE
	/k3lIJqL2epY/22N3k7UHpQRHLoJxngU9PYV93/aXOR3H4jnJisCr9T1qobN0Y9k2vOMf+AA0XP
	9/FmUEqLQUU1IDWSpC9GhSRGwWOYBLNuGgYjGp7Ck8rbLVXwEB19yAj2RWgwV0yIdornG5AO21K
	4c/JJ946U1bZO2S1FE/vLIVimzSibNxT0v6XOZI6lovXQaAw9SbjnhfxCQ3fJOfWcp2fwusdWHa
	nc5MBoE4b0Us=
X-Received: by 2002:a05:600c:621b:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bd9e0da903mr43475585e9.24.1797525982600;
        Thu, 17 Dec 2026 08:46:22 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36c6bb3sm1512125e9.1.2026.12.17.08.46.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 08:46:22 -0800 (PST)
Message-ID: <63048bcb-ef0e-4145-8368-643e4ab6f281@suse.com>
Date: Thu, 17 Dec 2026 17:46:21 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/4] clean up EXPORT_SYMBOL_RUST_GPL
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Giuliano Procida <gprocida@google.com>, Miguel Ojeda <ojeda@kernel.org>,
 rust-for-linux@vger.kernel.org, Alice Ryhl <aliceryhl@google.com>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 Aaron Tomlin <atomlin@atomlin.com>
References: <20261112121512.1670347-1-gprocida@google.com>
 <CANiq72k5Ooyoz=yMrXJdiMaS7x3yhenwYQY9L0-Ueu8pO1NwUg@mail.gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <CANiq72k5Ooyoz=yMrXJdiMaS7x3yhenwYQY9L0-Ueu8pO1NwUg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 3:51 PM, Miguel Ojeda wrote:
> On Thu, Nov 12, 2026 at 1:15 PM Giuliano Procida <gprocida@google.com> wrote:
>>
>> This is a complete rework of the previous series to switch to assembly
>> as suggested by Gary Guo <gary@garyguo.net> in a review comment.
> 
> Luis, Petr, Daniel, Sami: should this one go through modules, or
> should I pick it?
Please take it through the Rust tree. The changes look ok to me.

-- 
Thanks,
Petr
