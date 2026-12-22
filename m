Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934441;
	b=YxDsPqjz+07QsLBLKxg4l5p+Zi8SXgGI16DhIgtm+MhSZbNnJ6Id6KsDTVvZcPxuEvjj
	 bniKkRIYOYhv71rQBPTiXJb6aM6cNVBMX0QDUIhJZjVwZSWPjeuYVfIjSCzk1dxr16nys
	 nOHbDIm2sqS9B9SBd0VwqU4exGgO7IqoBDcBCSjnvmoVV1BR2mmoo0m86TbbAL4Y+pGPG
	 HDepbeu7EV9xZ75hlNUGdNJTPi0qVCwszqScYLPJGGFBkXGbZGZqrzsrYvg0BQk3foJXX
	 KNHtQFI2Pi+20vykJ+kAKCEt2Ms9xELqctWlOQCNIIYrvLvFwWWVkALmf5txoi1/vdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zqakZeVHMxfYj6/mhD4R/E5WkXSO3U4EPDPjF7GPNmA=;
	b=x+Pm/x/p67bVwNvngEYUlme2t3hHGG2wFwNIAYWrvJxT+wSF8KXt7EIXSNq9uKagTsFe
	 kFHxLAmgylp1Oabl9BIjZPL8s2PCPCZoyrUlWzSHxht3dmBjlvid+m4WshXilOzLckzSz
	 PElrKgXKI/wgSHn9Gh7BL6YMoH16yWxoRw/Ak/NBMI1ohZ7R/a83yBAetpiU3ZPbcg7yH
	 LgQCOvnNAkKtdsEz3A+fcZJ54yIGHRXI77OPMKT2Fl+4kpWFfQERXE9uHwnvic1Ddc+0X
	 n4hNnNzLuht2IT0W3jAnzmj6OZmpTkMzfb+Gxm2Hl0v1kmvmtih+NMRrjm3wlSXBjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DLHoASeQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F81C606A31A
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 10:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F81C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DLHoASeQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5653125e9.0
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 02:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797934440; x=1798539240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqakZeVHMxfYj6/mhD4R/E5WkXSO3U4EPDPjF7GPNmA=;
        b=DLHoASeQcTeEa5mjjQrn8sooFvT2QHJyQQDT5r3ro0afLi0cwc1AsMVpxOvjoOYtZA
         L36vOjEiiD7DgOIBTqWfevRovcCmvaU44HTvSKIjPFBygBvUnBASZjfedrCH52wHXh3v
         305ZGt713m1ZxVnhBsOVjTQ9ObIQx3AZT2YdeqZDN4AEG9OFP1mVnYCpe+hJcLz8HlK7
         2VSYG8RXxzoFn21GauqXOX6AOKQ4D+leoI64uggqM/kqpBUN5z/I3o3uFBF3btWKFso/
         QfqLZEyTnkSvYl/EO+QRMF+GZHqB3GyBZNWA1IgZRBr1MO2NPHIy9k6kpgRhVTZfiDno
         Gq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934440; x=1798539240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqakZeVHMxfYj6/mhD4R/E5WkXSO3U4EPDPjF7GPNmA=;
        b=dPK1P2cXbcwsnOOn0C1IfR1tN+eBaW5YHh5xEzUY0xcGH2b1LucxmyR23BNuQVQaB0
         MGV15bR5lDUrirQfTKg+/5HkdijbuvcshVp5SaTeCESVi1MyW0gmWLe355+LgzKBvKVo
         cpLqm6SF1N4f2vA29qx24SdNktnoc0fqM6i5yZUkNFr38ajQ7RCVF9600RsvEn2fWAnT
         VvBSTtpNz7vCOLdO9plo870U4jFD1ttPHXjvdcUvQlXZIbOfnvBWeiSEzt6+/VQ9W/38
         0ow2eD2RUVgeH0gvukxdSfgZhcnZepl37PEQMVQ4ubAiT/0JGN2RRv7L+MiRP3slMIKr
         R3Kg==
X-Forwarded-Encrypted: i=1; AL+hErHCMylXeMsqzd3gV17i08GJcLAwzM+sThj2j+t7hzu57kOZwA7p0SJVn4fJLookiui/fTrxN2cBo2y6406Asw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqLi9JmwRwhSYslLIEEIf9lf7QFTWP3R215HSV2Wt1wOKA8F4x
	PJ+kj4rWry88i5BNrFWQF3wBFUVQDH9Fpi8H3KzXhdmwuMcR2ORiSadGgdkDjEjBoms=
X-Gm-Gg: AZFdTZcGfmrirkXjqihx9PH0MlrUwIXn+pYw/AiXwSnReJBzSwTX6r3hioHdI16amWv
	k9oVnkmQcF/8DjFHuvdGma/UwWIuxojYMIBKtgjqU9SYTEC+me/fXyFWbVvDikfMU6oRkgVADdq
	Sjvw7j+UfSXGwa6bG25lPKXi3ey53VUcBQlnSe7X66CPvggtMeJY4zmcbIaYInZaMO2PlRuuHeA
	bkJ2eeH++plCILfGVvBm1WM8uhWXkoFfvC38nCKFX7xcga5ytelC2Bf+3A92k1W4iQkMMPhmov/
	FZQl2IgMa/q3GTE0enX16Ng+gaiagPiqW7XyLQ2xFcedqtARI0U2zKUnaBT1it9HULiY8DaTVra
	rqXMl2x8EVcYHfv8TSLL/COYBdgFMRsZqGyMufsWq9n1jcBJmk/2UJ1ST1zrUqXdIhWSpaY+zIk
	BC/Rn2ga8rfxz5kBk9i24qvbtfA9qFoX2OiwOJAg5HhNEhTZ5Y5E92hVmM8J2OAASAkiP9Shc9k
	aO6lm2cPVaVe0WzDq52bSizwVbZ+VzNHUZx1XVDaLtCJ0LNayi2G4835TaKQdtv83tXt4QB+2qO
	UGXnNXQYwf/ERGRwskMyf8cSApY5XR7V6kEpYkCCazuKkhA6oNXT2QOu9CL/YcvndfEOIXBYxZD
	fYzuEpsP9+3pwjpF7wtYkIJ4eZlPc+MxG
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr27820355e9.14.1797934439618;
        Tue, 22 Dec 2026 02:13:59 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm249958205e9.4.2026.12.22.02.13.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:13:59 -0800 (PST)
Message-ID: <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
Date: Tue, 22 Dec 2026 11:13:58 +0100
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
Subject: Re: [PATCH v3] rust: put C helper exports in a dedicated namespace
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 Wedson Almeida Filho <wedsonaf@gmail.com>,
 Giuliano Procida <gprocida@google.com>
References: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/23/26 11:46 AM, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> The rust_helper_ prefix marks these C wrappers as Rust implementation
> details. Export them in RUST_HELPERS so modpost can detect accidental
> dependencies at build time.
> 
> Rust generics and inlining can introduce calls through ordinary Rust
> abstractions. Have Kbuild mark modular Rust objects when the helpers
> are out of line. The marker survives composite module linking and is
> discarded at the final link.
> 
> When an eligible module uses an export from RUST_HELPERS provided by
> vmlinux, have modpost generate the import unless the module already
> declares it. This covers mixed-language modules such as kasan_test,
> whose module metadata comes from C.
> 
> Suggested-by: Wedson Almeida Filho <wedsonaf@gmail.com>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/216
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> This patch applies on top of Giuliano Procida's v5 series converting
> the Rust exports to assembly.
> https://lore.kernel.org/rust-for-linux/20261112121512.1670347-1-gprocida@google.com/
> 
> In a strict x86-64 build with DWARF-based module versioning, I
> verified that modpost generated the import for modular KASAN and the
> Rust samples that reference helpers. I also confirmed that modpost
> rejects an external C-only module that uses a helper without
> importing RUST_HELPERS.
> 
> OpenAI Codex assisted with coding, the commit message and build validation.
> ---
> [...]
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc7..209a33e9ec8f9 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -29,6 +29,7 @@
>  #include "../../include/linux/license.h"
>  
>  #define MODULE_NS_PREFIX "module:"
> +#define RUST_HELPERS_NAMESPACE "RUST_HELPERS"
>  
>  static bool module_enabled;
>  /* Are we using CONFIG_MODVERSIONS? */
> @@ -534,6 +535,8 @@ static int parse_elf(struct elf_info *info, const char *filename)
>  		} else if (!strcmp(secname, ".no_trim_symbol")) {
>  			info->no_trim_symbol = (void *)hdr + sechdrs[i].sh_offset;
>  			info->no_trim_symbol_len = sechdrs[i].sh_size;
> +		} else if (!strcmp(secname, ".discard.rust_helpers")) {
> +			info->has_rust_object = true;
>  		}
>  
>  		if (sechdrs[i].sh_type == SHT_SYMTAB) {

Automatically adding an import of RUST_HELPERS seems to go somewhat
against the current model, in which all namespace dependencies must be
recorded explicitly using MODULE_IMPORT_NS() and these declarations can
be updated using `make nsdeps`. The approach implemented in v1 matched
this model better and I'm not sure RUST_HELPERS deserves special
handling.

If having modpost import RUST_HELPERS automatically is still preferred,
I wonder whether adding a .discard.rust_helpers section to all Rust
objects and having the tool detect it is necessary. modpost already sees
the rust_helper_* functions and that they belong to the RUST_HELPERS
namespace. That is enough to automatically add its import.

I realize it is meant to detect if a C object accidentally calls one of
these helpers. Is that of practical concern? If so, should the logic
also somehow distinguish C and Rust objects in mixed-source modules?

-- 
Thanks,
Petr
